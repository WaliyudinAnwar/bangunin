/// Model pemicu. Semua nilai diatur dari layar Atur pemicu.
enum TriggerMode { enter, staged }

enum TriggerRepeat { once, repeat }

/// Bit hari: Senin=1, Selasa=2, Rabu=4, Kamis=8, Jumat=16, Sabtu=32, Minggu=64.
abstract final class Days {
  static const int monFri = 31;
  static const int everyDay = 127;
  static int bitFor(int dartWeekday) => 1 << (dartWeekday - 1); // DateTime.monday == 1
}

class Trigger {
  const Trigger({
    required this.id,
    required this.name,
    required this.placeName,
    required this.lat,
    required this.lng,
    this.radiusM = 1000,
    this.mode = TriggerMode.enter,
    this.warnRadiusM,
    this.daysMask = Days.everyDay,
    this.timeStartMin,
    this.timeEndMin,
    this.repeat = TriggerRepeat.once,
    this.cooldownMin = 1440,
    this.soundId = 'builtin:pagi',
    this.vibrate = true,
    this.snoozeMin = 3,
    this.enabled = true,
    this.lastFiredAt,
  });

  final String id;
  final String name;
  final String placeName;
  final double lat;
  final double lng;
  final int radiusM;
  final TriggerMode mode;
  final int? warnRadiusM;
  final int daysMask;

  /// Menit sejak 00.00. Keduanya null = sepanjang hari. Boleh melewati tengah malam (22.00–02.00).
  final int? timeStartMin;
  final int? timeEndMin;
  final TriggerRepeat repeat;
  final int cooldownMin;
  final String soundId;
  final bool vibrate;

  /// 0 = tanpa snooze.
  final int snoozeMin;
  final bool enabled;
  final DateTime? lastFiredAt;

  bool get allDay => timeStartMin == null || timeEndMin == null;

  Trigger copyWith({
    String? name,
    String? placeName,
    double? lat,
    double? lng,
    int? radiusM,
    TriggerMode? mode,
    int? warnRadiusM,
    int? daysMask,
    int? Function()? timeStartMin,
    int? Function()? timeEndMin,
    TriggerRepeat? repeat,
    int? cooldownMin,
    String? soundId,
    bool? vibrate,
    int? snoozeMin,
    bool? enabled,
    DateTime? Function()? lastFiredAt,
  }) {
    return Trigger(
      id: id,
      name: name ?? this.name,
      placeName: placeName ?? this.placeName,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      radiusM: radiusM ?? this.radiusM,
      mode: mode ?? this.mode,
      warnRadiusM: warnRadiusM ?? this.warnRadiusM,
      daysMask: daysMask ?? this.daysMask,
      timeStartMin: timeStartMin != null ? timeStartMin() : this.timeStartMin,
      timeEndMin: timeEndMin != null ? timeEndMin() : this.timeEndMin,
      repeat: repeat ?? this.repeat,
      cooldownMin: cooldownMin ?? this.cooldownMin,
      soundId: soundId ?? this.soundId,
      vibrate: vibrate ?? this.vibrate,
      snoozeMin: snoozeMin ?? this.snoozeMin,
      enabled: enabled ?? this.enabled,
      lastFiredAt: lastFiredAt != null ? lastFiredAt() : this.lastFiredAt,
    );
  }

  /// Bentuk ringkas yang ditulis ke triggers.json untuk dibaca kode native.
  Map<String, Object?> toNativeJson() => {
        'id': id,
        'name': name,
        'placeName': placeName,
        'lat': lat,
        'lng': lng,
        'radiusM': radiusM,
        'mode': mode.name,
        'warnRadiusM': warnRadiusM,
        'daysMask': daysMask,
        'timeStartMin': timeStartMin,
        'timeEndMin': timeEndMin,
        'repeat': repeat.name,
        'cooldownMin': cooldownMin,
        'soundId': soundId,
        'vibrate': vibrate,
        'snoozeMin': snoozeMin,
        'enabled': enabled,
        'lastFiredAt': lastFiredAt?.toIso8601String(),
      };
}
