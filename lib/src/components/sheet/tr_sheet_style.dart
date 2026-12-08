import 'dart:ui' show lerpDouble;

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Configuração visual, de dimensionamento e de gestos para [TrSheet] e [showTrSheet].
@immutable
final class TrSheetStyle {
  /// Cria um [TrSheetStyle].
  const TrSheetStyle({
    required this.backgroundColor,
    required this.barrierColor,
    required this.borderColor,
    required this.dragHandleColor,
    required this.borderRadius,
    required this.shadows,
    required this.padding,
    this.borderWidth = 1.0,
    this.dragHandleSize = const Size(36.0, 4.0),
    this.dragHandleGap = 12.0,
    this.maxHorizontalExtent = 380.0,
    this.maxVerticalRatio = 0.85,
    this.transitionDuration = const Duration(milliseconds: 250),
    this.transitionCurve = Curves.easeOutCubic,
    this.dismissDragThreshold = 0.35,
    this.dismissVelocityThreshold = 500.0,
  }) : assert(borderWidth >= 0.0, 'borderWidth must not be negative'),
       assert(dragHandleGap >= 0.0, 'dragHandleGap must not be negative'),
       assert(
         maxHorizontalExtent > 0.0,
         'maxHorizontalExtent must be positive',
       ),
       assert(
         maxVerticalRatio > 0.0 && maxVerticalRatio <= 1.0,
         'maxVerticalRatio must be in (0.0, 1.0]',
       ),
       assert(
         dismissDragThreshold > 0.0 && dismissDragThreshold <= 1.0,
         'dismissDragThreshold must be in (0.0, 1.0]',
       ),
       assert(
         dismissVelocityThreshold > 0.0,
         'dismissVelocityThreshold must be positive',
       );

  /// Deriva um [TrSheetStyle] a partir de [theme].
  factory TrSheetStyle.inherit(TrTheme theme) {
    final colors = theme.colors;
    return TrSheetStyle(
      backgroundColor: colors.surface,
      barrierColor: colors.scrim.withValues(alpha: 0.55),
      borderColor: colors.outlineVariant,
      borderWidth: theme.borderWidth,
      dragHandleColor: colors.outline,
      borderRadius: theme.borderRadius.md,
      shadows: <BoxShadow>[theme.shadows.lg],
      padding: EdgeInsets.all(theme.spacing.lg),
      dragHandleGap: theme.spacing.sm,
    );
  }

  /// Cor de fundo da superfície do contêiner do sheet.
  final Color backgroundColor;

  /// Cor do scrim desenhado atrás do sheet modal.
  final Color barrierColor;

  /// Cor do traço da borda ao longo da aresta interna do sheet.
  final Color borderColor;

  /// Espessura do traço da borda em pixels lógicos.
  final double borderWidth;

  /// Cor da pílula opcional da alça de arraste.
  final Color dragHandleColor;

  /// Dimensões da pílula da alça de arraste quando renderizada horizontalmente.
  final Size dragHandleSize;

  /// Espaçamento entre a pílula da alça de arraste e o conteúdo do sheet.
  final double dragHandleGap;

  /// Raio dos cantos aplicado aos cantos internos voltados para a viewport do sheet.
  final BorderRadiusGeometry borderRadius;

  /// Sombras de elevação aplicadas à superfície do sheet.
  final List<BoxShadow> shadows;

  /// Preenchimento interno ao redor do conteúdo do sheet.
  final EdgeInsetsGeometry padding;

  /// Largura máxima de sheets laterais (esquerda/direita) em pixels lógicos.
  final double maxHorizontalExtent;

  /// Fração máxima da altura da viewport ocupada por sheets superior/inferior.
  final double maxVerticalRatio;

  /// Duração da transição de entrada e saída para [showTrSheet].
  final Duration transitionDuration;

  /// Curva da transição de entrada e saída para [showTrSheet].
  final Curve transitionCurve;

  /// Fração da extensão do sheet necessária para acionar o fechamento por arraste.
  final double dismissDragThreshold;

  /// Velocidade mínima de arremesso (px/s) na direção de dispensa para fechar.
  final double dismissVelocityThreshold;

