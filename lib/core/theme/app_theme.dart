import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

abstract final class AppTheme {
  static const displayFont = 'Outfit';
  static const bodyFont = 'Inter';

  static ThemeData get dark => _build(
    ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.violetLight,
      onPrimary: Colors.white,
      primaryContainer: AppColors.violet,
      onPrimaryContainer: Colors.white,
      secondary: AppColors.pink,
      onSecondary: Colors.white,
      secondaryContainer: const Color(0xFF33276E),
      onSecondaryContainer: Colors.white,
      tertiary: AppColors.mint,
      onTertiary: AppColors.ink,
      error: AppColors.coral,
      onError: Colors.white,
      surface: AppColors.ink,
      onSurface: const Color(0xFFF1EFFF),
      onSurfaceVariant: const Color(0xFFA9A4C9),
      surfaceContainerLowest: AppColors.ink,
      surfaceContainerLow: AppColors.night,
      surfaceContainer: AppColors.night,
      surfaceContainerHigh: AppColors.nightHigh,
      surfaceContainerHighest: AppColors.nightHighest,
      outline: const Color(0xFF3A3566),
      outlineVariant: const Color(0xFF26224A),
    ),
  );

  static ThemeData get light => _build(
    ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.violet,
      onPrimary: Colors.white,
      primaryContainer: const Color(0xFFE6E0FF),
      onPrimaryContainer: const Color(0xFF22145C),
      secondary: const Color(0xFFE0336F),
      onSecondary: Colors.white,
      secondaryContainer: const Color(0xFFFFDCE7),
      onSecondaryContainer: const Color(0xFF4A0F27),
      tertiary: const Color(0xFF0FA874),
      onTertiary: Colors.white,
      error: const Color(0xFFD93B40),
      onError: Colors.white,
      surface: AppColors.paper,
      onSurface: const Color(0xFF17142E),
      onSurfaceVariant: const Color(0xFF5E5A7A),
      surfaceContainerLowest: AppColors.cloud,
      surfaceContainerLow: AppColors.cloud,
      surfaceContainer: AppColors.cloud,
      surfaceContainerHigh: AppColors.mist,
      surfaceContainerHighest: const Color(0xFFE2DFF2),
      outline: const Color(0xFFD3CFE8),
      outlineVariant: const Color(0xFFE6E3F3),
    ),
  );

  static ThemeData _build(ColorScheme scheme) {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      fontFamily: bodyFont,
      scaffoldBackgroundColor: scheme.surface,
    );
    // Incluye tamaños (geometría) para que los estilos derivados no queden sin tamaño.
    final t = Typography.englishLike2021.merge(base.textTheme);
    TextStyle? d(TextStyle? s, FontWeight w, {double? ls}) =>
        s?.copyWith(fontFamily: displayFont, fontWeight: w, letterSpacing: ls);

    final textTheme = t
        .copyWith(
          displayLarge: d(t.displayLarge, FontWeight.w700, ls: -1.5),
          displayMedium: d(t.displayMedium, FontWeight.w700, ls: -1),
          displaySmall: d(t.displaySmall, FontWeight.w700, ls: -0.5),
          headlineLarge: d(t.headlineLarge, FontWeight.w700, ls: -0.5),
          headlineMedium: d(t.headlineMedium, FontWeight.w700, ls: -0.3),
          headlineSmall: d(t.headlineSmall, FontWeight.w600),
          titleLarge: d(t.titleLarge, FontWeight.w600),
          titleMedium: t.titleMedium?.copyWith(fontWeight: FontWeight.w600),
          titleSmall: t.titleSmall?.copyWith(fontWeight: FontWeight.w600),
          labelLarge: t.labelLarge?.copyWith(fontWeight: FontWeight.w600),
        )
        .apply(bodyColor: scheme.onSurface, displayColor: scheme.onSurface);

    final isDark = scheme.brightness == Brightness.dark;
    final radius = BorderRadius.circular(20);

    return base.copyWith(
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        surfaceTintColor: Colors.transparent,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
      ),
      cardTheme: CardThemeData(
        color: scheme.surfaceContainerLow,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(color: scheme.outlineVariant),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: isDark ? AppColors.night : AppColors.cloud,
        surfaceTintColor: Colors.transparent,
        indicatorColor: scheme.primary.withValues(alpha: 0.18),
        height: 72,
        labelTextStyle: WidgetStateProperty.resolveWith(
          (s) => textTheme.labelMedium?.copyWith(
            fontWeight: s.contains(WidgetState.selected)
                ? FontWeight.w700
                : FontWeight.w500,
            color: s.contains(WidgetState.selected)
                ? scheme.onSurface
                : scheme.onSurfaceVariant,
          ),
        ),
        iconTheme: WidgetStateProperty.resolveWith(
          (s) => IconThemeData(
            color: s.contains(WidgetState.selected)
                ? scheme.primary
                : scheme.onSurfaceVariant,
          ),
        ),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: isDark ? AppColors.night : AppColors.cloud,
        indicatorColor: scheme.primary.withValues(alpha: 0.18),
        selectedIconTheme: IconThemeData(color: scheme.primary),
        unselectedIconTheme: IconThemeData(color: scheme.onSurfaceVariant),
        selectedLabelTextStyle: textTheme.labelLarge?.copyWith(
          color: scheme.onSurface,
          fontWeight: FontWeight.w700,
        ),
        unselectedLabelTextStyle: textTheme.labelLarge?.copyWith(
          color: scheme.onSurfaceVariant,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(48, 52),
          padding: const EdgeInsets.symmetric(horizontal: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: textTheme.labelLarge?.copyWith(fontSize: 16),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(48, 52),
          padding: const EdgeInsets.symmetric(horizontal: 24),
          side: BorderSide(color: scheme.outline),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: textTheme.labelLarge?.copyWith(fontSize: 16),
        ),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        side: BorderSide(color: scheme.outline),
        labelStyle: textTheme.labelLarge,
      ),
      listTileTheme: ListTileThemeData(
        iconColor: scheme.onSurfaceVariant,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20),
        shape: RoundedRectangleBorder(borderRadius: radius),
      ),
      dividerTheme: DividerThemeData(color: scheme.outlineVariant, space: 1),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surfaceContainerHigh,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 16,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }
}
