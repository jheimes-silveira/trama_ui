import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Tokens de estilo visual para [TrPicker].
@immutable
class TrPickerStyle {
  /// Cria um [TrPickerStyle].
  const TrPickerStyle({
    required this.backgroundColor,
    required this.selectionOverlayColor,
    required this.selectionBorderColor,
    required this.borderRadius,
    required this.textStyle,
    required this.selectedTextStyle,
    required this.itemExtent,
    required this.height,
    required this.diameterRatio,
    required this.magnification,
    required this.squeeze,
    required this.spacing,
  });

  /// Deriva um [TrPickerStyle] a partir de [theme].
  factory TrPickerStyle.inherit(TrTheme theme) {
    final colors = theme.colors;
    return TrPickerStyle(
      backgroundColor: colors.surface,
      selectionOverlayColor: colors.primary.withValues(alpha: 0.1),
      selectionBorderColor: colors.outlineVariant,
      borderRadius: theme.borderRadius.md,
      textStyle: theme.typography.bodyMedium.copyWith(
        color: colors.onSurfaceVariant,
      ),
      selectedTextStyle: theme.typography.titleSmall.copyWith(
        color: colors.onSurface,
        fontWeight: FontWeight.w600,
      ),
      itemExtent: 36,
      height: 180,
      diameterRatio: 1.4,
      magnification: 1.05,
      squeeze: 1.0,
      spacing: theme.spacing.xs,
    );
  }

  /// Cor de fundo atrás das rodas do seletor.
  final Color backgroundColor;

  /// Cor de preenchimento de destaque para a faixa central de seleção.
  final Color selectionOverlayColor;

  /// Cor da borda da faixa central de seleção.
  final Color selectionBorderColor;

  /// Raio de borda para o contêiner do seletor e a faixa de seleção.
  final BorderRadius borderRadius;

  /// Estilo de texto para itens da roda não selecionados.
  final TextStyle textStyle;

  /// Estilo de texto para o item da roda atualmente centralizado.
  final TextStyle selectedTextStyle;

  /// Altura de cada item da roda.
  final double itemExtent;

  /// Altura total da viewport do seletor.
  final double height;

  /// Razão de diâmetro do cilindro da roda.
  final double diameterRatio;

  /// Fator de ampliação para o item centralizado.
  final double magnification;

  /// Fator de compressão da roda.
  final double squeeze;

  /// Espaçamento horizontal entre rodas adjacentes.
  final double spacing;

  /// Retorna uma cópia com propriedades substituídas seletivamente.
  TrPickerStyle copyWith({
    Color? backgroundColor,
    Color? selectionOverlayColor,
    Color? selectionBorderColor,
    BorderRadius? borderRadius,
    TextStyle? textStyle,
    TextStyle? selectedTextStyle,
    double? itemExtent,
    double? height,
    double? diameterRatio,
    double? magnification,
    double? squeeze,
    double? spacing,
  }) {
    return TrPickerStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      selectionOverlayColor:
          selectionOverlayColor ?? this.selectionOverlayColor,
      selectionBorderColor: selectionBorderColor ?? this.selectionBorderColor,
      borderRadius: borderRadius ?? this.borderRadius,
      textStyle: textStyle ?? this.textStyle,
      selectedTextStyle: selectedTextStyle ?? this.selectedTextStyle,
      itemExtent: itemExtent ?? this.itemExtent,
      height: height ?? this.height,
      diameterRatio: diameterRatio ?? this.diameterRatio,
      magnification: magnification ?? this.magnification,
      squeeze: squeeze ?? this.squeeze,
      spacing: spacing ?? this.spacing,
    );
  }

  /// Interpola linearmente entre duas instâncias de [TrPickerStyle].
  static TrPickerStyle lerp(TrPickerStyle a, TrPickerStyle b, double t) {
    return TrPickerStyle(
      backgroundColor:
          Color.lerp(a.backgroundColor, b.backgroundColor, t) ??
          b.backgroundColor,
      selectionOverlayColor:
          Color.lerp(a.selectionOverlayColor, b.selectionOverlayColor, t) ??
          b.selectionOverlayColor,
      selectionBorderColor:
          Color.lerp(a.selectionBorderColor, b.selectionBorderColor, t) ??
          b.selectionBorderColor,
      borderRadius:
          BorderRadius.lerp(a.borderRadius, b.borderRadius, t) ??
          b.borderRadius,
      textStyle: TextStyle.lerp(a.textStyle, b.textStyle, t) ?? b.textStyle,
      selectedTextStyle:
          TextStyle.lerp(a.selectedTextStyle, b.selectedTextStyle, t) ??
          b.selectedTextStyle,
      itemExtent: lerpDouble(a.itemExtent, b.itemExtent, t) ?? b.itemExtent,
      height: lerpDouble(a.height, b.height, t) ?? b.height,
      diameterRatio:
          lerpDouble(a.diameterRatio, b.diameterRatio, t) ?? b.diameterRatio,
      magnification:
          lerpDouble(a.magnification, b.magnification, t) ?? b.magnification,
      squeeze: lerpDouble(a.squeeze, b.squeeze, t) ?? b.squeeze,
      spacing: lerpDouble(a.spacing, b.spacing, t) ?? b.spacing,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrPickerStyle &&
            other.backgroundColor == backgroundColor &&
            other.selectionOverlayColor == selectionOverlayColor &&
            other.selectionBorderColor == selectionBorderColor &&
            other.borderRadius == borderRadius &&
            other.textStyle == textStyle &&
            other.selectedTextStyle == selectedTextStyle &&
            other.itemExtent == itemExtent &&
            other.height == height &&
            other.diameterRatio == diameterRatio &&
            other.magnification == magnification &&
            other.squeeze == squeeze &&
            other.spacing == spacing);
  }

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    selectionOverlayColor,
    selectionBorderColor,
    borderRadius,
    textStyle,
    selectedTextStyle,
    itemExtent,
    height,
    diameterRatio,
    magnification,
    squeeze,
    spacing,
  );
}
