import 'dart:ui' show lerpDouble;

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Variantes semânticas suportadas por [TrAlert].
enum TrAlertVariant {
  /// Alerta informativo neutro mapeado para `TrColors.surface` / `outline`.
  default_,

  /// Alerta crítico/de erro mapeado para `TrColors.errorContainer` / `error`.
  destructive,

  /// Alerta de cautela/aviso mapeado para `TrColors.warningContainer` / `warning`.
  warning,

  /// Alerta positivo/de confirmação mapeado para `TrColors.successContainer` / `success`.
  success,
}

/// Configuração visual para [TrAlert].
@immutable
final class TrAlertStyle {
  /// Cria um [TrAlertStyle].
  const TrAlertStyle({
    required this.backgroundColor,
    required this.borderColor,
    required this.borderRadius,
    required this.padding,
    required this.iconColor,
    required this.spacing,
    required this.titleSpacing,
    required this.titleTextStyle,
    required this.subtitleTextStyle,
    this.borderWidth = 1.0,
    this.iconSize = 20.0,
  }) : assert(borderWidth >= 0.0, 'borderWidth must not be negative'),
       assert(iconSize >= 0.0, 'iconSize must not be negative'),
       assert(spacing >= 0.0, 'spacing must not be negative'),
       assert(titleSpacing >= 0.0, 'titleSpacing must not be negative');

  /// Deriva um [TrAlertStyle] a partir de [theme] para a [variant] informada.
  factory TrAlertStyle.inherit(
    TrTheme theme, {
    TrAlertVariant variant = TrAlertVariant.default_,
  }) {
    final colors = theme.colors;
    final (
      Color backgroundColor,
      Color borderColor,
      Color iconColor,
      Color titleColor,
      Color subtitleColor,
    ) = switch (variant) {
      TrAlertVariant.default_ => (
        colors.surface,
        colors.outline,
        colors.primary,
        colors.onSurface,
        colors.onSurfaceVariant,
      ),
      TrAlertVariant.destructive => (
        colors.errorContainer,
        colors.error,
        colors.onErrorContainer,
        colors.onErrorContainer,
        colors.onErrorContainer,
      ),
      TrAlertVariant.warning => (
        colors.warningContainer,
        colors.warning,
        colors.onWarningContainer,
        colors.onWarningContainer,
        colors.onWarningContainer,
      ),
      TrAlertVariant.success => (
        colors.successContainer,
        colors.success,
        colors.onSuccessContainer,
        colors.onSuccessContainer,
        colors.onSuccessContainer,
      ),
    };

    return TrAlertStyle(
      backgroundColor: backgroundColor,
      borderColor: borderColor,
      borderWidth: theme.borderWidth,
      borderRadius: theme.borderRadius.md,
      padding: EdgeInsets.all(theme.spacing.md),
      iconColor: iconColor,
      spacing: theme.spacing.sm,
      titleSpacing: theme.spacing.xxs,
      titleTextStyle: theme.typography.titleSmall.copyWith(color: titleColor),
      subtitleTextStyle: theme.typography.bodyMedium.copyWith(
        color: subtitleColor,
      ),
    );
  }

  /// Cor de preenchimento do contêiner.
  final Color backgroundColor;

  /// Cor do traço da borda.
  final Color borderColor;

  /// Espessura do traço da borda em pixels lógicos.
  final double borderWidth;

  /// Raio de borda externo do contêiner do alerta.
  final BorderRadiusGeometry borderRadius;

  /// Preenchimento interno ao redor do ícone e do conteúdo de texto.
  final EdgeInsetsGeometry padding;

  /// Cor de primeiro plano aplicada ao ícone inicial.
  final Color iconColor;

  /// Tamanho aplicado ao ícone inicial.
  final double iconSize;

  /// Espaçamento horizontal entre o ícone inicial e a coluna de texto.
  final double spacing;

  /// Espaçamento vertical entre [TrAlert.title] e [TrAlert.subtitle].
  final double titleSpacing;

  /// Estilo de texto aplicado a [TrAlert.title].
  final TextStyle titleTextStyle;

  /// Estilo de texto aplicado a [TrAlert.subtitle].
  final TextStyle subtitleTextStyle;

  /// Retorna uma cópia deste estilo com os campos informados substituídos.
  TrAlertStyle copyWith({
    Color? backgroundColor,
    Color? borderColor,
    double? borderWidth,
    BorderRadiusGeometry? borderRadius,
    EdgeInsetsGeometry? padding,
    Color? iconColor,
    double? iconSize,
    double? spacing,
    double? titleSpacing,
    TextStyle? titleTextStyle,
    TextStyle? subtitleTextStyle,
  }) {
    return TrAlertStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      borderColor: borderColor ?? this.borderColor,
      borderWidth: borderWidth ?? this.borderWidth,
      borderRadius: borderRadius ?? this.borderRadius,
      padding: padding ?? this.padding,
      iconColor: iconColor ?? this.iconColor,
      iconSize: iconSize ?? this.iconSize,
      spacing: spacing ?? this.spacing,
      titleSpacing: titleSpacing ?? this.titleSpacing,
      titleTextStyle: titleTextStyle ?? this.titleTextStyle,
      subtitleTextStyle: subtitleTextStyle ?? this.subtitleTextStyle,
    );
  }

  /// Interpola linearmente entre duas instâncias de [TrAlertStyle].
  static TrAlertStyle lerp(TrAlertStyle a, TrAlertStyle b, double t) {
    return TrAlertStyle(
      backgroundColor:
          Color.lerp(a.backgroundColor, b.backgroundColor, t) ??
          a.backgroundColor,
      borderColor:
          Color.lerp(a.borderColor, b.borderColor, t) ?? a.borderColor,
      borderWidth:
          lerpDouble(a.borderWidth, b.borderWidth, t) ?? a.borderWidth,
      borderRadius:
          BorderRadiusGeometry.lerp(a.borderRadius, b.borderRadius, t) ??
          a.borderRadius,
      padding: EdgeInsetsGeometry.lerp(a.padding, b.padding, t) ?? a.padding,
      iconColor: Color.lerp(a.iconColor, b.iconColor, t) ?? a.iconColor,
      iconSize: lerpDouble(a.iconSize, b.iconSize, t) ?? a.iconSize,
      spacing: lerpDouble(a.spacing, b.spacing, t) ?? a.spacing,
      titleSpacing:
          lerpDouble(a.titleSpacing, b.titleSpacing, t) ?? a.titleSpacing,
      titleTextStyle:
          TextStyle.lerp(a.titleTextStyle, b.titleTextStyle, t) ??
          a.titleTextStyle,
      subtitleTextStyle:
          TextStyle.lerp(a.subtitleTextStyle, b.subtitleTextStyle, t) ??
          a.subtitleTextStyle,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrAlertStyle &&
            other.backgroundColor == backgroundColor &&
            other.borderColor == borderColor &&
            other.borderWidth == borderWidth &&
            other.borderRadius == borderRadius &&
            other.padding == padding &&
            other.iconColor == iconColor &&
            other.iconSize == iconSize &&
            other.spacing == spacing &&
            other.titleSpacing == titleSpacing &&
            other.titleTextStyle == titleTextStyle &&
            other.subtitleTextStyle == subtitleTextStyle);
  }

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    borderColor,
    borderWidth,
    borderRadius,
    padding,
    iconColor,
    iconSize,
    spacing,
    titleSpacing,
    titleTextStyle,
    subtitleTextStyle,
  );
}
