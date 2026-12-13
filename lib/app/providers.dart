import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/database.dart';
import '../data/krl_stations.dart';
import '../data/trigger_repository.dart';
import '../domain/trigger.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase.open();
  ref.onDispose(db.close);
  return db;
});

final triggerRepositoryProvider = Provider<TriggerRepository>((ref) => TriggerRepository(ref.watch(databaseProvider)));

final triggersProvider = StreamProvider<List<Trigger>>((ref) => ref.watch(triggerRepositoryProvider).watchAll());

final krlStationsProvider = FutureProvider<List<KrlStation>>((ref) => KrlStations.load());
