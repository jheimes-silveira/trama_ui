import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';
import 'package:trama_ui/src/components/label/tr_label_style.dart';
import 'package:trama_ui/src/components/tappable/tr_tappable_style.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Configuração de estilo visual para [TrCheckbox].
@immutable
final class TrCheckboxStyle {
  /// Cria um [TrCheckboxStyle].
  const TrCheckboxStyle({
    required this.checkedBackgroundColor,
    required this.uncheckedBackgroundColor,
    required this.disabledCheckedBackgroundColor,
    required this.disabledUncheckedBackgroundColor,
    required this.borderColor,
    required this.checkedBorderColor,
    required this.errorBorderColor,
    required this.disabledBorderColor,
    required this.checkColor,
    required this.disabledCheckColor,
    required this.borderRadius,
    required this.labelStyle,
    required this.tappableStyle,
    this.size = 20.0,
    this.borderWidth = 1.5,
    this.animationDuration = const Duration(milliseconds: 140),
  }) : assert(size > 0.0, 'size must be positive'),
       assert(borderWidth >= 0.0, 'borderWidth must be non-negative');

  /// Deriva um [TrCheckboxStyle] a partir de [theme].
  factory TrCheckboxStyle.inherit(TrTheme theme) {
    final colors = theme.colors;
    final radius = theme.borderRadius.xs;
    return TrCheckboxStyle(
      checkedBackgroundColor: colors.primary,
      uncheckedBackgroundColor: colors.surface,
      disabledCheckedBackgroundColor: colors.disabled.withValues(alpha: 0.45),
      disabledUncheckedBackgroundColor: colors.surfaceContainerHighest,
      borderColor: colors.outline,
      checkedBorderColor: colors.primary,
      errorBorderColor: colors.error,
      disabledBorderColor: colors.outlineVariant,
      checkColor: colors.onPrimary,
      disabledCheckColor: colors.surface,
      borderRadius: radius,
      borderWidth: theme.borderWidth,
      labelStyle: TrLabelStyle.inherit(theme),
      tappableStyle: TrTappableStyle.inherit(theme).copyWith(
        borderRadius: radius,
      ),
    );
  }

  /// Cor de preenchimento quando marcado e habilitado.
  final Color checkedBackgroundColor;

  /// Cor de preenchimento quando desmarcado e habilitado.
  final Color uncheckedBackgroundColor;

  /// Cor de preenchimento quando marcado e desabilitado.
  final Color disabledCheckedBackgroundColor;

  /// Cor de preenchimento quando desmarcado e desabilitado.
  final Color disabledUncheckedBackgroundColor;

  /// Cor da borda quando desmarcado e habilitado.
  final Color borderColor;

  /// Cor da borda quando marcado e habilitado.
  final Color checkedBorderColor;

  /// Cor da borda ao exibir um erro.
  final Color errorBorderColor;

  /// Cor da borda quando desabilitado.
  final Color disabledBorderColor;

  /// Cor do ícone de marcação quando habilitado.
  final Color checkColor;

  /// Cor do ícone de marcação quando desabilitado.
  final Color disabledCheckColor;

  /// Raio de borda da caixa de seleção.
  final BorderRadiusGeometry borderRadius;

  /// Estilo repassado para o [TrLabel] composto.
  final TrLabelStyle labelStyle;

  /// [TrTappableStyle] subjacente usado para o anel de foco e o cursor.
  final TrTappableStyle tappableStyle;

  /// Largura e altura da caixa de seleção em pixels lógicos.
  final double size;

  /// Espessura do traço da borda da caixa de seleção.
  final double borderWidth;

  /// Duração da transição entre os estados marcado e desmarcado.
  final Duration animationDuration;

  /// Retorna uma cópia deste estilo com os campos informados substituídos.
  TrCheckboxStyle copyWith({
    Color? checkedBackgroundColor,
    Color? uncheckedBackgroundColor,
    Color? disabledCheckedBackgroundColor,
    Color? disabledUncheckedBackgroundColor,
    Color? borderColor,
    Color? checkedBorderColor,
    Color? errorBorderColor,
    Color? disabledBorderColor,
    Color? checkColor,
    Color? disabledCheckColor,
    BorderRadiusGeometry? borderRadius,
    TrLabelStyle? labelStyle,
    TrTappableStyle? tappableStyle,
    double? size,
    double? borderWidth,
    Duration? animationDuration,
  }) {
    return TrCheckboxStyle(
      checkedBackgroundColor:
          checkedBackgroundColor ?? this.checkedBackgroundColor,
      uncheckedBackgroundColor:
          uncheckedBackgroundColor ?? this.uncheckedBackgroundColor,
      disabledCheckedBackgroundColor:
          disabledCheckedBackgroundColor ?? this.disabledCheckedBackgroundColor,
      disabledUncheckedBackgroundColor:
          disabledUncheckedBackgroundColor ??
          this.disabledUncheckedBackgroundColor,
      borderColor: borderColor ?? this.borderColor,
      checkedBorderColor: checkedBorderColor ?? this.checkedBorderColor,
      errorBorderColor: errorBorderColor ?? this.errorBorderColor,
      disabledBorderColor: disabledBorderColor ?? this.disabledBorderColor,
      checkColor: checkColor ?? this.checkColor,
      disabledCheckColor: disabledCheckColor ?? this.disabledCheckColor,
      borderRadius: borderRadius ?? this.borderRadius,
      labelStyle: labelStyle ?? this.labelStyle,
      tappableStyle: tappableStyle ?? this.tappableStyle,
      size: size ?? this.size,
      borderWidth: borderWidth ?? this.borderWidth,
      animationDuration: animationDuration ?? this.animationDuration,
    );
  }

