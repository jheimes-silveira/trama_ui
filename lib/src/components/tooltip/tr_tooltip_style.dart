import 'dart:ui' show lerpDouble;

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Configuração visual para [TrTooltip].
@immutable
final class TrTooltipStyle {
  /// Cria um [TrTooltipStyle].
  const TrTooltipStyle({
    required this.backgroundColor,
    required this.foregroundColor,
    required this.textStyle,
    required this.borderRadius,
    required this.padding,
    required this.shadows,
    this.maxWidth = 240.0,
    this.offset = const Offset(0, -6),
  }) : assert(maxWidth > 0.0, 'maxWidth must be strictly positive');

  /// Deriva um [TrTooltipStyle] a partir de [theme].
  factory TrTooltipStyle.inherit(TrTheme theme) {
    final colors = theme.colors;
    return TrTooltipStyle(
      backgroundColor: colors.inverseSurface,
      foregroundColor: colors.onInverseSurface,
      textStyle: theme.typography.bodySmall.copyWith(
        color: colors.onInverseSurface,
      ),
      borderRadius: theme.borderRadius.sm,
      padding: EdgeInsets.symmetric(
        horizontal: theme.spacing.sm,
        vertical: theme.spacing.xs,
      ),
      shadows: <BoxShadow>[theme.shadows.sm],
      maxWidth: 240.0,
      offset: const Offset(0, -6),
    );
  }

  /// Cor de fundo do balão do tooltip.
  final Color backgroundColor;

  /// Cor de primeiro plano para texto e ícones do tooltip.
  final Color foregroundColor;

  /// Estilo de texto aplicado ao conteúdo do tooltip.
  final TextStyle textStyle;

  /// Raio dos cantos do balão do tooltip.
  final BorderRadiusGeometry borderRadius;

  /// Preenchimento interno ao redor do conteúdo do tooltip.
  final EdgeInsetsGeometry padding;

  /// Sombras de elevação aplicadas ao balão do tooltip.
  final List<BoxShadow> shadows;

  /// Largura máxima do balão do tooltip.
  final double maxWidth;

  /// Deslocamento padrão entre o alvo de ancoragem e o balão do tooltip.
  final Offset offset;

  /// Retorna uma cópia deste estilo com os campos fornecidos substituídos.
  TrTooltipStyle copyWith({
    Color? backgroundColor,
    Color? foregroundColor,
    TextStyle? textStyle,
    BorderRadiusGeometry? borderRadius,
    EdgeInsetsGeometry? padding,
    List<BoxShadow>? shadows,
    double? maxWidth,
    Offset? offset,
  }) {
    return TrTooltipStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      foregroundColor: foregroundColor ?? this.foregroundColor,
      textStyle: textStyle ?? this.textStyle,
      borderRadius: borderRadius ?? this.borderRadius,
      padding: padding ?? this.padding,
      shadows: shadows ?? this.shadows,
      maxWidth: maxWidth ?? this.maxWidth,
      offset: offset ?? this.offset,
    );
  }

  /// Interpola linearmente entre duas instâncias de [TrTooltipStyle].
  static TrTooltipStyle lerp(TrTooltipStyle a, TrTooltipStyle b, double t) {
    return TrTooltipStyle(
      backgroundColor:
          Color.lerp(a.backgroundColor, b.backgroundColor, t) ??
          a.backgroundColor,
      foregroundColor:
          Color.lerp(a.foregroundColor, b.foregroundColor, t) ??
          a.foregroundColor,
      textStyle: TextStyle.lerp(a.textStyle, b.textStyle, t) ?? a.textStyle,
      borderRadius:
          BorderRadiusGeometry.lerp(a.borderRadius, b.borderRadius, t) ??
          a.borderRadius,
      padding: EdgeInsetsGeometry.lerp(a.padding, b.padding, t) ?? a.padding,
      shadows: BoxShadow.lerpList(a.shadows, b.shadows, t) ?? a.shadows,
      maxWidth: lerpDouble(a.maxWidth, b.maxWidth, t) ?? a.maxWidth,
      offset: Offset.lerp(a.offset, b.offset, t) ?? a.offset,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrTooltipStyle &&
            other.backgroundColor == backgroundColor &&
            other.foregroundColor == foregroundColor &&
            other.textStyle == textStyle &&
            other.borderRadius == borderRadius &&
            other.padding == padding &&
            listEquals(other.shadows, shadows) &&
            other.maxWidth == maxWidth &&
            other.offset == offset);
  }

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    foregroundColor,
    textStyle,
    borderRadius,
    padding,
    Object.hashAll(shadows),
    maxWidth,
    offset,
  );
}
