import 'package:flutter_riverpod/flutter_riverpod.dart';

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
