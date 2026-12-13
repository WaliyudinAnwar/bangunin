import '../domain/trigger.dart';

const _dayShort = ['Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min'];

/// "Setiap hari", "Sen–Jum", "Sab–Min", atau daftar "Sen, Rab, Jum".
String formatDays(int mask) {
  if (mask == Days.everyDay) return 'Setiap hari';
  if (mask == Days.monFri) return 'Sen–Jum';
  if (mask == 96) return 'Sab–Min';
  final names = [for (var i = 0; i < 7; i++) if (mask & (1 << i) != 0) _dayShort[i]];
  return names.isEmpty ? 'Tidak ada hari' : names.join(', ');
}

String formatMinutes(int m) => '${(m ~/ 60).toString().padLeft(2, '0')}.${(m % 60).toString().padLeft(2, '0')}';

String formatSchedule(Trigger t) {
  final days = formatDays(t.daysMask);
  if (t.allDay) return days;
  return '$days · ${formatMinutes(t.timeStartMin!)}–${formatMinutes(t.timeEndMin!)}';
}
