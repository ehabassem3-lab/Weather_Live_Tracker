import 'package:material_ui/material_ui.dart';

class AppTheme {
  AppTheme._();

  // ---------------------------------------------------------------------------
  // Light palette: electric blue + vivid teal, with a violet accent
  // ---------------------------------------------------------------------------
  static const Color lightPrimary = Color(0xFF2563FF);
  static const Color lightOnPrimary = Color(0xFFFFFFFF);

  static const Color lightSecondary = Color(0xFF00B8A3);
  static const Color lightOnSecondary = Color(0xFFFFFFFF);

  static const Color lightTertiary = Color(0xFF7C4DFF);
  static const Color lightOnTertiary = Color(0xFFFFFFFF);

  static const Color lightBackground = Color(0xFFEEF4FF);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceVariant = Color(0xFFDCE8FF);

  static const Color lightOnSurface = Color(0xFF0F1D3D);
  static const Color lightOnSurfaceVariant = Color(0xFF5A6F94);

  static const Color lightOutline = Color(0xFFC3D6F5);

  // ---------------------------------------------------------------------------
  // Dark palette: deep indigo-navy with glowing accents
  // ---------------------------------------------------------------------------
  static const Color darkPrimary = Color(0xFF5B9BFF);
  static const Color darkOnPrimary = Color(0xFF04173A);

  static const Color darkSecondary = Color(0xFF2EE6C5);
  static const Color darkOnSecondary = Color(0xFF00352E);

  static const Color darkTertiary = Color(0xFFA78BFF);
  static const Color darkOnTertiary = Color(0xFF1E0F52);

  static const Color darkBackground = Color(0xFF060C1E);
  static const Color darkSurface = Color(0xFF111B36);
  static const Color darkSurfaceVariant = Color(0xFF1C2B4F);

  static const Color darkOnSurface = Color(0xFFEDF4FF);
  static const Color darkOnSurfaceVariant = Color(0xFF9FB4D8);

  static const Color darkOutline = Color(0xFF2E4370);

  // ---------------------------------------------------------------------------
  // Market semantic colors (gain / loss)
  // ---------------------------------------------------------------------------
  static const Color gainLight = Color(0xFF00B368);
  static const Color gainDark = Color(0xFF2DE08F);

  static const Color lossLight = Color(0xFFF03E5A);
  static const Color lossDark = Color(0xFFFF6B82);

  // ---------------------------------------------------------------------------
  // Weather semantic colors (unchanged names, a bit more vivid)
  // ---------------------------------------------------------------------------
  static const Color sunnyLight = Color(0xFFFF9F0A);
  static const Color sunnyDark = Color(0xFFFFC857);

  static const Color rainLight = Color(0xFF2F7BFF);
  static const Color rainDark = Color(0xFF6FB0FF);

  static const Color cloudyLight = Color(0xFF7391B8);
  static const Color cloudyDark = Color(0xFFA9C0DE);

  static const Color snowLight = Color(0xFF4DB8F0);
  static const Color snowDark = Color(0xFF9BE0FF);

  static const Color alertLight = Color(0xFFF03E5A);
  static const Color alertDark = Color(0xFFFF6B82);

  // ---------------------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------------------
  static Color gain(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? gainDark : gainLight;

  static Color loss(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? lossDark : lossLight;

  /// Main brand gradient: blue to teal.
  static LinearGradient brandGradient(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [colors.primary, colors.secondary],
    );
  }

  /// Livelier gradient: violet to blue to teal. Good for hero banners.
  static LinearGradient vividGradient(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [colors.tertiary, colors.primary, colors.secondary],
    );
  }

  static ThemeData get lightTheme => _buildTheme(Brightness.light);

  static ThemeData get darkTheme => _buildTheme(Brightness.dark);

  static ThemeData _buildTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;

    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: isDark ? darkPrimary : lightPrimary,
          brightness: brightness,
        ).copyWith(
          primary: isDark ? darkPrimary : lightPrimary,
          onPrimary: isDark ? darkOnPrimary : lightOnPrimary,

          secondary: isDark ? darkSecondary : lightSecondary,
          onSecondary: isDark ? darkOnSecondary : lightOnSecondary,

          tertiary: isDark ? darkTertiary : lightTertiary,
          onTertiary: isDark ? darkOnTertiary : lightOnTertiary,

          surface: isDark ? darkSurface : lightSurface,
          onSurface: isDark ? darkOnSurface : lightOnSurface,

          surfaceContainerHighest: isDark
              ? darkSurfaceVariant
              : lightSurfaceVariant,

          onSurfaceVariant: isDark
              ? darkOnSurfaceVariant
              : lightOnSurfaceVariant,

          outline: isDark ? darkOutline : lightOutline,

          error: isDark ? lossDark : lossLight,
        );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: isDark ? darkBackground : lightBackground,
      appBarTheme: AppBarTheme(
        backgroundColor: isDark ? darkBackground : lightBackground,
        foregroundColor: isDark ? darkOnSurface : lightOnSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: isDark ? darkSecondary : lightPrimary,
      ),
      dividerTheme: DividerThemeData(
        color: isDark ? darkOutline : lightOutline,
      ),
    );
  }
}
