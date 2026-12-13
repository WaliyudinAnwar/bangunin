/// Batas radius pemicu. Angka bisa diketik manual (m atau km), lihat desain layar Atur pemicu.
abstract final class RadiusLimits {
  static const int minMeters = 100;
  static const int maxMeters = 50000;

  /// Di bawah ini geofence (terutama iOS) kurang andal; UI menampilkan peringatan.
  static const int reliableMinMeters = 200;

  static const int defaultMeters = 1000;
  static const List<int> presets = [500, 1000, 2000, 10000];
}

enum DistanceUnit { m, km }

enum RadiusIssue { tooSmall, belowReliable, tooLarge }

/// Mengubah teks ketikan pengguna ("1,5", "500", "10.2") menjadi meter. null jika bukan angka.
int? parseRadiusInput(String text, DistanceUnit unit) {
  final cleaned = text.trim().replaceAll(' ', '').replaceAll(',', '.');
  if (cleaned.isEmpty) return null;
  final value = double.tryParse(cleaned);
  if (value == null || value.isNaN || value.isInfinite || value <= 0) return null;
  return (unit == DistanceUnit.km ? value * 1000 : value).round();
}

RadiusIssue? checkRadius(int meters) {
  if (meters < RadiusLimits.minMeters) return RadiusIssue.tooSmall;
  if (meters > RadiusLimits.maxMeters) return RadiusIssue.tooLarge;
  if (meters < RadiusLimits.reliableMinMeters) return RadiusIssue.belowReliable;
  return null;
}

/// "500 m", "1 km", "1,5 km", "10 km" (format Indonesia, koma desimal).
String formatDistance(num meters) {
  if (meters < 1000) return '${meters.round()} m';
  final km = meters / 1000;
  final rounded = (km * 10).round() / 10;
  final text = rounded == rounded.roundToDouble() ? rounded.toStringAsFixed(0) : rounded.toStringAsFixed(1);
  return '${text.replaceAll('.', ',')} km';
}

/// Nilai untuk kolom ketik sesuai satuan yang dipilih.
String radiusInputText(int meters, DistanceUnit unit) {
  if (unit == DistanceUnit.m) return '$meters';
  final km = meters / 1000;
  final s = km == km.roundToDouble() ? km.toStringAsFixed(0) : km.toString();
  return s.replaceAll('.', ',');
}
