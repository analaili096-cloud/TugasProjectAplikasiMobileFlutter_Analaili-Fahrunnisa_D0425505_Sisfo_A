import 'package:material_ui/material_ui.dart';

class AppColors {
  static const forest = Color(0xFF344C3D);
  static const matcha = Color(0xFF788B62);
  static const sage = Color(0xFFDBE2D3);
  static const cream = Color(0xFFFAF8F1);
  static const paper = Color(0xFFFFFEFA);
  static const ink = Color(0xFF252D26);
  static const muted = Color(0xFF777D74);
  static const peach = Color(0xFFE9B99E);
}

class AppTheme {
  static ThemeData get light => ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.cream,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.forest,
      primary: AppColors.forest,
      secondary: AppColors.matcha,
      surface: AppColors.paper,
    ),
    fontFamily: 'Aptos',
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        color: AppColors.ink,
        fontWeight: FontWeight.w700,
        height: 1.08,
        letterSpacing: -1.5,
      ),
      headlineMedium: TextStyle(
        color: AppColors.ink,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.8,
      ),
      titleLarge: TextStyle(
        color: AppColors.ink,
        fontWeight: FontWeight.w700,
      ),
      bodyLarge: TextStyle(color: AppColors.ink, height: 1.6),
      bodyMedium: TextStyle(color: AppColors.muted, height: 1.55),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.paper,
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.sage),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.sage),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.matcha, width: 1.5),
      ),
    ),
  );
}

String formatRupiah(int amount) {
  final digits = amount.toString();
  final buffer = StringBuffer();
  for (var index = 0; index < digits.length; index++) {
    if (index > 0 && (digits.length - index) % 3 == 0) buffer.write('.');
    buffer.write(digits[index]);
  }
  return 'Rp$buffer';
}
