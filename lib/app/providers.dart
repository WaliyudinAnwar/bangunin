import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../analytics/analytics.dart';
import '../analytics/firebase_sink.dart';
import '../data/database.dart';
import '../data/krl_stations.dart';
import '../data/trigger_repository.dart';
import '../domain/trigger.dart';
import '../platform/native_bridge.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase.open();
  ref.onDispose(db.close);
  return db;
});

final nativeBridgeProvider = Provider<NativeBridge>((ref) => NativeBridge());

final triggerRepositoryProvider = Provider<TriggerRepository>((ref) {
  final bridge = ref.watch(nativeBridgeProvider);
  return TriggerRepository(ref.watch(databaseProvider), onExported: () async {
    await bridge.syncGeofences();
  });
});

final triggersProvider = StreamProvider<List<Trigger>>((ref) => ref.watch(triggerRepositoryProvider).watchAll());

final krlStationsProvider = FutureProvider<List<KrlStation>>((ref) => KrlStations.load());

/// Diisi di main() setelah Firebase siap.
final analyticsSetupProvider = Provider<AnalyticsSetup>((ref) => throw UnimplementedError('override di main'));

final analyticsProvider = Provider<Analytics>((ref) => ref.watch(analyticsSetupProvider).analytics);
