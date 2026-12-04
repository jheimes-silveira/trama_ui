import 'package:trama_ui/src/tokens/tr_border_radius.dart';
import 'package:trama_ui/src/tokens/tr_colors.dart';
import 'package:trama_ui/src/tokens/tr_shadows.dart';
import 'package:trama_ui/src/tokens/tr_spacing.dart';
import 'package:trama_ui/src/tokens/tr_typography.dart';
import 'package:flutter/material.dart';

class TrTheme extends ThemeExtension<TrTheme> {
  const TrTheme({
    required this.colors,
    required this.typography,
    required this.spacing,
    required this.borderRadius,
    required this.shadows,
  });

  factory TrTheme.of(BuildContext context) {
    final extension = Theme.of(context).extension<TrTheme>();
    if (extension == null) {
      // Fallback logic as requested in rules: never return null
      final isDark = Theme.of(context).brightness == Brightness.dark;
      return TrTheme(
        colors: isDark ? TrColors.dark() : TrColors.light(),
        typography: TrTypography.regular(),
        spacing: TrSpacing.regular(),
        borderRadius: TrBorderRadius.regular(),
        shadows: TrShadows.regular(),
      );
    }
    return extension;
  }

  final TrColors colors;
  final TrTypography typography;
  final TrSpacing spacing;
  final TrBorderRadius borderRadius;
  final TrShadows shadows;

  @override
  TrTheme copyWith({
    TrColors? colors,
    TrTypography? typography,
    TrSpacing? spacing,
    TrBorderRadius? borderRadius,
    TrShadows? shadows,
  }) {
    return TrTheme(
      colors: colors ?? this.colors,
      typography: typography ?? this.typography,
      spacing: spacing ?? this.spacing,
      borderRadius: borderRadius ?? this.borderRadius,
      shadows: shadows ?? this.shadows,
    );
  }

  @override
  TrTheme lerp(ThemeExtension<TrTheme>? other, double t) {
    if (other is! TrTheme) return this;
    return TrTheme(
      colors: colors.lerp(other.colors, t),
      typography: typography.lerp(other.typography, t),
      spacing: spacing.lerp(other.spacing, t),
      borderRadius: borderRadius.lerp(other.borderRadius, t),
      shadows: shadows.lerp(other.shadows, t),
    );
  }

  static ThemeData light() {
    final trColors = TrColors.light();
    final trTypography = TrTypography.regular();
    final trSpacing = TrSpacing.regular();
    final trRadii = TrBorderRadius.regular();
    final trShadows = TrShadows.regular();

    final scheme = ColorScheme.fromSeed(
      seedColor: trColors.primary,
      primary: trColors.primary,
      primaryContainer: trColors.primaryContainer,
      onPrimaryContainer: trColors.onPrimaryContainer,
      secondary: trColors.secondary,
      secondaryContainer: trColors.secondaryContainer,
      onSecondaryContainer: trColors.onSecondaryContainer,
      tertiary: trColors.tertiary,
      onTertiary: trColors.onTertiary,
      tertiaryContainer: trColors.tertiaryContainer,
      onTertiaryContainer: trColors.onTertiaryContainer,
      surface: trColors.surface,
      surfaceContainerHighest: trColors.surfaceContainerHighest,
      inverseSurface: trColors.inverseSurface,
      onInverseSurface: trColors.onInverseSurface,
      inversePrimary: trColors.inversePrimary,
      error: trColors.error,
      errorContainer: trColors.errorContainer,
      onErrorContainer: trColors.onErrorContainer,
      onPrimary: trColors.onPrimary,
      onSecondary: trColors.onSecondary,
      onSurface: trColors.onSurface,
      onError: trColors.onError,
      outline: trColors.outline,
      outlineVariant: trColors.outlineVariant,
      scrim: trColors.scrim,
    );

    return _buildThemeData(
      scheme,
      trColors,
      trTypography,
      trSpacing,
      trRadii,
      trShadows,
    );
  }