  /// Retorna uma cópia deste estilo com os campos fornecidos substituídos.
  TrSheetStyle copyWith({
    Color? backgroundColor,
    Color? barrierColor,
    Color? borderColor,
    double? borderWidth,
    Color? dragHandleColor,
    Size? dragHandleSize,
    double? dragHandleGap,
    BorderRadiusGeometry? borderRadius,
    List<BoxShadow>? shadows,
    EdgeInsetsGeometry? padding,
    double? maxHorizontalExtent,
    double? maxVerticalRatio,
    Duration? transitionDuration,
    Curve? transitionCurve,
    double? dismissDragThreshold,
    double? dismissVelocityThreshold,
  }) {
    return TrSheetStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      barrierColor: barrierColor ?? this.barrierColor,
      borderColor: borderColor ?? this.borderColor,
      borderWidth: borderWidth ?? this.borderWidth,
      dragHandleColor: dragHandleColor ?? this.dragHandleColor,
      dragHandleSize: dragHandleSize ?? this.dragHandleSize,
      dragHandleGap: dragHandleGap ?? this.dragHandleGap,
      borderRadius: borderRadius ?? this.borderRadius,
      shadows: shadows ?? this.shadows,
      padding: padding ?? this.padding,
      maxHorizontalExtent: maxHorizontalExtent ?? this.maxHorizontalExtent,
      maxVerticalRatio: maxVerticalRatio ?? this.maxVerticalRatio,
      transitionDuration: transitionDuration ?? this.transitionDuration,
      transitionCurve: transitionCurve ?? this.transitionCurve,
      dismissDragThreshold: dismissDragThreshold ?? this.dismissDragThreshold,
      dismissVelocityThreshold:
          dismissVelocityThreshold ?? this.dismissVelocityThreshold,
    );
  }

  /// Interpola linearmente entre duas instâncias de [TrSheetStyle].
  static TrSheetStyle lerp(TrSheetStyle a, TrSheetStyle b, double t) {
    return TrSheetStyle(
      backgroundColor:
          Color.lerp(a.backgroundColor, b.backgroundColor, t) ??
          a.backgroundColor,
      barrierColor:
          Color.lerp(a.barrierColor, b.barrierColor, t) ?? a.barrierColor,
      borderColor:
          Color.lerp(a.borderColor, b.borderColor, t) ?? a.borderColor,
      borderWidth:
          lerpDouble(a.borderWidth, b.borderWidth, t) ?? a.borderWidth,
      dragHandleColor:
          Color.lerp(a.dragHandleColor, b.dragHandleColor, t) ??
          a.dragHandleColor,
      dragHandleSize:
          Size.lerp(a.dragHandleSize, b.dragHandleSize, t) ?? a.dragHandleSize,
      dragHandleGap:
          lerpDouble(a.dragHandleGap, b.dragHandleGap, t) ?? a.dragHandleGap,
      borderRadius:
          BorderRadiusGeometry.lerp(a.borderRadius, b.borderRadius, t) ??
          a.borderRadius,
      shadows: BoxShadow.lerpList(a.shadows, b.shadows, t) ?? a.shadows,
      padding: EdgeInsetsGeometry.lerp(a.padding, b.padding, t) ?? a.padding,
      maxHorizontalExtent:
          lerpDouble(a.maxHorizontalExtent, b.maxHorizontalExtent, t) ??
          a.maxHorizontalExtent,
      maxVerticalRatio:
          lerpDouble(a.maxVerticalRatio, b.maxVerticalRatio, t) ??
          a.maxVerticalRatio,
      transitionDuration: t < 0.5
          ? a.transitionDuration
          : b.transitionDuration,
      transitionCurve: t < 0.5 ? a.transitionCurve : b.transitionCurve,
      dismissDragThreshold:
          lerpDouble(a.dismissDragThreshold, b.dismissDragThreshold, t) ??
          a.dismissDragThreshold,
      dismissVelocityThreshold:
          lerpDouble(
            a.dismissVelocityThreshold,
            b.dismissVelocityThreshold,
            t,
          ) ??
          a.dismissVelocityThreshold,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrSheetStyle &&
            other.backgroundColor == backgroundColor &&
            other.barrierColor == barrierColor &&
            other.borderColor == borderColor &&
            other.borderWidth == borderWidth &&
            other.dragHandleColor == dragHandleColor &&
            other.dragHandleSize == dragHandleSize &&
            other.dragHandleGap == dragHandleGap &&
            other.borderRadius == borderRadius &&
            listEquals(other.shadows, shadows) &&
            other.padding == padding &&
            other.maxHorizontalExtent == maxHorizontalExtent &&
            other.maxVerticalRatio == maxVerticalRatio &&
            other.transitionDuration == transitionDuration &&
            other.transitionCurve == transitionCurve &&
            other.dismissDragThreshold == dismissDragThreshold &&
            other.dismissVelocityThreshold == dismissVelocityThreshold);
  }

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    barrierColor,
    borderColor,
    borderWidth,
    dragHandleColor,
    dragHandleSize,
    dragHandleGap,
    borderRadius,
    Object.hashAll(shadows),
    padding,
    maxHorizontalExtent,
    maxVerticalRatio,
    transitionDuration,
    transitionCurve,
    dismissDragThreshold,
    dismissVelocityThreshold,
  );
}
