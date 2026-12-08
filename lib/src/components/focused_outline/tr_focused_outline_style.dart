import 'dart:ui' show lerpDouble;

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Estilização visual para [TrFocusedOutline].
@immutable
final class TrFocusedOutlineStyle {
  /// Cria um [TrFocusedOutlineStyle].
  const TrFocusedOutlineStyle({
    required this.color,
    required this.borderRadius,
    this.width = 2.0,
    this.spacing = 2.0,
  }) : assert(width >= 0.0, 'width must not be negative'),
       assert(spacing >= 0.0, 'spacing must not be negative');

  /// Deriva um [TrFocusedOutlineStyle] a partir de [theme].
  factory TrFocusedOutlineStyle.inherit(TrTheme theme) {
    return TrFocusedOutlineStyle(
      color: theme.colors.primary,
      borderRadius: theme.borderRadius.sm,
      width: theme.borderWidth > 0 ? theme.borderWidth * 2 : 2.0,
    );
  }

  /// Cor do traço do anel de foco.
  final Color color;

  /// Raio de borda do controle envolvido; expandido concentricamente por [spacing].
  final BorderRadiusGeometry borderRadius;

  /// Espessura do traço do anel de foco.
  final double width;

  /// Espaçamento externo entre o controle envolvido e o anel de foco.
  final double spacing;

  /// Retorna uma cópia deste estilo com os campos informados substituídos.
  TrFocusedOutlineStyle copyWith({
    Color? color,
    BorderRadiusGeometry? borderRadius,
    double? width,
    double? spacing,
  }) {
    return TrFocusedOutlineStyle(
      color: color ?? this.color,
      borderRadius: borderRadius ?? this.borderRadius,
      width: width ?? this.width,
      spacing: spacing ?? this.spacing,
    );
  }

  /// Interpola linearmente entre duas instâncias de [TrFocusedOutlineStyle].
  static TrFocusedOutlineStyle lerp(
    TrFocusedOutlineStyle a,
    TrFocusedOutlineStyle b,
    double t,
  ) {
    return TrFocusedOutlineStyle(
      color: Color.lerp(a.color, b.color, t) ?? a.color,
      borderRadius:
          BorderRadiusGeometry.lerp(a.borderRadius, b.borderRadius, t) ??
          a.borderRadius,
      width: lerpDouble(a.width, b.width, t) ?? a.width,
      spacing: lerpDouble(a.spacing, b.spacing, t) ?? a.spacing,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrFocusedOutlineStyle &&
            other.color == color &&
            other.borderRadius == borderRadius &&
            other.width == width &&
            other.spacing == spacing);
  }

  @override
  int get hashCode => Object.hash(color, borderRadius, width, spacing);
}
