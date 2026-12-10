import 'dart:ui' show lerpDouble;

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/focused_outline/focused_outline.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Configuração visual e de interação para [TrResizable].
@immutable
final class TrResizableStyle {
  /// Cria um [TrResizableStyle].
  const TrResizableStyle({
    required this.dividerColor,
    required this.activeDividerColor,
    required this.handleColor,
    required this.handleBackgroundColor,
    required this.borderRadius,
    required this.focusedOutlineStyle,
    this.dividerThickness = 2.0,
    this.handleWidth = 4.0,
    this.handleLength = 32.0,
    this.handleHitExtent = 24.0,
    this.keyboardStep = 16.0,
  }) : assert(dividerThickness >= 0.0, 'dividerThickness must not be negative'),
       assert(handleWidth >= 0.0, 'handleWidth must not be negative'),
       assert(handleLength >= 0.0, 'handleLength must not be negative'),
       assert(handleHitExtent > 0.0, 'handleHitExtent must be positive'),
       assert(keyboardStep > 0.0, 'keyboardStep must be positive');

  /// Deriva um [TrResizableStyle] a partir de [theme].
  factory TrResizableStyle.inherit(TrTheme theme) {
    return TrResizableStyle(
      dividerColor: theme.colors.outlineVariant,
      activeDividerColor: theme.colors.primary,
      handleColor: theme.colors.onSurfaceVariant,
      handleBackgroundColor: theme.colors.surfaceContainerHighest,
      borderRadius: theme.borderRadius.full,
      focusedOutlineStyle: TrFocusedOutlineStyle.inherit(theme),
    );
  }

  /// Cor em repouso da linha divisória que separa os painéis.
  final Color dividerColor;

  /// Cor de destaque da linha divisória quando sob hover, foco ou arraste.
  final Color activeDividerColor;

  /// Cor da pílula central da alça de arraste.
  final Color handleColor;

  /// Cor de fundo atrás da pílula da alça de arraste.
  final Color handleBackgroundColor;

  /// Raio dos cantos da pílula da alça de arraste.
  final BorderRadiusGeometry borderRadius;

  /// Configuração do contorno de foco aplicada quando uma alça recebe foco por teclado.
  final TrFocusedOutlineStyle focusedOutlineStyle;

  /// Espessura visual do traço da linha divisória.
  final double dividerThickness;

  /// Espessura da pílula central da alça ao longo do eixo de divisão.
  final double handleWidth;

  /// Comprimento da pílula central da alça ao longo do eixo transversal.
  final double handleLength;

  /// Extensão interativa de hit-test da alça de arraste ao longo do eixo de divisão.
  final double handleHitExtent;

  /// Passo de redimensionamento em pixels lógicos aplicado a cada tecla de seta pressionada.
  final double keyboardStep;

  /// Retorna uma cópia deste estilo com os campos fornecidos substituídos.
  TrResizableStyle copyWith({
    Color? dividerColor,
    Color? activeDividerColor,
    Color? handleColor,
    Color? handleBackgroundColor,
    BorderRadiusGeometry? borderRadius,
    TrFocusedOutlineStyle? focusedOutlineStyle,
    double? dividerThickness,
    double? handleWidth,
    double? handleLength,
    double? handleHitExtent,
    double? keyboardStep,
  }) {
    return TrResizableStyle(
      dividerColor: dividerColor ?? this.dividerColor,
      activeDividerColor: activeDividerColor ?? this.activeDividerColor,
      handleColor: handleColor ?? this.handleColor,
      handleBackgroundColor:
          handleBackgroundColor ?? this.handleBackgroundColor,
      borderRadius: borderRadius ?? this.borderRadius,
      focusedOutlineStyle: focusedOutlineStyle ?? this.focusedOutlineStyle,
      dividerThickness: dividerThickness ?? this.dividerThickness,
      handleWidth: handleWidth ?? this.handleWidth,
      handleLength: handleLength ?? this.handleLength,
      handleHitExtent: handleHitExtent ?? this.handleHitExtent,
      keyboardStep: keyboardStep ?? this.keyboardStep,
    );
  }

  /// Interpola linearmente entre duas instâncias de [TrResizableStyle].
  static TrResizableStyle lerp(
    TrResizableStyle a,
    TrResizableStyle b,
    double t,
  ) {
    return TrResizableStyle(
      dividerColor:
          Color.lerp(a.dividerColor, b.dividerColor, t) ?? a.dividerColor,
      activeDividerColor:
          Color.lerp(a.activeDividerColor, b.activeDividerColor, t) ??
          a.activeDividerColor,
      handleColor: Color.lerp(a.handleColor, b.handleColor, t) ?? a.handleColor,
      handleBackgroundColor:
          Color.lerp(a.handleBackgroundColor, b.handleBackgroundColor, t) ??
          a.handleBackgroundColor,
      borderRadius:
          BorderRadiusGeometry.lerp(a.borderRadius, b.borderRadius, t) ??
          a.borderRadius,
      focusedOutlineStyle: TrFocusedOutlineStyle.lerp(
        a.focusedOutlineStyle,
        b.focusedOutlineStyle,
        t,
      ),
      dividerThickness:
          lerpDouble(a.dividerThickness, b.dividerThickness, t) ??
          a.dividerThickness,
      handleWidth: lerpDouble(a.handleWidth, b.handleWidth, t) ?? a.handleWidth,
      handleLength:
          lerpDouble(a.handleLength, b.handleLength, t) ?? a.handleLength,
      handleHitExtent:
          lerpDouble(a.handleHitExtent, b.handleHitExtent, t) ??
          a.handleHitExtent,
      keyboardStep:
          lerpDouble(a.keyboardStep, b.keyboardStep, t) ?? a.keyboardStep,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrResizableStyle &&
            other.dividerColor == dividerColor &&
            other.activeDividerColor == activeDividerColor &&
            other.handleColor == handleColor &&
            other.handleBackgroundColor == handleBackgroundColor &&
            other.borderRadius == borderRadius &&
            other.focusedOutlineStyle == focusedOutlineStyle &&
            other.dividerThickness == dividerThickness &&
            other.handleWidth == handleWidth &&
            other.handleLength == handleLength &&
            other.handleHitExtent == handleHitExtent &&
            other.keyboardStep == keyboardStep);
  }

  @override
  int get hashCode => Object.hash(
    dividerColor,
    activeDividerColor,
    handleColor,
    handleBackgroundColor,
    borderRadius,
    focusedOutlineStyle,
    dividerThickness,
    handleWidth,
    handleLength,
    handleHitExtent,
    keyboardStep,
  );
}
