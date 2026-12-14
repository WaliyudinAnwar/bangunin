/// Analytics anonim dan opt-in untuk perbaikan aplikasi.
///
/// Aturan yang dijaga kode ini (diuji di test/analytics_test.dart):
/// - Tidak ada yang terkirim sebelum pengguna menyetujui (bawaan: mati).
/// - Tidak pernah mengirim lokasi, koordinat, nama tujuan, nama pemicu, atau teks bebas.
/// - Jarak hanya dikirim sebagai kelompok kasar ("500m-1km"), bukan angka persis.
/// - Hanya event dan parameter di daftar [AnalyticsEvent] yang diterima.
library;

enum AnalyticsEvent {
  appOpened({}),
  onboardingCompleted({'location_always', 'alarm_permission', 'battery_exempt'}),
  triggerCreated({'radius_bucket', 'mode', 'repeat', 'dest_source', 'days_kind', 'all_day'}),
  triggerEdited({'radius_bucket', 'mode', 'repeat'}),
  triggerDeleted({}),
  triggerToggled({'enabled'}),
  radiusTypedManually({'radius_bucket', 'unit'}),
  warnFired({'radius_bucket'}),
  alarmFired({'radius_bucket', 'mode', 'app_state'}),
  alarmStopped({'seconds_to_stop'}),
  alarmSnoozed({'snooze_min'}),
  alarmSkipped({'reason'}),
  testAlarmUsed({}),
  readinessIssue({'item'}),
  placeSearchPicked({'kind'}),
  destinationLinkFailed({'provider'});

  const AnalyticsEvent(this.allowedParams);
  final Set<String> allowedParams;

  /// Nama event di layanan analytics, misal "trigger_created".
  String get wireName => name.replaceAllMapped(RegExp('[A-Z]'), (m) => '_${m[0]!.toLowerCase()}');
}

/// Kelompok jarak kasar, agar jarak persis tidak pernah terkirim.
String radiusBucket(int meters) {
  if (meters < 200) return '<200m';
  if (meters < 500) return '200-500m';
  if (meters < 1000) return '500m-1km';
  if (meters < 2000) return '1-2km';
  if (meters < 5000) return '2-5km';
  if (meters <= 10000) return '5-10km';
  return '>10km';
}

/// Tujuan pengiriman. Implementasi layanan (mis. TelemetryDeck) dipasang setelah dipilih.
abstract interface class AnalyticsSink {
  Future<void> send(String event, Map<String, String> params);
}

class NoopSink implements AnalyticsSink {
  const NoopSink();
  @override
  Future<void> send(String event, Map<String, String> params) async {}
}

class Analytics {
  Analytics({required this.consent, this.sink = const NoopSink(), this.onDropped});

  /// Persetujuan pengguna. Bawaan di aplikasi: false sampai pengguna menyalakannya.
  bool consent;
  final AnalyticsSink sink;

  /// Dipanggil untuk parameter yang ditolak (berguna di tes dan debug).
  final void Function(AnalyticsEvent event, String param)? onDropped;

  Future<void> track(AnalyticsEvent event, [Map<String, Object?> params = const {}]) async {
    if (!consent) return;
    final clean = <String, String>{};
    for (final e in params.entries) {
      if (!event.allowedParams.contains(e.key) || e.value == null) {
        onDropped?.call(event, e.key);
        continue;
      }
      final v = e.value;
      if (v is! String && v is! bool && v is! int) {
        onDropped?.call(event, e.key);
        continue;
      }
      clean[e.key] = '$v';
    }
    try {
      await sink.send(event.wireName, clean);
    } catch (_) {
      // Analytics tidak boleh mengganggu alarm. Gagal kirim diabaikan.
    }
  }
}
