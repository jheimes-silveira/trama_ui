import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/src/components/label/tr_label_style.dart';
import 'package:trama_ui/src/components/tappable/tr_tappable_style.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Configuração de estilo visual para [TrRadio].
@immutable
final class TrRadioStyle {
  /// Cria um [TrRadioStyle].
  const TrRadioStyle({
    required this.backgroundColor,
    required this.disabledBackgroundColor,
    required this.selectedBorderColor,
    required this.unselectedBorderColor,
    required this.errorBorderColor,
    required this.disabledBorderColor,
    required this.dotColor,
    required this.disabledDotColor,
    required this.labelStyle,
    required this.tappableStyle,
    this.size = 20.0,
    this.dotSize = 10.0,
    this.borderWidth = 1.5,
    this.animationDuration = const Duration(milliseconds: 140),
  }) : assert(size > 0.0, 'size must be positive'),
       assert(dotSize > 0.0 && dotSize < size, 'dotSize must be in (0, size)'),
       assert(borderWidth >= 0.0, 'borderWidth must be non-negative');

  /// Deriva um [TrRadioStyle] a partir de [theme].
  factory TrRadioStyle.inherit(TrTheme theme) {
    final colors = theme.colors;
    final radius = theme.borderRadius.full;
    return TrRadioStyle(
      backgroundColor: colors.surface,
      disabledBackgroundColor: colors.surfaceContainerHighest,
      selectedBorderColor: colors.primary,
      unselectedBorderColor: colors.outline,
      errorBorderColor: colors.error,
      disabledBorderColor: colors.outlineVariant,
      dotColor: colors.primary,
      disabledDotColor: colors.disabled,
      borderWidth: theme.borderWidth,
      labelStyle: TrLabelStyle.inherit(theme),
      tappableStyle: TrTappableStyle.inherit(theme)
          .copyWith(borderRadius: radius),
    );
  }

  /// Cor de preenchimento do anel externo quando habilitado.
  final Color backgroundColor;

  /// Cor de preenchimento do anel externo quando desabilitado.
  final Color disabledBackgroundColor;

  /// Cor da borda quando selecionado e habilitado.
  final Color selectedBorderColor;

  /// Cor da borda quando não selecionado e habilitado.
  final Color unselectedBorderColor;

  /// Cor da borda ao exibir um erro.
  final Color errorBorderColor;

  /// Cor da borda quando desabilitado.
  final Color disabledBorderColor;

  /// Cor do ponto indicador interno quando selecionado e habilitado.
  final Color dotColor;

  /// Cor do ponto indicador interno quando selecionado e desabilitado.
  final Color disabledDotColor;

  /// Estilo encaminhado para o [TrLabel] composto.
  final TrLabelStyle labelStyle;

  /// [TrTappableStyle] subjacente usado para o anel de foco e cursor.
  final TrTappableStyle tappableStyle;

  /// Diâmetro externo do círculo de rádio em pixels lógicos.
  final double size;

  /// Diâmetro do ponto interno selecionado em pixels lógicos.
  final double dotSize;

  /// Espessura do traço do anel externo do rádio.
  final double borderWidth;

  /// Duração da transição entre os estados selecionado e não selecionado.
  final Duration animationDuration;

  /// Retorna uma cópia deste estilo com os campos fornecidos substituídos.
  TrRadioStyle copyWith({
    Color? backgroundColor,
    Color? disabledBackgroundColor,
    Color? selectedBorderColor,
    Color? unselectedBorderColor,
    Color? errorBorderColor,
    Color? disabledBorderColor,
    Color? dotColor,
    Color? disabledDotColor,
    TrLabelStyle? labelStyle,
    TrTappableStyle? tappableStyle,
    double? size,
    double? dotSize,
    double? borderWidth,
    Duration? animationDuration,
  }) {
    return TrRadioStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      disabledBackgroundColor:
          disabledBackgroundColor ?? this.disabledBackgroundColor,
      selectedBorderColor: selectedBorderColor ?? this.selectedBorderColor,
      unselectedBorderColor:
          unselectedBorderColor ?? this.unselectedBorderColor,
      errorBorderColor: errorBorderColor ?? this.errorBorderColor,
      disabledBorderColor: disabledBorderColor ?? this.disabledBorderColor,
      dotColor: dotColor ?? this.dotColor,
      disabledDotColor: disabledDotColor ?? this.disabledDotColor,
      labelStyle: labelStyle ?? this.labelStyle,
      tappableStyle: tappableStyle ?? this.tappableStyle,
      size: size ?? this.size,
      dotSize: dotSize ?? this.dotSize,
      borderWidth: borderWidth ?? this.borderWidth,
      animationDuration: animationDuration ?? this.animationDuration,
    );
  }

  /// Interpola linearmente entre duas instâncias de [TrRadioStyle].
  static TrRadioStyle lerp(TrRadioStyle a, TrRadioStyle b, double t) {
    return TrRadioStyle(
      backgroundColor:
          Color.lerp(a.backgroundColor, b.backgroundColor, t) ??
          a.backgroundColor,
      disabledBackgroundColor:
          Color.lerp(a.disabledBackgroundColor, b.disabledBackgroundColor, t) ??
          a.disabledBackgroundColor,
      selectedBorderColor:
          Color.lerp(a.selectedBorderColor, b.selectedBorderColor, t) ??
          a.selectedBorderColor,
      unselectedBorderColor:
          Color.lerp(a.unselectedBorderColor, b.unselectedBorderColor, t) ??
          a.unselectedBorderColor,
      errorBorderColor:
          Color.lerp(a.errorBorderColor, b.errorBorderColor, t) ??
          a.errorBorderColor,
      disabledBorderColor:
          Color.lerp(a.disabledBorderColor, b.disabledBorderColor, t) ??
          a.disabledBorderColor,
      dotColor: Color.lerp(a.dotColor, b.dotColor, t) ?? a.dotColor,
      disabledDotColor:
          Color.lerp(a.disabledDotColor, b.disabledDotColor, t) ??
          a.disabledDotColor,
      labelStyle: TrLabelStyle.lerp(a.labelStyle, b.labelStyle, t),
      tappableStyle: t < 0.5 ? a.tappableStyle : b.tappableStyle,
      size: lerpDouble(a.size, b.size, t) ?? a.size,
      dotSize: lerpDouble(a.dotSize, b.dotSize, t) ?? a.dotSize,
      borderWidth: lerpDouble(a.borderWidth, b.borderWidth, t) ?? a.borderWidth,
      animationDuration: t < 0.5 ? a.animationDuration : b.animationDuration,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrRadioStyle &&
            other.backgroundColor == backgroundColor &&
            other.disabledBackgroundColor == disabledBackgroundColor &&
            other.selectedBorderColor == selectedBorderColor &&
            other.unselectedBorderColor == unselectedBorderColor &&
            other.errorBorderColor == errorBorderColor &&
            other.disabledBorderColor == disabledBorderColor &&
            other.dotColor == dotColor &&
            other.disabledDotColor == disabledDotColor &&
            other.labelStyle == labelStyle &&
            other.tappableStyle == tappableStyle &&
            other.size == size &&
            other.dotSize == dotSize &&
            other.borderWidth == borderWidth &&
            other.animationDuration == animationDuration);
  }

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    disabledBackgroundColor,
    selectedBorderColor,
    unselectedBorderColor,
    errorBorderColor,
    disabledBorderColor,
    dotColor,
    disabledDotColor,
    labelStyle,
    tappableStyle,
    size,
    dotSize,
    borderWidth,
    animationDuration,
  );
}
