import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';

import 'analytics/analytics.dart';
import 'analytics/firebase_sink.dart';
import 'app/app.dart';
import 'app/providers.dart';
import 'data/database.dart';
import 'data/native_events.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final setup = await AnalyticsSetup.init();
  final container = ProviderContainer(overrides: [analyticsSetupProvider.overrideWithValue(setup)]);
  final repo = container.read(triggerRepositoryProvider);
  final db = container.read(databaseProvider);

  // Saat app dibuka, tulis ulang triggers.json dan daftarkan ulang geofence
  // (mis. setelah update app atau izin lokasi baru diberikan).
  repo.exportForNative().ignore();
  setup.analytics.track(AnalyticsEvent.appOpened).ignore();
  NativeEventImporter(
    dir: getApplicationSupportDirectory,
    analytics: setup.analytics,
    triggerById: repo.byId,
    onRecord: (e) async {
      await db.into(db.eventRows).insert(EventRowsCompanion.insert(
        triggerId: (e['triggerId'] as String?) ?? '?',
        type: (e['type'] as String?) ?? '?',
        reason: Value(e['reason'] as String?),
        lat: Value((e['lat'] as num?)?.toDouble()),
        lng: Value((e['lng'] as num?)?.toDouble()),
        accuracyM: Value((e['accuracyM'] as num?)?.toDouble()),
        at: DateTime.tryParse((e['at'] as String?) ?? '') ?? DateTime.now(),
      ));
    },
  ).run().then((_) => db.trimEvents()).ignore();

  runApp(UncontrolledProviderScope(container: container, child: const BanguninApp()));
}
