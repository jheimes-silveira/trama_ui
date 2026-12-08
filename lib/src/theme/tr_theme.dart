import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';
import 'package:trama_ui/src/tokens/tr_border_radius.dart';
import 'package:trama_ui/src/tokens/tr_colors.dart';
import 'package:trama_ui/src/tokens/tr_shadows.dart';
import 'package:trama_ui/src/tokens/tr_spacing.dart';
import 'package:trama_ui/src/tokens/tr_typography.dart';

class TrTheme extends ThemeExtension<TrTheme> {
  const TrTheme({
    required this.colors,
    required this.typography,
    required this.spacing,
    required this.borderRadius,
    required this.shadows,
    this.borderWidth = 1.0,
  }) : assert(borderWidth >= 0.0, 'borderWidth must be non-negative');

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
  final double borderWidth;

  @override
  TrTheme copyWith({
    TrColors? colors,
    TrTypography? typography,
    TrSpacing? spacing,
    TrBorderRadius? borderRadius,
    TrShadows? shadows,
    double? borderWidth,
  }) {
    return TrTheme(
      colors: colors ?? this.colors,
      typography: typography ?? this.typography,
      spacing: spacing ?? this.spacing,
      borderRadius: borderRadius ?? this.borderRadius,
      shadows: shadows ?? this.shadows,
      borderWidth: borderWidth ?? this.borderWidth,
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
      borderWidth: (lerpDouble(borderWidth, other.borderWidth, t) ?? borderWidth)
          .clamp(0.0, double.infinity),
    );
  }

  static ThemeData light({
    TrColors? colors,
    TrTypography? typography,
    TrSpacing? spacing,
    TrBorderRadius? borderRadius,
    TrShadows? shadows,
    double borderWidth = 1.0,
    String? fontFamily,
    Iterable<ThemeExtension<dynamic>>? extensions,
  }) {
    assert(borderWidth >= 0.0, 'borderWidth must be non-negative');
    final trColors = colors ?? TrColors.light();
    final trTypography = typography ?? TrTypography.regular();
    final trSpacing = spacing ?? TrSpacing.regular();
    final trRadii = borderRadius ?? TrBorderRadius.regular();
    final trShadows = shadows ?? TrShadows.regular();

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
      borderWidth: borderWidth,
      fontFamily: fontFamily,
      extensions: extensions,
    );
  }

  static ThemeData dark({
    TrColors? colors,
    TrTypography? typography,
    TrSpacing? spacing,
    TrBorderRadius? borderRadius,
    TrShadows? shadows,
    double borderWidth = 1.0,
    String? fontFamily,
    Iterable<ThemeExtension<dynamic>>? extensions,
  }) {
    assert(borderWidth >= 0.0, 'borderWidth must be non-negative');
    final trColors = colors ?? TrColors.dark();
    final trTypography = typography ?? TrTypography.regular();
    final trSpacing = spacing ?? TrSpacing.regular();
    final trRadii = borderRadius ?? TrBorderRadius.regular();
    final trShadows = shadows ?? TrShadows.regular();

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
      borderWidth: borderWidth,
      fontFamily: fontFamily,
      extensions: extensions,
    );
  }

  static ThemeData _buildThemeData(
    ColorScheme scheme,
    TrColors trColors,
    TrTypography trTypography,
    TrSpacing trSpacing,
    TrBorderRadius trRadii,
    TrShadows trShadows, {
    required double borderWidth,
    String? fontFamily,
    Iterable<ThemeExtension<dynamic>>? extensions,
  }) {
    final resolvedFontFamily = fontFamily ?? 'Outfit';
    final focusedBorderWidth = borderWidth > 0 ? borderWidth * 2 : 2.0;
    final trThemeExtension = TrTheme(
      colors: trColors,
      typography: trTypography,
      spacing: trSpacing,
      borderRadius: trRadii,
      shadows: trShadows,
      borderWidth: borderWidth,
    );
    final List<ThemeExtension<dynamic>> resolvedExtensions = [
      if (extensions != null)
        for (final ext in extensions)
          if (ext is! TrTheme) ext,
      trThemeExtension,
    ];

    return ThemeData(
      useMaterial3: true,
      fontFamily: resolvedFontFamily,
      brightness: scheme.brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: trColors.background,
      disabledColor: trColors.disabled,
      extensions: resolvedExtensions,
      appBarTheme: AppBarTheme(
        elevation: 0,
        backgroundColor: trColors.surface,
        foregroundColor: trColors.onSurface,
        centerTitle: false,
        shape: Border(
          bottom: BorderSide(
            color: trColors.outlineVariant,
            width: borderWidth,
          ),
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
          borderSide: BorderSide(color: trColors.outline, width: borderWidth),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: trRadii.md,
          borderSide: BorderSide(
            color: trColors.outlineVariant,
            width: borderWidth,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: trRadii.md,
          borderSide: BorderSide(
            color: trColors.primary,
            width: focusedBorderWidth,
          ),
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
