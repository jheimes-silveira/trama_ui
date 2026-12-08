import 'dart:ui' show lerpDouble;

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Variantes visuais semânticas suportadas por [TrBadge].
enum TrBadgeVariant {
  /// Pílula primária de alta ênfase usando `TrColors.primary` / `onPrimary`.
  primary,

  /// Pílula secundária de baixa ênfase usando `TrColors.secondaryContainer` / `onSecondaryContainer`.
  secondary,

  /// Pílula de alerta/destrutiva usando `TrColors.errorContainer` / `onErrorContainer` e borda `error`.
  destructive,

  /// Pílula discreta com contorno usando `TrColors.surface` / `onSurface` e borda `outline`.
  outline,
}

/// Configuração visual para [TrBadge].
@immutable
final class TrBadgeStyle {
  /// Cria um [TrBadgeStyle].
  const TrBadgeStyle({
    required this.backgroundColor,
    required this.foregroundColor,
    required this.borderColor,
    required this.borderRadius,
    required this.padding,
    required this.textStyle,
    this.borderWidth = 0.0,
    this.spacing = 4.0,
    this.iconSize = 12.0,
  }) : assert(borderWidth >= 0.0, 'borderWidth must not be negative'),
       assert(spacing >= 0.0, 'spacing must not be negative'),
       assert(iconSize >= 0.0, 'iconSize must not be negative');

  /// Deriva um [TrBadgeStyle] a partir de [theme] para a [variant] informada.
  factory TrBadgeStyle.inherit(
    TrTheme theme, {
    TrBadgeVariant variant = TrBadgeVariant.primary,
  }) {
    final colors = theme.colors;
    final (
      Color backgroundColor,
      Color foregroundColor,
      Color borderColor,
      double borderWidth,
    ) = switch (variant) {
      TrBadgeVariant.primary => (
        colors.primary,
        colors.onPrimary,
        colors.primary,
        0.0,
      ),
      TrBadgeVariant.secondary => (
        colors.secondaryContainer,
        colors.onSecondaryContainer,
        colors.secondaryContainer,
        0.0,
      ),
      TrBadgeVariant.destructive => (
        colors.errorContainer,
        colors.onErrorContainer,
        colors.error,
        theme.borderWidth,
      ),
      TrBadgeVariant.outline => (
        colors.surface,
        colors.onSurface,
        colors.outline,
        theme.borderWidth,
      ),
    };

    return TrBadgeStyle(
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      borderColor: borderColor,
      borderWidth: borderWidth,
      borderRadius: theme.borderRadius.full,
      padding: EdgeInsets.symmetric(
        horizontal: theme.spacing.sm,
        vertical: theme.spacing.xxs,
      ),
      textStyle: theme.typography.labelSmall.copyWith(
        color: foregroundColor,
        fontWeight: FontWeight.w600,
      ),
      spacing: theme.spacing.xxs,
    );
  }

  /// Cor de preenchimento do contêiner.
  final Color backgroundColor;

  /// Cor de primeiro plano aplicada ao texto e aos ícones dentro do badge.
  final Color foregroundColor;

  /// Cor do traço da borda quando [borderWidth] > 0.
  final Color borderColor;

  /// Espessura do traço da borda em pixels lógicos.
  final double borderWidth;

  /// Raio de borda externo em formato de pílula.
  final BorderRadiusGeometry borderRadius;

  /// Preenchimento interno ao redor do conteúdo do badge.
  final EdgeInsetsGeometry padding;

  /// Estilo de texto aplicado ao texto filho do badge.
  final TextStyle textStyle;

  /// Espaçamento horizontal entre [TrBadge.leading], [TrBadge.child] e [TrBadge.trailing].
  final double spacing;

  /// Tamanho aplicado aos ícones iniciais/finais dentro do badge.
  final double iconSize;

  /// Retorna uma cópia deste estilo com os campos informados substituídos.
  TrBadgeStyle copyWith({
    Color? backgroundColor,
    Color? foregroundColor,
    Color? borderColor,
    double? borderWidth,
    BorderRadiusGeometry? borderRadius,
    EdgeInsetsGeometry? padding,
    TextStyle? textStyle,
    double? spacing,
    double? iconSize,
  }) {
    return TrBadgeStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      foregroundColor: foregroundColor ?? this.foregroundColor,
      borderColor: borderColor ?? this.borderColor,
      borderWidth: borderWidth ?? this.borderWidth,
      borderRadius: borderRadius ?? this.borderRadius,
      padding: padding ?? this.padding,
      textStyle: textStyle ?? this.textStyle,
      spacing: spacing ?? this.spacing,
      iconSize: iconSize ?? this.iconSize,
    );
  }

  /// Interpola linearmente entre duas instâncias de [TrBadgeStyle].
  static TrBadgeStyle lerp(TrBadgeStyle a, TrBadgeStyle b, double t) {
    return TrBadgeStyle(
      backgroundColor:
          Color.lerp(a.backgroundColor, b.backgroundColor, t) ??
          a.backgroundColor,
      foregroundColor:
          Color.lerp(a.foregroundColor, b.foregroundColor, t) ??
          a.foregroundColor,
      borderColor:
          Color.lerp(a.borderColor, b.borderColor, t) ?? a.borderColor,
      borderWidth: lerpDouble(a.borderWidth, b.borderWidth, t) ?? a.borderWidth,
      borderRadius:
          BorderRadiusGeometry.lerp(a.borderRadius, b.borderRadius, t) ??
          a.borderRadius,
      padding: EdgeInsetsGeometry.lerp(a.padding, b.padding, t) ?? a.padding,
      textStyle: TextStyle.lerp(a.textStyle, b.textStyle, t) ?? a.textStyle,
      spacing: lerpDouble(a.spacing, b.spacing, t) ?? a.spacing,
      iconSize: lerpDouble(a.iconSize, b.iconSize, t) ?? a.iconSize,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrBadgeStyle &&
            other.backgroundColor == backgroundColor &&
            other.foregroundColor == foregroundColor &&
            other.borderColor == borderColor &&
            other.borderWidth == borderWidth &&
            other.borderRadius == borderRadius &&
            other.padding == padding &&
            other.textStyle == textStyle &&
            other.spacing == spacing &&
            other.iconSize == iconSize);
  }

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    foregroundColor,
    borderColor,
    borderWidth,
    borderRadius,
    padding,
    textStyle,
    spacing,
    iconSize,
  );
}