  /// Interpola linearmente entre duas instâncias de [TrCheckboxStyle].
  static TrCheckboxStyle lerp(TrCheckboxStyle a, TrCheckboxStyle b, double t) {
    return TrCheckboxStyle(
      checkedBackgroundColor:
          Color.lerp(a.checkedBackgroundColor, b.checkedBackgroundColor, t) ??
          a.checkedBackgroundColor,
      uncheckedBackgroundColor:
          Color.lerp(
            a.uncheckedBackgroundColor,
            b.uncheckedBackgroundColor,
            t,
          ) ??
          a.uncheckedBackgroundColor,
      disabledCheckedBackgroundColor:
          Color.lerp(
            a.disabledCheckedBackgroundColor,
            b.disabledCheckedBackgroundColor,
            t,
          ) ??
          a.disabledCheckedBackgroundColor,
      disabledUncheckedBackgroundColor:
          Color.lerp(
            a.disabledUncheckedBackgroundColor,
            b.disabledUncheckedBackgroundColor,
            t,
          ) ??
          a.disabledUncheckedBackgroundColor,
      borderColor:
          Color.lerp(a.borderColor, b.borderColor, t) ?? a.borderColor,
      checkedBorderColor:
          Color.lerp(a.checkedBorderColor, b.checkedBorderColor, t) ??
          a.checkedBorderColor,
      errorBorderColor:
          Color.lerp(a.errorBorderColor, b.errorBorderColor, t) ??
          a.errorBorderColor,
      disabledBorderColor:
          Color.lerp(a.disabledBorderColor, b.disabledBorderColor, t) ??
          a.disabledBorderColor,
      checkColor: Color.lerp(a.checkColor, b.checkColor, t) ?? a.checkColor,
      disabledCheckColor:
          Color.lerp(a.disabledCheckColor, b.disabledCheckColor, t) ??
          a.disabledCheckColor,
      borderRadius:
          BorderRadiusGeometry.lerp(a.borderRadius, b.borderRadius, t) ??
          a.borderRadius,
      labelStyle: TrLabelStyle.lerp(a.labelStyle, b.labelStyle, t),
      tappableStyle: t < 0.5 ? a.tappableStyle : b.tappableStyle,
      size: lerpDouble(a.size, b.size, t) ?? a.size,
      borderWidth: lerpDouble(a.borderWidth, b.borderWidth, t) ?? a.borderWidth,
      animationDuration: t < 0.5 ? a.animationDuration : b.animationDuration,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrCheckboxStyle &&
            other.checkedBackgroundColor == checkedBackgroundColor &&
            other.uncheckedBackgroundColor == uncheckedBackgroundColor &&
            other.disabledCheckedBackgroundColor ==
                disabledCheckedBackgroundColor &&
            other.disabledUncheckedBackgroundColor ==
                disabledUncheckedBackgroundColor &&
            other.borderColor == borderColor &&
            other.checkedBorderColor == checkedBorderColor &&
            other.errorBorderColor == errorBorderColor &&
            other.disabledBorderColor == disabledBorderColor &&
            other.checkColor == checkColor &&
            other.disabledCheckColor == disabledCheckColor &&
            other.borderRadius == borderRadius &&
            other.labelStyle == labelStyle &&
            other.tappableStyle == tappableStyle &&
            other.size == size &&
            other.borderWidth == borderWidth &&
            other.animationDuration == animationDuration);
  }

  @override
  int get hashCode => Object.hash(
    checkedBackgroundColor,
    uncheckedBackgroundColor,
    disabledCheckedBackgroundColor,
    disabledUncheckedBackgroundColor,
    borderColor,
    checkedBorderColor,
    errorBorderColor,
    disabledBorderColor,
    checkColor,
    disabledCheckColor,
    borderRadius,
    labelStyle,
    tappableStyle,
    size,
    borderWidth,
    animationDuration,
  );
}
