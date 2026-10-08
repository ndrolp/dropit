import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';

// ============================================================
// COLORS
// ============================================================

class AppColors {
  AppColors._();

  // Brand
  static const green = Color(0xFF1F7A4D);
  static const greenDark = Color(0xFF183B2B);
  static const greenLight = Color(0xFFE6F1DE);
  static const greenMuted = Color(0xFFDDECCB);

  // Backgrounds
  static const cream = Color(0xFFF7F5EE);
  static const white = Color(0xFFFFFDF7);

  // Accent
  static const coral = Color(0xFFE86B52);
  static const yellow = Color(0xFFF4D77A);

  // Neutral
  static const text = Color(0xFF24342C);
  static const textSecondary = Color(0xFF66736B);
  static const border = Color(0xFFD8E2D5);
  static const disabled = Color(0xFFB7C0BA);
}

// ============================================================
// LIGHT THEME
// ============================================================

final lightTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,

  scaffoldBackgroundColor: Color(0xFFFAF9F4),

  colorScheme: const ColorScheme.light(
    primary: AppColors.green,
    onPrimary: Colors.white,

    secondary: AppColors.coral,
    onSecondary: Colors.white,

    tertiary: AppColors.yellow,
    onTertiary: AppColors.greenDark,

    surface: AppColors.white,
    onSurface: AppColors.text,
    outline: AppColors.border,
    outlineVariant: AppColors.border,

    surfaceContainerHighest: Color(0xFFECEFE9),
    primaryContainer: Color(0x1F1F7A4D),
    onPrimaryContainer: AppColors.greenDark,
    secondaryContainer: Color(0x1FE86B52),
    onSecondaryContainer: Color(0xFF753729),
    tertiaryContainer: Color(0x33F4D77A),
    onTertiaryContainer: AppColors.greenDark,

    error: AppColors.coral,
    onError: Colors.white,
  ),

  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFFFAF9F4),
    foregroundColor: AppColors.text,
    elevation: 0,
    centerTitle: true,
    surfaceTintColor: Colors.transparent,
  ),

  // ------------------------------------------------------------
  // CARDS
  // ------------------------------------------------------------
  cardTheme: CardThemeData(
    color: AppColors.white,
    elevation: 0,
    margin: EdgeInsets.zero,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
      side: const BorderSide(color: AppColors.border, width: 1),
    ),
  ),
  dialogTheme: DialogThemeData(
    backgroundColor: AppColors.white,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
  ),
  bottomSheetTheme: const BottomSheetThemeData(
    backgroundColor: AppColors.white,
    surfaceTintColor: Colors.transparent,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
  ),

  // ------------------------------------------------------------
  // BUTTONS
  // ------------------------------------------------------------
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.green,
      foregroundColor: Colors.white,

      elevation: 0,

      minimumSize: const Size(double.infinity, 52),

      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),

      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
    ),
  ),

  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: AppColors.green,
      minimumSize: const Size(double.infinity, 52),
      side: const BorderSide(color: AppColors.green, width: 1.5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
    ),
  ),

  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: AppColors.green,
      textStyle: const TextStyle(fontWeight: FontWeight.w600),
    ),
  ),

  // ------------------------------------------------------------
  // INPUTS
  // ------------------------------------------------------------
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: AppColors.white,

    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),

    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: AppColors.border),
    ),

    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: AppColors.border),
    ),

    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: AppColors.green, width: 2),
    ),

    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: AppColors.coral),
    ),

    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: AppColors.coral, width: 2),
    ),

    hintStyle: const TextStyle(color: AppColors.textSecondary),

    labelStyle: const TextStyle(color: AppColors.textSecondary),
  ),

  // ------------------------------------------------------------
  // NAVIGATION
  // ------------------------------------------------------------
  navigationBarTheme: NavigationBarThemeData(
    backgroundColor: AppColors.white,
    elevation: 0,

    indicatorColor: AppColors.greenLight,

    height: 72,

    labelTextStyle: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return const TextStyle(
          color: AppColors.greenDark,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        );
      }

      return const TextStyle(
        color: AppColors.textSecondary,
        fontSize: 12,
        fontWeight: FontWeight.w500,
      );
    }),

    iconTheme: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return const IconThemeData(color: AppColors.green);
      }

      return const IconThemeData(color: AppColors.textSecondary);
    }),
  ),

  // ------------------------------------------------------------
  // DIVIDERS
  // ------------------------------------------------------------
  dividerTheme: const DividerThemeData(
    color: AppColors.border,
    thickness: 1,
    space: 1,
  ),

  // ------------------------------------------------------------
  // TEXT
  // ------------------------------------------------------------
  textTheme: const TextTheme(
    displayLarge: TextStyle(
      color: AppColors.greenDark,
      fontSize: 36,
      fontWeight: FontWeight.w700,
      height: 1.15,
    ),

    displayMedium: TextStyle(
      color: AppColors.greenDark,
      fontSize: 30,
      fontWeight: FontWeight.w700,
      height: 1.2,
    ),

    headlineLarge: TextStyle(
      color: AppColors.greenDark,
      fontSize: 26,
      fontWeight: FontWeight.w700,
    ),

    headlineMedium: TextStyle(
      color: AppColors.greenDark,
      fontSize: 22,
      fontWeight: FontWeight.w700,
    ),

    titleLarge: TextStyle(
      color: AppColors.text,
      fontSize: 21,
      fontWeight: FontWeight.w600,
    ),

    titleMedium: TextStyle(
      color: AppColors.text,
      fontSize: 17,
      fontWeight: FontWeight.w600,
    ),

    bodyLarge: TextStyle(color: AppColors.text, fontSize: 17, height: 1.45),

    bodyMedium: TextStyle(color: AppColors.text, fontSize: 15, height: 1.4),

    bodySmall: TextStyle(
      color: AppColors.textSecondary,
      fontSize: 13,
      height: 1.4,
    ),

    labelLarge: TextStyle(
      color: AppColors.text,
      fontSize: 15,
      fontWeight: FontWeight.w600,
    ),
  ),
);

