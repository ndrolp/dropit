import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';

// ============================================================
// COLORS
// ============================================================

/// Light-mode brand and neutral colours. Prefer `Theme.of(context)` and
/// [StatusColors] in widgets; these constants exist for the few places that
/// need a fixed colour regardless of brightness.
class AppColors {
  AppColors._();

  // Brand: a softened sage green.
  static const green = Color(0xFF357F58);
  static const greenDark = Color(0xFF1E4D35);
  static const greenLight = Color(0xFFDDF0E4);
  static const greenMuted = Color(0xFFB5DEC4);

  // Backgrounds
  static const cream = Color(0xFFF8F7F3);
  static const white = Color(0xFFFFFFFF);

  // Pastel accents
  static const coral = Color(0xFFEE9A7C);
  static const yellow = Color(0xFFE8C557);
  static const lavender = Color(0xFFA898E3);
  static const sky = Color(0xFF84B2E3);

  // Neutral
  static const text = Color(0xFF1F2A24);
  static const textSecondary = Color(0xFF66706A);
  static const border = Color(0xFFE7E4DB);
  static const disabled = Color(0xFFBFC5C1);
}

// ============================================================
// STATUS COLORS
// ============================================================

/// One pastel tone: a soft [fill], a slightly deeper [border], a dark [ink]
/// that stays readable on the fill, and a [solid] mid-tone for dots and
/// chart marks.
@immutable
class StatusTone {
  const StatusTone({
    required this.fill,
    required this.border,
    required this.ink,
    required this.solid,
  });

  final Color fill;
  final Color border;
  final Color ink;
  final Color solid;

  static StatusTone lerp(StatusTone a, StatusTone b, double t) => StatusTone(
    fill: Color.lerp(a.fill, b.fill, t)!,
    border: Color.lerp(a.border, b.border, t)!,
    ink: Color.lerp(a.ink, b.ink, t)!,
    solid: Color.lerp(a.solid, b.solid, t)!,
  );
}

/// The pastel tone for every plan and smoking status, so the timeline,
/// summaries and charts colour the same thing the same way.
@immutable
class StatusColors extends ThemeExtension<StatusColors> {
  const StatusColors({
    required this.smoked,
    required this.skipped,
    required this.unplanned,
    required this.scheduled,
    required this.pending,
  });

  /// A Planned cigarette the user smoked.
  final StatusTone smoked;

  /// A Planned cigarette the user chose not to smoke.
  final StatusTone skipped;

  /// An Unplanned smoke.
  final StatusTone unplanned;

  /// A Planned cigarette still ahead today.
  final StatusTone scheduled;

  /// A Pending confirmation from a past day.
  final StatusTone pending;

  /// The theme's status colours, falling back to the built-in palette when
  /// the theme has none (e.g. a bare `MaterialApp` in a widget test).
  static StatusColors of(BuildContext context) {
    final theme = Theme.of(context);
    return theme.extension<StatusColors>() ??
        _statusColorsFor(theme.brightness == Brightness.dark ? _dark : _light);
  }

  @override
  StatusColors copyWith({
    StatusTone? smoked,
    StatusTone? skipped,
    StatusTone? unplanned,
    StatusTone? scheduled,
    StatusTone? pending,
  }) => StatusColors(
    smoked: smoked ?? this.smoked,
    skipped: skipped ?? this.skipped,
    unplanned: unplanned ?? this.unplanned,
    scheduled: scheduled ?? this.scheduled,
    pending: pending ?? this.pending,
  );

  @override
  StatusColors lerp(StatusColors? other, double t) {
    if (other == null) return this;
    return StatusColors(
      smoked: StatusTone.lerp(smoked, other.smoked, t),
      skipped: StatusTone.lerp(skipped, other.skipped, t),
      unplanned: StatusTone.lerp(unplanned, other.unplanned, t),
      scheduled: StatusTone.lerp(scheduled, other.scheduled, t),
      pending: StatusTone.lerp(pending, other.pending, t),
    );
  }
}

/// The raw pastel tones, for decoration that is not a status (card header
/// badges, feature accents). Status-bearing UI uses [StatusColors].
@immutable
class Pastels extends ThemeExtension<Pastels> {
  const Pastels({
    required this.mint,
    required this.peach,
    required this.butter,
    required this.lavender,
    required this.sky,
  });

