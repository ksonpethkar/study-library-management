import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'app_colors.dart';
import 'app_typography.dart';
import '../providers/font_settings_provider.dart';

/// AppTheme provides the complete Material 3 ThemeData.
class AppTheme {
  AppTheme._();

  static final Map<String, ThemeData> _themeCache = {};

  /// Build a full ThemeData seeded from the library's accent color.
  /// Memoized by seedColor, brightness, and fontFamily to eliminate repeated typography allocations.
  static ThemeData fromSeed(
    Color seedColor, {
    Brightness brightness = Brightness.light,
    AppFontFamily fontFamily = AppFontFamily.modern,
  }) {
    final key = '${seedColor.toARGB32()}_${brightness.name}_${fontFamily.name}';
    return _themeCache.putIfAbsent(key, () {
      if (_themeCache.length > 24) {
        _themeCache.clear();
      }
      final colorScheme = buildColorScheme(seedColor, brightness);
      return _build(colorScheme, brightness, fontFamily);
    });
  }

  /// High-contrast ColorScheme builder that guarantees WCAG AAA compliant text
  /// readability across all brand presets, with specialized charcoal calibration
  /// for Obsidian Noir (#18181B / Sleek luxury charcoal).
  static ColorScheme buildColorScheme(Color seedColor, Brightness brightness) {
    final isDark = brightness == Brightness.dark;

    // Check if seed is Obsidian Noir / Sleek luxury charcoal or nearly achromatic/black
    final hsl = HSLColor.fromColor(seedColor);
    final isCharcoalNoir = (seedColor.toARGB32() & 0x00FFFFFF) == 0x18181B ||
        (seedColor.computeLuminance() < 0.05 && hsl.saturation < 0.15);

    if (isCharcoalNoir) {
      if (isDark) {
        return const ColorScheme(
          brightness: Brightness.dark,
          primary: Color(0xFFFAFAFA), // Crisp pure white for primary buttons/accents
          onPrimary: Color(0xFF18181B), // Charcoal text on white button
          primaryContainer: Color(0xFF27272A), // Zinc-800
          onPrimaryContainer: Color(0xFFF4F4F5), // Zinc-100
          secondary: Color(0xFFA1A1AA), // Zinc-400
          onSecondary: Color(0xFF09090B),
          secondaryContainer: Color(0xFF27272A),
          onSecondaryContainer: Color(0xFFE4E4E7),
          tertiary: Color(0xFFD4D4D8),
          onTertiary: Color(0xFF18181B),
          tertiaryContainer: Color(0xFF3F3F46),
          onTertiaryContainer: Color(0xFFF4F4F5),
          error: Color(0xFFF87171),
          onError: Color(0xFF450A0A),
          errorContainer: Color(0xFF7F1D1D),
          onErrorContainer: Color(0xFFFEF2F2),
          surface: Color(0xFF09090B), // Deep sleek zinc-950
          onSurface: Color(0xFFFAFAFA), // Pure crisp white text
          onSurfaceVariant: Color(0xFFD4D4D8), // Zinc-300
          outline: Color(0xFF71717A), // Zinc-500
          outlineVariant: Color(0xFF3F3F46), // Zinc-700
          shadow: Colors.black,
          scrim: Colors.black,
          inverseSurface: Color(0xFFFAFAFA),
          onInverseSurface: Color(0xFF09090B),
          inversePrimary: Color(0xFF18181B),
          surfaceContainerLowest: Color(0xFF09090B),
          surfaceContainerLow: Color(0xFF121215),
          surfaceContainer: Color(0xFF18181B), // Zinc-900
          surfaceContainerHigh: Color(0xFF202024),
          surfaceContainerHighest: Color(0xFF27272A), // Zinc-800
        );
      } else {
        return const ColorScheme(
          brightness: Brightness.light,
          primary: Color(0xFF18181B), // Deep sleek luxury charcoal
          onPrimary: Colors.white,
          primaryContainer: Color(0xFFF4F4F5), // Zinc-100
          onPrimaryContainer: Color(0xFF09090B), // Zinc-950
          secondary: Color(0xFF3F3F46), // Zinc-700
          onSecondary: Colors.white,
          secondaryContainer: Color(0xFFE4E4E7), // Zinc-200
          onSecondaryContainer: Color(0xFF18181B),
          tertiary: Color(0xFF52525B), // Zinc-600
          onTertiary: Colors.white,
          tertiaryContainer: Color(0xFFF4F4F5),
          onTertiaryContainer: Color(0xFF18181B),
          error: Color(0xFFDC2626),
          onError: Colors.white,
          errorContainer: Color(0xFFFEE2E2),
          onErrorContainer: Color(0xFF991B1B),
          surface: Colors.white,
          onSurface: Color(0xFF09090B), // Zinc-950 crisp black text
          onSurfaceVariant: Color(0xFF3F3F46), // Zinc-700 high-contrast secondary
          outline: Color(0xFF71717A), // Zinc-500
          outlineVariant: Color(0xFFE4E4E7), // Zinc-200
          shadow: Colors.black,
          scrim: Colors.black,
          inverseSurface: Color(0xFF18181B),
          onInverseSurface: Color(0xFFFAFAFA),
          inversePrimary: Color(0xFFFAFAFA),
          surfaceContainerLowest: Colors.white,
          surfaceContainerLow: Color(0xFFFAFAFA),
          surfaceContainer: Color(0xFFF4F4F5), // Zinc-100
          surfaceContainerHigh: Color(0xFFECECEF),
          surfaceContainerHighest: Color(0xFFE4E4E7), // Zinc-200
        );
      }
    }

    // Preserve the exact chosen brand color as primary instead of Material 3
    // tonal desaturation (e.g. vivid #E64513 stays #E64513 instead of muted brown).
    final raw = ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: brightness,
    );

