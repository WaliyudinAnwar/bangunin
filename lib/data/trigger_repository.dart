import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' hide Trigger;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../domain/trigger.dart';
import 'database.dart';

/// Satu-satunya jalan untuk mengubah pemicu. Setiap perubahan juga menulis ulang triggers.json
/// (hanya pemicu aktif) yang dibaca modul native saat geofence menyala.
class TriggerRepository {
  TriggerRepository(this._db, {Future<Directory> Function()? nativeDir, this.onExported})
      : _nativeDir = nativeDir ?? getApplicationSupportDirectory;

  final AppDatabase _db;
  final Future<Directory> Function() _nativeDir;

  /// Dipanggil setelah triggers.json ditulis ulang, mis. untuk mendaftarkan ulang geofence.
  final Future<void> Function()? onExported;

  Stream<List<Trigger>> watchAll() {
    final q = _db.select(_db.triggerRows)..orderBy([(t) => OrderingTerm.asc(t.createdAt)]);
    return q.watch().map((rows) => rows.map(_toDomain).toList());
  }

  Future<Trigger?> byId(String id) async {
    final row = await (_db.select(_db.triggerRows)..where((t) => t.id.equals(id))).getSingleOrNull();
    return row == null ? null : _toDomain(row);
  }

  Future<void> save(Trigger t, {String placeSource = 'krl', String? placeSourceUrl}) async {
    final now = DateTime.now();
    final existing = await byId(t.id);
    await _db.into(_db.triggerRows).insertOnConflictUpdate(TriggerRowsCompanion.insert(
          id: t.id,
          name: t.name,
          placeName: t.placeName,
          lat: t.lat,
          lng: t.lng,
          placeSource: Value(placeSource),
          placeSourceUrl: Value(placeSourceUrl),
          radiusM: Value(t.radiusM),
          mode: Value(t.mode.name),
          warnRadiusM: Value(t.warnRadiusM),
          daysMask: Value(t.daysMask),
          timeStartMin: Value(t.timeStartMin),
          timeEndMin: Value(t.timeEndMin),
          repeatMode: Value(t.repeat.name),
          cooldownMin: Value(t.cooldownMin),
          soundId: Value(t.soundId),
          vibrate: Value(t.vibrate),
          snoozeMin: Value(t.snoozeMin),
          enabled: Value(t.enabled),
          lastFiredAt: Value(t.lastFiredAt),
          createdAt: existing == null ? now : (await _createdAt(t.id)) ?? now,
          updatedAt: now,
        ));
    await exportForNative();
  }

  Future<void> setEnabled(String id, bool enabled) async {
    await (_db.update(_db.triggerRows)..where((t) => t.id.equals(id)))
        .write(TriggerRowsCompanion(enabled: Value(enabled), updatedAt: Value(DateTime.now())));
    await exportForNative();
  }

  Future<void> delete(String id) async {
    await (_db.delete(_db.triggerRows)..where((t) => t.id.equals(id))).go();
    await exportForNative();
  }

  /// Menulis triggers.json secara atomik (tulis ke file sementara lalu rename).
  Future<File> exportForNative() async {
    final rows = await (_db.select(_db.triggerRows)..where((t) => t.enabled.equals(true))).get();
    final body = jsonEncode({
      'version': 1,
      'writtenAt': DateTime.now().toIso8601String(),
      'triggers': rows.map((r) => _toDomain(r).toNativeJson()).toList(),
    });
    final dir = await _nativeDir();
    final file = File(p.join(dir.path, 'triggers.json'));
    final tmp = File('${file.path}.tmp');
    await tmp.writeAsString(body, flush: true);
    final out = await tmp.rename(file.path);
    await onExported?.call();
    return out;
  }

  Future<DateTime?> _createdAt(String id) async {
    final row = await (_db.select(_db.triggerRows)..where((t) => t.id.equals(id))).getSingleOrNull();
    return row?.createdAt;
  }

  static Trigger _toDomain(TriggerRow r) => Trigger(
        id: r.id,
        name: r.name,
        placeName: r.placeName,
        lat: r.lat,
        lng: r.lng,
        radiusM: r.radiusM,
        mode: TriggerMode.values.byName(r.mode),
        warnRadiusM: r.warnRadiusM,
        daysMask: r.daysMask,
        timeStartMin: r.timeStartMin,
        timeEndMin: r.timeEndMin,
        repeat: TriggerRepeat.values.byName(r.repeatMode),
        cooldownMin: r.cooldownMin,
        soundId: r.soundId,
        vibrate: r.vibrate,
        snoozeMin: r.snoozeMin,
        enabled: r.enabled,
        lastFiredAt: r.lastFiredAt,
      );
}