  final StatusTone mint;
  final StatusTone peach;
  final StatusTone butter;
  final StatusTone lavender;
  final StatusTone sky;

  static Pastels of(BuildContext context) {
    final theme = Theme.of(context);
    return theme.extension<Pastels>() ??
        _pastelsFor(theme.brightness == Brightness.dark ? _dark : _light);
  }

  @override
  Pastels copyWith({
    StatusTone? mint,
    StatusTone? peach,
    StatusTone? butter,
    StatusTone? lavender,
    StatusTone? sky,
  }) => Pastels(
    mint: mint ?? this.mint,
    peach: peach ?? this.peach,
    butter: butter ?? this.butter,
    lavender: lavender ?? this.lavender,
    sky: sky ?? this.sky,
  );

  @override
  Pastels lerp(Pastels? other, double t) {
    if (other == null) return this;
    return Pastels(
      mint: StatusTone.lerp(mint, other.mint, t),
      peach: StatusTone.lerp(peach, other.peach, t),
      butter: StatusTone.lerp(butter, other.butter, t),
      lavender: StatusTone.lerp(lavender, other.lavender, t),
      sky: StatusTone.lerp(sky, other.sky, t),
    );
  }
}

// ============================================================
// PALETTES
// ============================================================

class _Palette {
  const _Palette({
    required this.brightness,
    required this.background,
    required this.surface,
    required this.surfaceContainer,
    required this.surfaceContainerHigh,
    required this.border,
    required this.borderStrong,
    required this.text,
    required this.textSecondary,
    required this.primary,
    required this.onPrimary,
    required this.mint,
    required this.peach,
    required this.butter,
    required this.lavender,
    required this.sky,
  });

  final Brightness brightness;
  final Color background;
  final Color surface;
  final Color surfaceContainer;
  final Color surfaceContainerHigh;
  final Color border;
  final Color borderStrong;
  final Color text;
  final Color textSecondary;
  final Color primary;
  final Color onPrimary;
  final StatusTone mint;
  final StatusTone peach;
  final StatusTone butter;
  final StatusTone lavender;
  final StatusTone sky;
}

const _light = _Palette(
  brightness: Brightness.light,
  background: AppColors.cream,
  surface: AppColors.white,
  surfaceContainer: Color(0xFFF3F2EC),
  surfaceContainerHigh: Color(0xFFECEAE2),
  border: AppColors.border,
  borderStrong: Color(0xFFD6D2C6),
  text: AppColors.text,
  textSecondary: AppColors.textSecondary,
  primary: AppColors.green,
  onPrimary: Colors.white,
  mint: StatusTone(
    fill: Color(0xFFDDF0E4),
    border: Color(0xFFB5DEC4),
    ink: Color(0xFF24633F),
    solid: Color(0xFF5BAE7F),
  ),
  peach: StatusTone(
    fill: Color(0xFFFDE3D8),
    border: Color(0xFFF6C2AE),
    ink: Color(0xFF9A4A30),
    solid: Color(0xFFEE9A7C),
  ),
  butter: StatusTone(
    fill: Color(0xFFFBF0C9),
    border: Color(0xFFF0DB8E),
    ink: Color(0xFF7A6115),
    solid: Color(0xFFE8C557),
  ),
  lavender: StatusTone(
    fill: Color(0xFFECE7FA),
    border: Color(0xFFD3CAF2),
    ink: Color(0xFF57489A),
    solid: Color(0xFFA898E3),
  ),
  sky: StatusTone(
    fill: Color(0xFFE0EDFA),
    border: Color(0xFFBCD6F2),
    ink: Color(0xFF2F5E8C),
    solid: Color(0xFF84B2E3),
  ),
);

