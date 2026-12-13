import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Jembatan ke modul native (Kotlin di Android; Swift/AlarmKit di iOS menyusul di M2).
/// Semua panggilan aman dipanggil di platform yang belum punya modul: hasilnya `null`/`false`.
class NativeBridge {
  NativeBridge({MethodChannel? channel}) : _ch = channel ?? const MethodChannel('bangunin/native');

  final MethodChannel _ch;

  bool get _supported => !kIsWeb && Platform.isAndroid;

  /// Daftarkan ulang geofence dari triggers.json. Mengembalikan jumlah geofence terdaftar.
  Future<int?> syncGeofences() async {
    if (!_supported) return null;
    try {
      return await _ch.invokeMethod<int>('syncGeofences');
    } on PlatformException catch (e) {
      debugPrint('syncGeofences gagal: ${e.code} ${e.message}');
      return null;
    } on MissingPluginException {
      return null;
    }
  }

  /// Bunyikan alarm uji setelah [seconds] detik, dengan pengaturan pemicu [triggerId] bila sudah disimpan.
  Future<bool> testAlarm({required String triggerId, int seconds = 5}) async {
    if (!_supported) return false;
    try {
      return await _ch.invokeMethod<bool>('testAlarm', {'triggerId': triggerId, 'seconds': seconds}) ?? false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  /// Status izin dan pengaturan HP untuk layar Cek kesiapan.
  Future<Map<String, bool>> readiness() async {
    if (!_supported) return const {};
    try {
      final m = await _ch.invokeMapMethod<String, bool>('readiness');
      return m ?? const {};
    } on PlatformException {
      return const {};
    } on MissingPluginException {
      return const {};
    }
  }

  /// Buka halaman pengaturan sistem: app, battery, exactAlarm, fullScreen, notifications.
  Future<void> openSettings(String which) async {
    if (!_supported) return;
    try {
      await _ch.invokeMethod<void>('openSettings', {'which': which});
    } on PlatformException {
      // diabaikan
    } on MissingPluginException {
      // diabaikan
    }
  }
}
