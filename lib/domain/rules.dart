import 'trigger.dart';

/// Kejadian geofence: masuk radius alarm, atau masuk radius peringatan awal (mode bertahap).
enum GeofenceEvent { enterAlarm, enterWarn }

enum Outcome { fire, warn, skip }

/// Alasan dilewati. Nama ini juga dipakai di Riwayat dan di kasus uji bersama (Swift/Kotlin).
enum SkipReason { disabled, notStaged, outsideDays, outsideHours, cooldown, alreadyFired }

class Decision {
  const Decision(this.outcome, [this.reason]);
  final Outcome outcome;
  final SkipReason? reason;

  @override
  String toString() => reason == null ? outcome.name : '${outcome.name}:${reason!.name}';
}

/// Aturan evaluasi saat geofence menyala. Logika yang sama ditulis ulang di Swift dan Kotlin,
/// dan ketiganya diuji dengan test/fixtures/rule_cases.json.
Decision evaluate(Trigger t, GeofenceEvent event, DateTime now) {
  if (!t.enabled) return const Decision(Outcome.skip, SkipReason.disabled);
  if (event == GeofenceEvent.enterWarn && t.mode != TriggerMode.staged) {
    return const Decision(Outcome.skip, SkipReason.notStaged);
  }

  final minute = now.hour * 60 + now.minute;
  var dayOf = now;
  if (!t.allDay) {
    final start = t.timeStartMin!, end = t.timeEndMin!;
    final inWindow = start <= end ? (minute >= start && minute < end) : (minute >= start || minute < end);
    if (!inWindow) return const Decision(Outcome.skip, SkipReason.outsideHours);
    // Jendela melewati tengah malam: 01.00 Selasa termasuk jendela Senin malam.
    if (start > end && minute < end) dayOf = now.subtract(const Duration(days: 1));
  }
  if (t.daysMask & Days.bitFor(dayOf.weekday) == 0) {
    return const Decision(Outcome.skip, SkipReason.outsideDays);
  }

  final last = t.lastFiredAt;
  if (event == GeofenceEvent.enterAlarm && last != null) {
    if (t.repeat == TriggerRepeat.once) return const Decision(Outcome.skip, SkipReason.alreadyFired);
    if (now.difference(last).inMinutes < t.cooldownMin) {
      return const Decision(Outcome.skip, SkipReason.cooldown);
    }
  }

  return Decision(event == GeofenceEvent.enterAlarm ? Outcome.fire : Outcome.warn);
}