const _dark = _Palette(
  brightness: Brightness.dark,
  background: Color(0xFF121614),
  surface: Color(0xFF1A1F1C),
  surfaceContainer: Color(0xFF222824),
  surfaceContainerHigh: Color(0xFF2A312C),
  border: Color(0xFF2E3631),
  borderStrong: Color(0xFF3C4640),
  text: Color(0xFFECF1EE),
  textSecondary: Color(0xFF9AA59F),
  primary: Color(0xFF8FD1AB),
  onPrimary: Color(0xFF0F2A1C),
  mint: StatusTone(
    fill: Color(0xFF1F3A2B),
    border: Color(0xFF2E5540),
    ink: Color(0xFF9ED9B5),
    solid: Color(0xFF6FBF91),
  ),
  peach: StatusTone(
    fill: Color(0xFF3D2620),
    border: Color(0xFF5A372C),
    ink: Color(0xFFF7B9A1),
    solid: Color(0xFFE99577),
  ),
  butter: StatusTone(
    fill: Color(0xFF3A321A),
    border: Color(0xFF564A24),
    ink: Color(0xFFF2D98A),
    solid: Color(0xFFD9B954),
  ),
  lavender: StatusTone(
    fill: Color(0xFF2A2640),
    border: Color(0xFF3F385E),
    ink: Color(0xFFC7BBF3),
    solid: Color(0xFF9D8EDB),
  ),
  sky: StatusTone(
    fill: Color(0xFF1E2C3B),
    border: Color(0xFF2D4258),
    ink: Color(0xFFA9CBEF),
    solid: Color(0xFF7EA9D8),
  ),
);

Pastels _pastelsFor(_Palette p) => Pastels(
  mint: p.mint,
  peach: p.peach,
  butter: p.butter,
  lavender: p.lavender,
  sky: p.sky,
);

StatusColors _statusColorsFor(_Palette p) => StatusColors(
  smoked: p.peach,
  skipped: p.mint,
  unplanned: p.butter,
  scheduled: p.lavender,
  pending: p.sky,
);

// ============================================================
// THEME BUILDER
// ============================================================

