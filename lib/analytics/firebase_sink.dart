import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'analytics.dart';

/// Mengirim event ke Firebase Analytics (paket gratis Spark).
class FirebaseSink implements AnalyticsSink {
  FirebaseSink(this._fa);
  final FirebaseAnalytics _fa;

  @override
  Future<void> send(String event, Map<String, String> params) =>
      _fa.logEvent(name: event, parameters: params.isEmpty ? null : params);
}

/// Build uji (`--dart-define=ANALYTICS_TEST_BUILD=true`) menyalakan analytics secara bawaan,
/// karena pengujinya adalah pemilik app. Build rilis tetap mati sampai pengguna setuju
/// lewat layar izin (desainnya menunggu persetujuan).
const bool kAnalyticsTestBuild = bool.fromEnvironment('ANALYTICS_TEST_BUILD');
const _prefKey = 'analytics_consent';

class AnalyticsSetup {
  AnalyticsSetup._(this.analytics, this._fa);
  final Analytics analytics;
  final FirebaseAnalytics? _fa;

  bool get firebaseReady => _fa != null;

  /// Menyiapkan Firebase. Bila konfigurasi Firebase tidak ada di build, analytics jadi no-op
  /// dan app tetap berjalan normal.
  static Future<AnalyticsSetup> init() async {
    final prefs = await SharedPreferences.getInstance();
    final consent = prefs.getBool(_prefKey) ?? kAnalyticsTestBuild;
    FirebaseAnalytics? fa;
    try {
      await Firebase.initializeApp();
      fa = FirebaseAnalytics.instance;
      await fa.setAnalyticsCollectionEnabled(consent);
      await fa.setConsent(adStorageConsentGranted: false, adUserDataConsentGranted: false, adPersonalizationSignalsConsentGranted: false);
    } catch (e) {
      debugPrint('Firebase tidak aktif di build ini: $e');
      fa = null;
    }
    final a = Analytics(consent: consent, sink: fa == null ? const NoopSink() : FirebaseSink(fa));
    return AnalyticsSetup._(a, fa);
  }

  Future<void> setConsent(bool value) async {
    analytics.consent = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_prefKey, value);
    await _fa?.setAnalyticsCollectionEnabled(value);
  }
}
