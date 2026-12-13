import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'database.g.dart';

/// Pemicu. Tujuan disimpan langsung (nama + koordinat + sumber) agar native cukup membaca triggers.json.
class TriggerRows extends Table {
  @override
  String get tableName => 'triggers';

  TextColumn get id => text()();
  TextColumn get name => text().withLength(min: 1, max: 40)();
  TextColumn get placeName => text()();
  RealColumn get lat => real()();
  RealColumn get lng => real()();

  /// krl, search, map, link
  TextColumn get placeSource => text().withDefault(const Constant('krl'))();
  TextColumn get placeSourceUrl => text().nullable()();
  IntColumn get radiusM => integer().withDefault(const Constant(1000))();
  TextColumn get mode => text().withDefault(const Constant('enter'))();
  IntColumn get warnRadiusM => integer().nullable()();
  IntColumn get daysMask => integer().withDefault(const Constant(127))();
  IntColumn get timeStartMin => integer().nullable()();
  IntColumn get timeEndMin => integer().nullable()();
  TextColumn get repeatMode => text().withDefault(const Constant('once'))();
  IntColumn get cooldownMin => integer().withDefault(const Constant(1440))();
  TextColumn get soundId => text().withDefault(const Constant('builtin:pagi'))();
  BoolColumn get vibrate => boolean().withDefault(const Constant(true))();
  IntColumn get snoozeMin => integer().withDefault(const Constant(3))();
  BoolColumn get enabled => boolean().withDefault(const Constant(true))();
  DateTimeColumn get lastFiredAt => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Riwayat: entered, warned, fired, skipped, snoozed, stopped. Dibatasi 1.000 baris.
class EventRows extends Table {
  @override
  String get tableName => 'events';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get triggerId => text()();
  TextColumn get type => text()();
  TextColumn get reason => text().nullable()();
  RealColumn get lat => real().nullable()();
  RealColumn get lng => real().nullable()();
  RealColumn get accuracyM => real().nullable()();
  DateTimeColumn get at => dateTime()();
}

@DriftDatabase(tables: [TriggerRows, EventRows])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  AppDatabase.open() : super(_openFile());

  static const maxEvents = 1000;

  @override
  int get schemaVersion => 1;

  static QueryExecutor _openFile() {
    return LazyDatabase(() async {
      final dir = await getApplicationSupportDirectory();
      return NativeDatabase.createInBackground(File(p.join(dir.path, 'bangunin.sqlite')));
    });
  }

  Future<void> trimEvents() async {
    await customStatement(
      'DELETE FROM events WHERE id NOT IN (SELECT id FROM events ORDER BY at DESC LIMIT ?)',
      [maxEvents],
    );
  }
}