ThemeData _buildTheme(_Palette p) {
  final scheme = ColorScheme(
    brightness: p.brightness,
    primary: p.primary,
    onPrimary: p.onPrimary,
    primaryContainer: p.mint.fill,
    onPrimaryContainer: p.mint.ink,
    secondary: p.peach.solid,
    onSecondary: p.brightness == Brightness.light
        ? const Color(0xFF3B1A10)
        : const Color(0xFF2A120B),
    secondaryContainer: p.peach.fill,
    onSecondaryContainer: p.peach.ink,
    tertiary: p.butter.solid,
    onTertiary: const Color(0xFF3A2E08),
    tertiaryContainer: p.butter.fill,
    onTertiaryContainer: p.butter.ink,
    error: p.brightness == Brightness.light
        ? const Color(0xFFC4553A)
        : const Color(0xFFF2A28A),
    onError: p.brightness == Brightness.light
        ? Colors.white
        : const Color(0xFF2A120B),
    errorContainer: p.peach.fill,
    onErrorContainer: p.peach.ink,
    surface: p.surface,
    onSurface: p.text,
    onSurfaceVariant: p.textSecondary,
    surfaceContainerLowest: p.surface,
    surfaceContainerLow: p.background,
    surfaceContainer: p.surfaceContainer,
    surfaceContainerHigh: p.surfaceContainerHigh,
    surfaceContainerHighest: p.surfaceContainerHigh,
    outline: p.borderStrong,
    outlineVariant: p.border,
    shadow: Colors.black,
    scrim: Colors.black,
    inverseSurface: p.text,
    onInverseSurface: p.background,
    inversePrimary: p.mint.solid,
    surfaceTint: Colors.transparent,
  );

  final radius12 = BorderRadius.circular(12);
  final radius16 = BorderRadius.circular(16);
  final radius20 = BorderRadius.circular(20);
  final borderSide = BorderSide(color: p.border);

  OutlineInputBorder inputBorder(Color color, [double width = 1]) =>
      OutlineInputBorder(
        borderRadius: radius16,
        borderSide: BorderSide(color: color, width: width),
      );

  const buttonText = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.1,
  );

  return ThemeData(
    useMaterial3: true,
    brightness: p.brightness,
    colorScheme: scheme,
    scaffoldBackgroundColor: p.background,
    canvasColor: p.background,
    splashFactory: InkSparkle.splashFactory,
    extensions: [_statusColorsFor(p), _pastelsFor(p)],

    appBarTheme: AppBarTheme(
      backgroundColor: p.background,
      foregroundColor: p.text,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: TextStyle(
        color: p.text,
        fontSize: 18,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.2,
      ),
    ),

    // ------------------------------------------------------------
    // SURFACES
    // ------------------------------------------------------------
    cardTheme: CardThemeData(
      color: p.surface,
      elevation: 0,
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: radius20, side: borderSide),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: p.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: borderSide,
      ),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: p.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      dragHandleColor: p.borderStrong,
      dragHandleSize: const Size(40, 4),
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        side: borderSide,
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: p.text,
      contentTextStyle: TextStyle(color: p.background, fontSize: 15),
      shape: RoundedRectangleBorder(borderRadius: radius16),
    ),
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(color: p.text, borderRadius: radius12),
      textStyle: TextStyle(color: p.background, fontSize: 13),
    ),

    // ------------------------------------------------------------
    // BUTTONS
    // ------------------------------------------------------------
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: p.primary,
        foregroundColor: p.onPrimary,
        disabledBackgroundColor: p.surfaceContainerHigh,
        disabledForegroundColor: p.textSecondary,
        elevation: 0,
        minimumSize: const Size(double.infinity, 54),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: radius16),
        textStyle: buttonText,
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: p.primary,
        foregroundColor: p.onPrimary,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: radius16),
        textStyle: buttonText,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: p.mint.ink,
        backgroundColor: p.mint.fill,
        minimumSize: const Size(double.infinity, 54),
        side: BorderSide(color: p.mint.border, width: 1.2),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: radius16),
        textStyle: buttonText,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: p.primary,
        shape: RoundedRectangleBorder(borderRadius: radius12),
        textStyle: const TextStyle(fontWeight: FontWeight.w600),
      ),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(
        foregroundColor: p.text,
        shape: RoundedRectangleBorder(borderRadius: radius12),
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: p.primary,
      foregroundColor: p.onPrimary,
      elevation: 0,
      highlightElevation: 0,
      shape: RoundedRectangleBorder(borderRadius: radius20),
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: ButtonStyle(
        side: WidgetStatePropertyAll(BorderSide(color: p.border)),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(borderRadius: radius12),
        ),
        backgroundColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? p.mint.fill : p.surface,
        ),
        foregroundColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? p.mint.ink : p.text,
        ),
      ),
    ),

    // ------------------------------------------------------------
    // SELECTION CONTROLS
    // ------------------------------------------------------------
    chipTheme: ChipThemeData(
      backgroundColor: p.surface,
      selectedColor: p.mint.fill,
      secondarySelectedColor: p.mint.fill,
      checkmarkColor: p.mint.ink,
      side: WidgetStateBorderSide.resolveWith(
        (s) => BorderSide(
          color: s.contains(WidgetState.selected) ? p.mint.border : p.border,
        ),
      ),
      labelStyle: TextStyle(
        color: p.text,
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
      iconTheme: IconThemeData(color: p.mint.ink, size: 18),
      shape: RoundedRectangleBorder(borderRadius: radius12),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected) ? p.surface : p.borderStrong,
      ),
      trackColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected)
            ? p.primary
            : p.surfaceContainerHigh,
      ),
      trackOutlineColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected) ? p.primary : p.borderStrong,
      ),
    ),
    checkboxTheme: CheckboxThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      side: BorderSide(color: p.borderStrong, width: 1.5),
      fillColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected) ? p.primary : null,
      ),
    ),
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected) ? p.primary : p.borderStrong,
      ),
    ),
    sliderTheme: SliderThemeData(
      activeTrackColor: p.primary,
      inactiveTrackColor: p.mint.fill,
      thumbColor: p.primary,
      overlayColor: p.primary.withValues(alpha: 0.12),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: p.primary,
      linearTrackColor: p.surfaceContainer,
      circularTrackColor: p.surfaceContainer,
      linearMinHeight: 8,
      borderRadius: BorderRadius.circular(99),
    ),

    // ------------------------------------------------------------
    // INPUTS
    // ------------------------------------------------------------
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: p.surface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: inputBorder(p.border),
      enabledBorder: inputBorder(p.border),
      focusedBorder: inputBorder(p.primary, 1.6),
      errorBorder: inputBorder(scheme.error),
      focusedErrorBorder: inputBorder(scheme.error, 1.6),
      hintStyle: TextStyle(color: p.textSecondary),
      labelStyle: TextStyle(color: p.textSecondary),
      floatingLabelStyle: TextStyle(color: p.primary),
      prefixIconColor: p.textSecondary,
      suffixIconColor: p.textSecondary,
    ),
    timePickerTheme: TimePickerThemeData(
      backgroundColor: p.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(28),
        side: borderSide,
      ),
      dialBackgroundColor: p.surfaceContainer,
      hourMinuteColor: WidgetStateColor.resolveWith(
        (s) =>
            s.contains(WidgetState.selected) ? p.mint.fill : p.surfaceContainer,
      ),
      hourMinuteTextColor: WidgetStateColor.resolveWith(
        (s) => s.contains(WidgetState.selected) ? p.mint.ink : p.text,
      ),
      dayPeriodBorderSide: borderSide,
      dayPeriodColor: WidgetStateColor.resolveWith(
        (s) => s.contains(WidgetState.selected)
            ? p.peach.fill
            : Colors.transparent,
      ),
      dayPeriodTextColor: WidgetStateColor.resolveWith(
        (s) => s.contains(WidgetState.selected) ? p.peach.ink : p.text,
      ),
    ),
    datePickerTheme: DatePickerThemeData(
      backgroundColor: p.surface,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(28),
        side: borderSide,
      ),
    ),

    // ------------------------------------------------------------
    // LISTS & NAVIGATION
    // ------------------------------------------------------------
    listTileTheme: ListTileThemeData(
      iconColor: p.textSecondary,
      shape: RoundedRectangleBorder(borderRadius: radius16),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: p.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      height: 72,
      indicatorColor: p.mint.fill,
      indicatorShape: RoundedRectangleBorder(
        borderRadius: radius16,
        side: BorderSide(color: p.mint.border),
      ),
      labelTextStyle: WidgetStateProperty.resolveWith(
        (s) => TextStyle(
          color: s.contains(WidgetState.selected)
              ? p.mint.ink
              : p.textSecondary,
          fontSize: 12,
          fontWeight: s.contains(WidgetState.selected)
              ? FontWeight.w600
              : FontWeight.w500,
        ),
      ),
      iconTheme: WidgetStateProperty.resolveWith(
        (s) => IconThemeData(
          color: s.contains(WidgetState.selected)
              ? p.mint.ink
              : p.textSecondary,
        ),
      ),
    ),
    dividerTheme: DividerThemeData(color: p.border, thickness: 1, space: 1),

    // ------------------------------------------------------------
    // TEXT
    // ------------------------------------------------------------
    textTheme: TextTheme(
      displayLarge: TextStyle(
        color: p.text,
        fontSize: 36,
        fontWeight: FontWeight.w700,
        height: 1.12,
        letterSpacing: -1.0,
      ),
      displayMedium: TextStyle(
        color: p.text,
        fontSize: 30,
        fontWeight: FontWeight.w700,
        height: 1.15,
        letterSpacing: -0.8,
      ),
      headlineLarge: TextStyle(
        color: p.text,
        fontSize: 28,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.6,
      ),
      headlineMedium: TextStyle(
        color: p.text,
        fontSize: 24,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.5,
      ),
      titleLarge: TextStyle(
        color: p.text,
        fontSize: 20,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.3,
      ),
      titleMedium: TextStyle(
        color: p.text,
        fontSize: 16,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.1,
      ),
      titleSmall: TextStyle(
        color: p.text,
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: TextStyle(color: p.text, fontSize: 16, height: 1.45),
      bodyMedium: TextStyle(color: p.text, fontSize: 14.5, height: 1.4),
      bodySmall: TextStyle(color: p.textSecondary, fontSize: 13, height: 1.4),
      labelLarge: TextStyle(
        color: p.text,
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
      labelMedium: TextStyle(
        color: p.textSecondary,
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
      ),
      labelSmall: TextStyle(
        color: p.textSecondary,
        fontSize: 11,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.4,
      ),
    ),
  );
}

// ============================================================
// THEMES
// ============================================================

final lightTheme = _buildTheme(_light);

final darkTheme = _buildTheme(_dark);

// ============================================================
// THEME PROVIDER
// ============================================================

final themeProvider = StateProvider<ThemeMode>((ref) {
  return ThemeMode.light;
});
