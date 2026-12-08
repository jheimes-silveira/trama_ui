import 'dart:ui' show lerpDouble;

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Configuração visual para [TrPopover].
@immutable
final class TrPopoverStyle {
  /// Cria um [TrPopoverStyle].
  const TrPopoverStyle({
    required this.backgroundColor,
    required this.borderColor,
    required this.borderRadius,
    required this.padding,
    required this.shadows,
    this.borderWidth = 1.0,
    this.minWidth = 0.0,
    this.maxWidth = 320.0,
    this.offset = const Offset(0, 6),
  }) : assert(borderWidth >= 0.0, 'borderWidth must not be negative'),
       assert(minWidth >= 0.0, 'minWidth must not be negative'),
       assert(maxWidth >= minWidth, 'maxWidth must be >= minWidth');

  /// Deriva um [TrPopoverStyle] a partir de [theme].
  factory TrPopoverStyle.inherit(TrTheme theme) {
    final colors = theme.colors;
    return TrPopoverStyle(
      backgroundColor: colors.surface,
      borderColor: colors.outlineVariant,
      borderRadius: theme.borderRadius.md,
      padding: EdgeInsets.all(theme.spacing.md),
      shadows: <BoxShadow>[theme.shadows.md],
      borderWidth: theme.borderWidth,
      minWidth: 0.0,
      maxWidth: 320.0,
      offset: const Offset(0, 6),
    );
  }

  /// Cor de fundo da superfície do contêiner do popover.
  final Color backgroundColor;

  /// Cor da borda do contêiner do popover.
  final Color borderColor;

  /// Espessura do traço da borda.
  final double borderWidth;

  /// Raio de borda do contêiner do popover.
  final BorderRadiusGeometry borderRadius;

  /// Preenchimento interno ao redor do conteúdo do popover.
  final EdgeInsetsGeometry padding;

  /// Sombras de elevação aplicadas ao contêiner do popover.
  final List<BoxShadow> shadows;

  /// Largura mínima da superfície do popover.
  final double minWidth;

  /// Largura máxima da superfície do popover.
  final double maxWidth;

  /// Deslocamento padrão entre o alvo de ancoragem e a superfície do popover.
  final Offset offset;

  /// Retorna uma cópia deste estilo com os campos fornecidos substituídos.
  TrPopoverStyle copyWith({
    Color? backgroundColor,
    Color? borderColor,
    double? borderWidth,
    BorderRadiusGeometry? borderRadius,
    EdgeInsetsGeometry? padding,
    List<BoxShadow>? shadows,
    double? minWidth,
    double? maxWidth,
    Offset? offset,
  }) {
    return TrPopoverStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      borderColor: borderColor ?? this.borderColor,
      borderWidth: borderWidth ?? this.borderWidth,
      borderRadius: borderRadius ?? this.borderRadius,
      padding: padding ?? this.padding,
      shadows: shadows ?? this.shadows,
      minWidth: minWidth ?? this.minWidth,
      maxWidth: maxWidth ?? this.maxWidth,
      offset: offset ?? this.offset,
    );
  }

  /// Interpola linearmente entre duas instâncias de [TrPopoverStyle].
  static TrPopoverStyle lerp(TrPopoverStyle a, TrPopoverStyle b, double t) {
    return TrPopoverStyle(
      backgroundColor:
          Color.lerp(a.backgroundColor, b.backgroundColor, t) ??
          a.backgroundColor,
      borderColor: Color.lerp(a.borderColor, b.borderColor, t) ?? a.borderColor,
      borderWidth: lerpDouble(a.borderWidth, b.borderWidth, t) ?? a.borderWidth,
      borderRadius:
          BorderRadiusGeometry.lerp(a.borderRadius, b.borderRadius, t) ??
          a.borderRadius,
      padding: EdgeInsetsGeometry.lerp(a.padding, b.padding, t) ?? a.padding,
      shadows: BoxShadow.lerpList(a.shadows, b.shadows, t) ?? a.shadows,
      minWidth: lerpDouble(a.minWidth, b.minWidth, t) ?? a.minWidth,
      maxWidth: lerpDouble(a.maxWidth, b.maxWidth, t) ?? a.maxWidth,
      offset: Offset.lerp(a.offset, b.offset, t) ?? a.offset,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrPopoverStyle &&
            other.backgroundColor == backgroundColor &&
            other.borderColor == borderColor &&
            other.borderWidth == borderWidth &&
            other.borderRadius == borderRadius &&
            other.padding == padding &&
            listEquals(other.shadows, shadows) &&
            other.minWidth == minWidth &&
            other.maxWidth == maxWidth &&
            other.offset == offset);
  }

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    borderColor,
    borderWidth,
    borderRadius,
    padding,
    Object.hashAll(shadows),
    minWidth,
    maxWidth,
    offset,
  );
}
