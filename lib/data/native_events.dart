import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;

import '../analytics/analytics.dart';
import '../domain/trigger.dart';

/// Membaca events.jsonl yang ditulis modul native (alarm berbunyi, dihentikan, ditunda, dilewati),
/// mengubahnya jadi event analytics tanpa lokasi, lalu mengosongkan file.
/// Baris disimpan juga untuk layar Riwayat lewat [onRecord].
class NativeEventImporter {
  NativeEventImporter({required this.dir, required this.analytics, required this.triggerById, this.onRecord});

  final Future<Directory> Function() dir;
  final Analytics analytics;
  final Future<Trigger?> Function(String id) triggerById;
  final Future<void> Function(Map<String, dynamic> record)? onRecord;

  Future<int> run() async {
    final f = File(p.join((await dir()).path, 'events.jsonl'));
    if (!await f.exists()) return 0;
    final work = File('${f.path}.importing');
    await f.rename(work.path);
    var n = 0;
    for (final line in await work.readAsLines()) {
      if (line.trim().isEmpty) continue;
      Map<String, dynamic> e;
      try {
        e = jsonDecode(line) as Map<String, dynamic>;
      } catch (_) {
        continue;
      }
      n++;
      await onRecord?.call(e);
      await _track(e);
    }
    await work.delete();
    return n;
  }

  Future<void> _track(Map<String, dynamic> e) async {
    final type = e['type'] as String?;
    final id = e['triggerId'] as String?;
    final t = id == null ? null : await triggerById(id);
    final bucket = t == null ? null : radiusBucket(t.radiusM);
    switch (type) {
      case 'fired':
        await analytics.track(AnalyticsEvent.alarmFired, {'radius_bucket': bucket, 'mode': t?.mode.name, 'app_state': 'background'});
      case 'warned':
        await analytics.track(AnalyticsEvent.warnFired, {'radius_bucket': bucket});
      case 'skipped':
        await analytics.track(AnalyticsEvent.alarmSkipped, {'reason': e['reason'] as String?});
      case 'snoozed':
        await analytics.track(AnalyticsEvent.alarmSnoozed, {'snooze_min': t?.snoozeMin});
      case 'stopped':
      case 'timeout':
        final secs = int.tryParse(((e['reason'] as String?) ?? '').replaceAll('s', ''));
        await analytics.track(AnalyticsEvent.alarmStopped, {'seconds_to_stop': secs});
    }
  }
}