  static ThemeData dark() {
    final trColors = TrColors.dark();
    final trTypography = TrTypography.regular();
    final trSpacing = TrSpacing.regular();
    final trRadii = TrBorderRadius.regular();
    final trShadows = TrShadows.regular();

    final scheme = ColorScheme.fromSeed(
      seedColor: trColors.primary,
      brightness: Brightness.dark,
      primary: trColors.primary,
      primaryContainer: trColors.primaryContainer,
      onPrimaryContainer: trColors.onPrimaryContainer,
      secondary: trColors.secondary,
      secondaryContainer: trColors.secondaryContainer,
      onSecondaryContainer: trColors.onSecondaryContainer,
      tertiary: trColors.tertiary,
      onTertiary: trColors.onTertiary,
      tertiaryContainer: trColors.tertiaryContainer,
      onTertiaryContainer: trColors.onTertiaryContainer,
      surface: trColors.surface,
      surfaceContainerHighest: trColors.surfaceContainerHighest,
      inverseSurface: trColors.inverseSurface,
      onInverseSurface: trColors.onInverseSurface,
      inversePrimary: trColors.inversePrimary,
      error: trColors.error,
      errorContainer: trColors.errorContainer,
      onErrorContainer: trColors.onErrorContainer,
      onPrimary: trColors.onPrimary,
      onSecondary: trColors.onSecondary,
      onSurface: trColors.onSurface,
      onError: trColors.onError,
      outline: trColors.outline,
      outlineVariant: trColors.outlineVariant,
      scrim: trColors.scrim,
    );

    return _buildThemeData(
      scheme,
      trColors,
      trTypography,
      trSpacing,
      trRadii,
      trShadows,
    );
  }

  static ThemeData _buildThemeData(
    ColorScheme scheme,
    TrColors trColors,
    TrTypography trTypography,
    TrSpacing trSpacing,
    TrBorderRadius trRadii,
    TrShadows trShadows,
  ) {
    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Outfit',
      brightness: scheme.brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: trColors.background,
      disabledColor: trColors.disabled,
      extensions: [
        TrTheme(
          colors: trColors,
          typography: trTypography,
          spacing: trSpacing,
          borderRadius: trRadii,
          shadows: trShadows,
        ),
      ],
      appBarTheme: AppBarTheme(
        elevation: 0,
        backgroundColor: trColors.surface,
        foregroundColor: trColors.onSurface,
        centerTitle: false,
        shape: Border(
          bottom: BorderSide(color: trColors.outlineVariant),
        ),
      ),
      textTheme:
          TextTheme(
            displayLarge: trTypography.displayLarge,
            displayMedium: trTypography.displayMedium,
            headlineLarge: trTypography.headlineLarge,
            headlineMedium: trTypography.headlineMedium,
            titleLarge: trTypography.titleLarge,
            titleMedium: trTypography.titleMedium,
            bodyLarge: trTypography.bodyLarge,
            bodyMedium: trTypography.bodyMedium,
            bodySmall: trTypography.bodySmall,
            labelLarge: trTypography.labelLarge,
            labelSmall: trTypography.labelSmall,
          ).apply(
            bodyColor: trColors.onSurface,
            displayColor: trColors.onSurface,
          ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: trColors.primary,
          foregroundColor: trColors.onPrimary,
          elevation: 0,
          padding: EdgeInsets.symmetric(
            horizontal: trSpacing.lg,
            vertical: trSpacing.md,
          ),
          shape: RoundedRectangleBorder(borderRadius: trRadii.full),
          textStyle: trTypography.labelLarge.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: trColors.surface,
        border: OutlineInputBorder(
          borderRadius: trRadii.md,
          borderSide: BorderSide(color: trColors.outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: trRadii.md,
          borderSide: BorderSide(color: trColors.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: trRadii.md,
          borderSide: BorderSide(color: trColors.primary, width: 2),
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: trSpacing.md,
          vertical: trSpacing.sm,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 1,
        color: trColors.surface,
        shape: RoundedRectangleBorder(borderRadius: trRadii.sm),
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
      ),
    );
  }
}