// ============================================================
// DARK THEME
// ============================================================

final darkTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,

  scaffoldBackgroundColor: const Color(0xFF101914),

  colorScheme: const ColorScheme.dark(
    primary: Color(0xFF63B884),
    onPrimary: Color(0xFF0E2518),

    secondary: Color(0xFFF08A70),
    onSecondary: Color(0xFF32120B),

    tertiary: AppColors.yellow,
    onTertiary: AppColors.greenDark,

    surface: Color(0xFF18221C),
    onSurface: Color(0xFFF1F5F0),
    outline: Color(0xFF2C3A31),
    outlineVariant: Color(0xFF2C3A31),

    surfaceContainerHighest: Color(0xFF263129),
    primaryContainer: Color(0x332B8052),
    onPrimaryContainer: Color(0xFFC9F0D4),
    secondaryContainer: Color(0x333C201A),
    onSecondaryContainer: Color(0xFFFFD5CB),
    tertiaryContainer: Color(0x334C4424),
    onTertiaryContainer: Color(0xFFFFECA7),

    error: Color(0xFFF08A70),
    onError: Color(0xFF32120B),
  ),

  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF101914),
    foregroundColor: Color(0xFFF1F5F0),
    elevation: 0,
    centerTitle: true,
    surfaceTintColor: Colors.transparent,
  ),

  cardTheme: CardThemeData(
    color: const Color(0xFF18221C),
    elevation: 0,
    margin: EdgeInsets.zero,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
      side: const BorderSide(color: Color(0xFF2C3A31), width: 1),
    ),
  ),

  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFF63B884),
      foregroundColor: const Color(0xFF0E2518),

      elevation: 0,

      minimumSize: const Size(double.infinity, 52),

      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),

      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
    ),
  ),

  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: const Color(0xFF63B884),
      minimumSize: const Size(double.infinity, 52),
      side: const BorderSide(color: Color(0xFF63B884), width: 1.5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
  ),

  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(foregroundColor: const Color(0xFF63B884)),
  ),

  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: const Color(0xFF18221C),

    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),

    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: Color(0xFF2C3A31)),
    ),

    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: Color(0xFF2C3A31)),
    ),

    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: Color(0xFF63B884), width: 2),
    ),

    hintStyle: const TextStyle(color: Color(0xFF91A097)),

    labelStyle: const TextStyle(color: Color(0xFF91A097)),
  ),

  navigationBarTheme: NavigationBarThemeData(
    backgroundColor: const Color(0xFF18221C),
    elevation: 0,

    indicatorColor: const Color(0xFF294936),

    height: 72,

    labelTextStyle: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return const TextStyle(
          color: Color(0xFFBCE6C9),
          fontSize: 12,
          fontWeight: FontWeight.w600,
        );
      }

      return const TextStyle(color: Color(0xFF91A097), fontSize: 12);
    }),

    iconTheme: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return const IconThemeData(color: Color(0xFF63B884));
      }

      return const IconThemeData(color: Color(0xFF91A097));
    }),
  ),

  dividerTheme: const DividerThemeData(color: Color(0xFF2C3A31), thickness: 1),

  textTheme: const TextTheme(
    displayLarge: TextStyle(
      color: Color(0xFFEAF2EC),
      fontSize: 36,
      fontWeight: FontWeight.w700,
      height: 1.15,
    ),

    displayMedium: TextStyle(
      color: Color(0xFFEAF2EC),
      fontSize: 30,
      fontWeight: FontWeight.w700,
    ),

    headlineLarge: TextStyle(
      color: Color(0xFFEAF2EC),
      fontSize: 26,
      fontWeight: FontWeight.w700,
    ),

    headlineMedium: TextStyle(
      color: Color(0xFFEAF2EC),
      fontSize: 22,
      fontWeight: FontWeight.w700,
    ),

    titleLarge: TextStyle(
      color: Color(0xFFEAF2EC),
      fontSize: 21,
      fontWeight: FontWeight.w600,
    ),

    titleMedium: TextStyle(
      color: Color(0xFFEAF2EC),
      fontSize: 17,
      fontWeight: FontWeight.w600,
    ),

    bodyLarge: TextStyle(color: Color(0xFFD7E1DA), fontSize: 17, height: 1.45),

    bodyMedium: TextStyle(color: Color(0xFFD7E1DA), fontSize: 15, height: 1.4),

    bodySmall: TextStyle(color: Color(0xFF91A097), fontSize: 13, height: 1.4),

    labelLarge: TextStyle(
      color: Color(0xFFEAF2EC),
      fontSize: 15,
      fontWeight: FontWeight.w600,
    ),
  ),
);

// ============================================================
// THEME PROVIDER
// ============================================================

final themeProvider = StateProvider<ThemeMode>((ref) {
  return ThemeMode.light;
});
