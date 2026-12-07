import 'dart:ui' show lerpDouble;

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Configuração visual para [TrDivider].
@immutable
final class TrDividerStyle {
  /// Cria um [TrDividerStyle].
  const TrDividerStyle({
    required this.color,
    required this.padding,
    this.width = 1.0,
  }) : assert(width >= 0.0, 'width must not be negative');

  /// Deriva um [TrDividerStyle] a partir de [theme] para o [axis] informado.
  factory TrDividerStyle.inherit(
    TrTheme theme, {
    Axis axis = Axis.horizontal,
  }) {
    return TrDividerStyle(
      color: theme.colors.outlineVariant,
      padding: axis == Axis.horizontal
          ? EdgeInsets.symmetric(vertical: theme.spacing.xxs)
          : EdgeInsets.symmetric(horizontal: theme.spacing.xxs),
    );
  }

  /// Cor do traço da linha divisória.
  final Color color;

  /// Espaçamento externo ao redor da linha divisória.
  final EdgeInsetsGeometry padding;

  /// Espessura do traço da linha divisória em pixels lógicos.
  final double width;

  /// Retorna uma cópia deste estilo com os campos informados substituídos.
  TrDividerStyle copyWith({
    Color? color,
    EdgeInsetsGeometry? padding,
    double? width,
  }) {
    return TrDividerStyle(
      color: color ?? this.color,
      padding: padding ?? this.padding,
      width: width ?? this.width,
    );
  }

  /// Interpola linearmente entre duas instâncias de [TrDividerStyle].
  static TrDividerStyle lerp(
    TrDividerStyle a,
    TrDividerStyle b,
    double t,
  ) {
    return TrDividerStyle(
      color: Color.lerp(a.color, b.color, t) ?? a.color,
      padding: EdgeInsetsGeometry.lerp(a.padding, b.padding, t) ?? a.padding,
      width: lerpDouble(a.width, b.width, t) ?? a.width,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrDividerStyle &&
            other.color == color &&
            other.padding == padding &&
            other.width == width);
  }

  @override
  int get hashCode => Object.hash(color, padding, width);
}