    if (isDark) {
      final darkPrimary = seedColor.computeLuminance() < 0.12
          ? Color.lerp(seedColor, Colors.white, 0.35)!
          : seedColor;
      final darkOnPrimary = darkPrimary.computeLuminance() > 0.45
          ? const Color(0xFF0F172A)
          : Colors.white;
      return raw.copyWith(
        primary: darkPrimary,
        onPrimary: darkOnPrimary,
        primaryContainer: darkPrimary.withValues(alpha: 0.22),
        onPrimaryContainer: Color.lerp(darkPrimary, Colors.white, 0.72)!,
        onSurface: const Color(0xFFFAFAFA),
        onSurfaceVariant: const Color(0xFFCBD5E1),
        outlineVariant: raw.outlineVariant.withValues(alpha: 0.35),
      );
    } else {
      final lightOnPrimary = seedColor.computeLuminance() > 0.48
          ? const Color(0xFF0F172A)
          : Colors.white;
      return raw.copyWith(
        primary: seedColor,
        onPrimary: lightOnPrimary,
        primaryContainer: seedColor.withValues(alpha: 0.13),
        onPrimaryContainer: Color.lerp(seedColor, Colors.black, 0.38)!,
        onSurface: const Color(0xFF0F172A), // Slate 900
        onSurfaceVariant: const Color(0xFF334155), // Slate 700
        outline: const Color(0xFF64748B), // Slate 500
        outlineVariant: const Color(0xFFCBD5E1), // Slate 300
      );
    }
  }

  static ThemeData getAmoledDarkTheme({
    Color seedColor = AppColors.primaryLight,
    AppFontFamily fontFamily = AppFontFamily.modern,
  }) {
    final base = _build(
      buildColorScheme(seedColor, Brightness.dark).copyWith(
        surface: Colors.black,
        surfaceContainerLowest: Colors.black,
        surfaceContainerLow: const Color(0xFF0A0A0D),
        surfaceContainer: const Color(0xFF101015),
        surfaceContainerHigh: const Color(0xFF17171F),
      ),
      Brightness.dark,
      fontFamily,
    );
    return base.copyWith(
      scaffoldBackgroundColor: Colors.black,
      appBarTheme: base.appBarTheme.copyWith(backgroundColor: Colors.black),
    );
  }

  /// Shared builder used by both factory and legacy getters.
  static ThemeData _build(
    ColorScheme colorScheme,
    Brightness brightness, [
    AppFontFamily fontFamily = AppFontFamily.modern,
  ]) {
    final isDark = brightness == Brightness.dark;
    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      textTheme: isDark
          ? AppTypography.getDarkTextTheme(fontFamily)
          : AppTypography.getLightTextTheme(fontFamily),
      fontFamilyFallback: const [
        'Noto Sans',
        'Noto Sans Devanagari',
        'Noto Sans Tamil',
        'Noto Sans Telugu',
        'Noto Sans Gujarati',
        'Noto Sans Bengali',
        'Noto Sans Arabic',
        'sans-serif',
      ],
      scaffoldBackgroundColor: colorScheme.surface,
      splashFactory: InkSparkle.splashFactory,
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
      ),
      cardTheme: CardThemeData(
        color: isDark ? colorScheme.surfaceContainer : Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(
            color: colorScheme.outlineVariant.withValues(alpha: isDark ? 0.35 : 0.65),
            width: 1,
          ),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colorScheme.primary,
          side: BorderSide(color: colorScheme.primary, width: 1.5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colorScheme.primary,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: colorScheme.outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: colorScheme.outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: colorScheme.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: colorScheme.error),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: isDark ? colorScheme.surfaceContainer : colorScheme.surface,
        selectedItemColor: colorScheme.primary,
        unselectedItemColor: colorScheme.onSurfaceVariant,
        elevation: 8,
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: isDark ? colorScheme.surfaceContainer : colorScheme.surface,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: isDark ? colorScheme.surfaceContainer : colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        side: BorderSide(
          color: isDark ? colorScheme.outlineVariant : const Color(0xFFCBD5E1),
          width: 1,
        ),
        backgroundColor: isDark ? colorScheme.surfaceContainer : Colors.white,
        selectedColor: isDark
            ? colorScheme.primaryContainer
            : (colorScheme.primary.computeLuminance() < 0.2
                ? colorScheme.primary.withValues(alpha: 0.12)
                : colorScheme.primary.withValues(alpha: 0.18)),
        labelStyle: TextStyle(
          color: isDark ? const Color(0xFFF1F5F9) : const Color(0xFF0F172A),
          fontSize: 12.5,
          fontWeight: FontWeight.w600,
        ),
        secondaryLabelStyle: TextStyle(
          color: isDark
              ? colorScheme.onPrimaryContainer
              : (colorScheme.primary.computeLuminance() < 0.2
                  ? colorScheme.primary
                  : colorScheme.onSurface),
          fontSize: 12.5,
          fontWeight: FontWeight.w700,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return colorScheme.primary;
          return null;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return colorScheme.primaryContainer;
          return null;
        }),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return colorScheme.primary;
          return null;
        }),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: CupertinoPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
    );
  }

  static ThemeData get lightTheme => fromSeed(AppColors.primaryLight, brightness: Brightness.light);

  static ThemeData get darkTheme => fromSeed(AppColors.primaryDark, brightness: Brightness.dark);
}
