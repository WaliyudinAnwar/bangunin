import 'package:material_ui/material_ui.dart';

/// Palet oranye sesuai dokumen rencana dan kanvas desain.
abstract final class AppColors {
  static const orange = Color(0xFFF97316); // aktif, lingkaran radius
  static const orangeDark = Color(0xFFC2410C); // tombol utama, header (teks putih ~5:1)
  static const orangeLight = Color(0xFFFFEDD5); // kartu pemicu aktif
  static const orangeBorder = Color(0xFFFDBA74);
  static const cream = Color(0xFFFFF7ED); // latar
  static const surface = Color(0xFFFFFFFF);
  static const ink = Color(0xFF1F2937); // teks utama
  static const inkMuted = Color(0xFF6B7280); // keterangan
  static const line = Color(0xFFE7E5E4);
  static const toggleOff = Color(0xFFD6D3D1);
  static const success = Color(0xFF16A34A);
  static const danger = Color(0xFFDC2626);
}

ThemeData buildLightTheme() {
  const scheme = ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.orangeDark,
    onPrimary: Colors.white,
    primaryContainer: AppColors.orangeLight,
    onPrimaryContainer: AppColors.ink,
    secondary: AppColors.orange,
    onSecondary: AppColors.ink,
    error: AppColors.danger,
    onError: Colors.white,
    surface: AppColors.surface,
    onSurface: AppColors.ink,
    onSurfaceVariant: AppColors.inkMuted,
    outline: AppColors.line,
  );
  final base = ThemeData(colorScheme: scheme, useMaterial3: true, fontFamily: 'PlusJakartaSans');
  return base.copyWith(
    scaffoldBackgroundColor: AppColors.cream,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.orangeDark,
      foregroundColor: Colors.white,
      elevation: 0,
      titleTextStyle: TextStyle(fontFamily: 'PlusJakartaSans', fontSize: 19, fontWeight: FontWeight.w700, color: Colors.white),
    ),
    cardTheme: CardThemeData(
      color: AppColors.surface,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.orangeDark,
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: const TextStyle(fontFamily: 'PlusJakartaSans', fontSize: 15, fontWeight: FontWeight.w700),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.orangeDark,
        minimumSize: const Size.fromHeight(52),
        side: const BorderSide(color: AppColors.orangeDark, width: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: const TextStyle(fontFamily: 'PlusJakartaSans', fontSize: 15, fontWeight: FontWeight.w700),
      ),
    ),
    switchTheme: SwitchThemeData(
      trackColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? AppColors.orange : AppColors.toggleOff),
      thumbColor: const WidgetStatePropertyAll(Colors.white),
      trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
    ),
    sliderTheme: const SliderThemeData(activeTrackColor: AppColors.orange, thumbColor: AppColors.orange),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.surface,
      indicatorColor: AppColors.orangeLight,
      labelTextStyle: WidgetStateProperty.resolveWith((s) => TextStyle(
            fontFamily: 'PlusJakartaSans',
            fontSize: 12,
            fontWeight: s.contains(WidgetState.selected) ? FontWeight.w700 : FontWeight.w600,
            color: s.contains(WidgetState.selected) ? AppColors.orangeDark : AppColors.inkMuted,
          )),
    ),
  );
}
