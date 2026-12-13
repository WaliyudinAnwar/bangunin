import 'dart:convert';
import 'dart:io';

import 'package:bangunin/data/database.dart';
import 'package:bangunin/data/trigger_repository.dart';
import 'package:bangunin/domain/trigger.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late Directory dir;
  late TriggerRepository repo;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    dir = await Directory.systemTemp.createTemp('bangunin');
    repo = TriggerRepository(db, nativeDir: () async => dir);
  });
  tearDown(() async {
    await db.close();
    await dir.delete(recursive: true);
  });

  const jng = Trigger(id: 'a', name: 'Pulang kantor', placeName: 'Jatinegara', lat: -6.215, lng: 106.87028, daysMask: Days.monFri);

  test('simpan lalu baca kembali', () async {
    await repo.save(jng.copyWith(radiusM: 1500, timeStartMin: () => 960, timeEndMin: () => 1200));
    final t = await repo.byId('a');
    expect(t!.radiusM, 1500);
    expect(t.timeStartMin, 960);
    expect(t.daysMask, Days.monFri);
  });

  test('triggers.json hanya berisi pemicu aktif', () async {
    await repo.save(jng);
    await repo.save(const Trigger(id: 'b', name: 'Bogor', placeName: 'Bogor', lat: -6.595, lng: 106.79, enabled: false));
    final json = jsonDecode(File('${dir.path}/triggers.json').readAsStringSync()) as Map<String, dynamic>;
    final ids = (json['triggers'] as List).map((t) => (t as Map)['id']).toList();
    expect(ids, ['a']);

    await repo.setEnabled('a', false);
    final after = jsonDecode(File('${dir.path}/triggers.json').readAsStringSync()) as Map<String, dynamic>;
    expect(after['triggers'], isEmpty);
  });

  test('hapus', () async {
    await repo.save(jng);
    await repo.delete('a');
    expect(await repo.byId('a'), isNull);
  });

  test('setiap simpan, ubah status, dan hapus memicu sinkron geofence', () async {
    var calls = 0;
    final r = TriggerRepository(db, nativeDir: () async => dir, onExported: () async => calls++);
    await r.save(jng);
    await r.setEnabled('a', false);
    await r.delete('a');
    expect(calls, 3);
  });
}
