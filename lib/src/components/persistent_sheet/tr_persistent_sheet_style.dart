import 'dart:ui' show lerpDouble;

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Configuração visual e de animação para [TrPersistentSheet].
@immutable
final class TrPersistentSheetStyle {
  /// Cria um [TrPersistentSheetStyle].
  const TrPersistentSheetStyle({
    required this.backgroundColor,
    required this.borderColor,
    required this.dragHandleColor,
    required this.borderRadius,
    required this.shadows,
    required this.padding,
    this.borderWidth = 1.0,
    this.dragHandleSize = const Size(36.0, 4.0),
    this.dragHandleGap = 12.0,
    this.maxHorizontalExtent = 360.0,
    this.maxVerticalRatio = 0.6,
    this.transitionDuration = const Duration(milliseconds: 220),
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

  /// Deriva um [TrPersistentSheetStyle] a partir de [theme].
  factory TrPersistentSheetStyle.inherit(TrTheme theme) {
    final colors = theme.colors;
    return TrPersistentSheetStyle(
      backgroundColor: colors.surface,
      borderColor: colors.outlineVariant,
      borderWidth: theme.borderWidth,
      dragHandleColor: colors.outline,
      borderRadius: theme.borderRadius.md,
      shadows: <BoxShadow>[theme.shadows.md],
      padding: EdgeInsets.all(theme.spacing.md),
      dragHandleGap: theme.spacing.sm,
    );
  }

  /// Cor de fundo da superfície da folha persistente.
  final Color backgroundColor;

  /// Cor do traço da borda ao longo da margem interna da folha persistente.
  final Color borderColor;

  /// Espessura do traço da borda em pixels lógicos.
  final double borderWidth;

  /// Cor da alça de arrasto opcional.
  final Color dragHandleColor;

  /// Dimensões da alça de arrasto horizontal.
  final Size dragHandleSize;

  /// Espaçamento entre a alça de arrasto e o conteúdo da folha.
  final double dragHandleGap;

  /// Raio de borda aplicado aos cantos internos voltados para a viewport.
  final BorderRadiusGeometry borderRadius;

  /// Sombras de elevação aplicadas à superfície da folha persistente.
  final List<BoxShadow> shadows;

  /// Preenchimento interno ao redor do conteúdo da folha persistente.
  final EdgeInsetsGeometry padding;

  /// Largura máxima quando ancorada em `left` ou `right`.
  final double maxHorizontalExtent;

  /// Fração máxima da altura disponível quando ancorada em `top` ou `bottom`.
  final double maxVerticalRatio;

  /// Duração da animação de abertura e fechamento.
  final Duration transitionDuration;

  /// Curva da animação de abertura e fechamento.
  final Curve transitionCurve;

  /// Fração da extensão arrastada necessária para dispensar a folha persistente.
  final double dismissDragThreshold;

  /// Velocidade mínima de lançamento (px/s) necessária para dispensar a folha persistente.
  final double dismissVelocityThreshold;

  /// Retorna uma cópia deste estilo com os campos fornecidos substituídos.
  TrPersistentSheetStyle copyWith({
    Color? backgroundColor,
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
    return TrPersistentSheetStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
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

  /// Interpola linearmente entre duas instâncias de [TrPersistentSheetStyle].
  static TrPersistentSheetStyle lerp(
    TrPersistentSheetStyle a,
    TrPersistentSheetStyle b,
    double t,
  ) {
    return TrPersistentSheetStyle(
      backgroundColor:
          Color.lerp(a.backgroundColor, b.backgroundColor, t) ??
          a.backgroundColor,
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
        (other is TrPersistentSheetStyle &&
            other.backgroundColor == backgroundColor &&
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
