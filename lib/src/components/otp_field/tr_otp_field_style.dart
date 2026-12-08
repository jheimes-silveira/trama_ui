import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';
import 'package:trama_ui/src/components/label/tr_label_style.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Configuração de estilo visual para [TrOtpField].
@immutable
final class TrOtpFieldStyle {
  /// Cria um [TrOtpFieldStyle].
  const TrOtpFieldStyle({
    required this.backgroundColor,
    required this.disabledBackgroundColor,
    required this.borderColor,
    required this.focusedBorderColor,
    required this.errorBorderColor,
    required this.disabledBorderColor,
    required this.textStyle,
    required this.disabledTextStyle,
    required this.cursorColor,
    required this.borderRadius,
    required this.labelStyle,
    this.boxWidth = 44.0,
    this.boxHeight = 48.0,
    this.spacing = 8.0,
    this.borderWidth = 1.0,
    this.focusedBorderWidth = 2.0,
  }) : assert(boxWidth > 0.0, 'boxWidth must be positive'),
       assert(boxHeight > 0.0, 'boxHeight must be positive'),
       assert(spacing >= 0.0, 'spacing must be non-negative'),
       assert(borderWidth >= 0.0, 'borderWidth must be non-negative'),
       assert(
         focusedBorderWidth >= 0.0,
         'focusedBorderWidth must be non-negative',
       );

  /// Deriva um [TrOtpFieldStyle] a partir de [theme].
  factory TrOtpFieldStyle.inherit(TrTheme theme) {
    final colors = theme.colors;
    final typography = theme.typography;
    return TrOtpFieldStyle(
      backgroundColor: colors.surface,
      disabledBackgroundColor: colors.surfaceContainerHighest,
      borderColor: colors.outline,
      focusedBorderColor: colors.primary,
      errorBorderColor: colors.error,
      disabledBorderColor: colors.outlineVariant,
      textStyle: typography.titleMedium.copyWith(
        color: colors.onSurface,
        fontWeight: FontWeight.w600,
      ),
      disabledTextStyle: typography.titleMedium.copyWith(
        color: colors.disabled,
        fontWeight: FontWeight.w600,
      ),
      cursorColor: colors.primary,
      borderRadius: theme.borderRadius.sm,
      borderWidth: theme.borderWidth,
      focusedBorderWidth:
          theme.borderWidth > 0 ? theme.borderWidth * 2.0 : 2.0,
      labelStyle: TrLabelStyle.inherit(theme),
      spacing: theme.spacing.sm,
    );
  }

  /// Cor de preenchimento de cada espaço OTP quando habilitado.
  final Color backgroundColor;

  /// Cor de preenchimento de cada espaço OTP quando desabilitado.
  final Color disabledBackgroundColor;

  /// Cor da borda de um espaço OTP sem foco.
  final Color borderColor;

  /// Cor da borda do espaço OTP atualmente focado.
  final Color focusedBorderColor;

  /// Cor da borda ao exibir um erro de validação.
  final Color errorBorderColor;

  /// Cor da borda quando desabilitado.
  final Color disabledBorderColor;

  /// Estilo de texto dos dígitos inseridos quando habilitado.
  final TextStyle textStyle;

  /// Estilo de texto dos dígitos inseridos quando desabilitado.
  final TextStyle disabledTextStyle;

  /// Cor do cursor de texto.
  final Color cursorColor;

  /// Raio de borda de cada espaço OTP.
  final BorderRadiusGeometry borderRadius;

  /// Estilo encaminhado para o [TrLabel] composto.
  final TrLabelStyle labelStyle;

  /// Largura de cada espaço OTP em pixels lógicos.
  final double boxWidth;

  /// Altura de cada espaço OTP em pixels lógicos.
  final double boxHeight;

  /// Espaçamento horizontal entre espaços OTP consecutivos.
  final double spacing;

  /// Espessura do traço da borda de um espaço sem foco.
  final double borderWidth;

  /// Espessura do traço da borda de um espaço focado.
  final double focusedBorderWidth;

  /// Retorna uma cópia deste estilo com os campos fornecidos substituídos.
  TrOtpFieldStyle copyWith({
    Color? backgroundColor,
    Color? disabledBackgroundColor,
    Color? borderColor,
    Color? focusedBorderColor,
    Color? errorBorderColor,
    Color? disabledBorderColor,
    TextStyle? textStyle,
    TextStyle? disabledTextStyle,
    Color? cursorColor,
    BorderRadiusGeometry? borderRadius,
    TrLabelStyle? labelStyle,
    double? boxWidth,
    double? boxHeight,
    double? spacing,
    double? borderWidth,
    double? focusedBorderWidth,
  }) {
    return TrOtpFieldStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      disabledBackgroundColor:
          disabledBackgroundColor ?? this.disabledBackgroundColor,
      borderColor: borderColor ?? this.borderColor,
      focusedBorderColor: focusedBorderColor ?? this.focusedBorderColor,
      errorBorderColor: errorBorderColor ?? this.errorBorderColor,
      disabledBorderColor: disabledBorderColor ?? this.disabledBorderColor,
      textStyle: textStyle ?? this.textStyle,
      disabledTextStyle: disabledTextStyle ?? this.disabledTextStyle,
      cursorColor: cursorColor ?? this.cursorColor,
      borderRadius: borderRadius ?? this.borderRadius,
      labelStyle: labelStyle ?? this.labelStyle,
      boxWidth: boxWidth ?? this.boxWidth,
      boxHeight: boxHeight ?? this.boxHeight,
      spacing: spacing ?? this.spacing,
      borderWidth: borderWidth ?? this.borderWidth,
      focusedBorderWidth: focusedBorderWidth ?? this.focusedBorderWidth,
    );
  }

  /// Interpola linearmente entre duas instâncias de [TrOtpFieldStyle].
  static TrOtpFieldStyle lerp(TrOtpFieldStyle a, TrOtpFieldStyle b, double t) {
    return TrOtpFieldStyle(
      backgroundColor:
          Color.lerp(a.backgroundColor, b.backgroundColor, t) ??
          a.backgroundColor,
      disabledBackgroundColor:
          Color.lerp(a.disabledBackgroundColor, b.disabledBackgroundColor, t) ??
          a.disabledBackgroundColor,
      borderColor:
          Color.lerp(a.borderColor, b.borderColor, t) ?? a.borderColor,
      focusedBorderColor:
          Color.lerp(a.focusedBorderColor, b.focusedBorderColor, t) ??
          a.focusedBorderColor,
      errorBorderColor:
          Color.lerp(a.errorBorderColor, b.errorBorderColor, t) ??
          a.errorBorderColor,
      disabledBorderColor:
          Color.lerp(a.disabledBorderColor, b.disabledBorderColor, t) ??
          a.disabledBorderColor,
      textStyle: TextStyle.lerp(a.textStyle, b.textStyle, t) ?? a.textStyle,
      disabledTextStyle:
          TextStyle.lerp(a.disabledTextStyle, b.disabledTextStyle, t) ??
          a.disabledTextStyle,
      cursorColor:
          Color.lerp(a.cursorColor, b.cursorColor, t) ?? a.cursorColor,
      borderRadius:
          BorderRadiusGeometry.lerp(a.borderRadius, b.borderRadius, t) ??
          a.borderRadius,
      labelStyle: TrLabelStyle.lerp(a.labelStyle, b.labelStyle, t),
      boxWidth: lerpDouble(a.boxWidth, b.boxWidth, t) ?? a.boxWidth,
      boxHeight: lerpDouble(a.boxHeight, b.boxHeight, t) ?? a.boxHeight,
      spacing: lerpDouble(a.spacing, b.spacing, t) ?? a.spacing,
      borderWidth: lerpDouble(a.borderWidth, b.borderWidth, t) ?? a.borderWidth,
      focusedBorderWidth:
          lerpDouble(a.focusedBorderWidth, b.focusedBorderWidth, t) ??
          a.focusedBorderWidth,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrOtpFieldStyle &&
            other.backgroundColor == backgroundColor &&
            other.disabledBackgroundColor == disabledBackgroundColor &&
            other.borderColor == borderColor &&
            other.focusedBorderColor == focusedBorderColor &&
            other.errorBorderColor == errorBorderColor &&
            other.disabledBorderColor == disabledBorderColor &&
            other.textStyle == textStyle &&
            other.disabledTextStyle == disabledTextStyle &&
            other.cursorColor == cursorColor &&
            other.borderRadius == borderRadius &&
            other.labelStyle == labelStyle &&
            other.boxWidth == boxWidth &&
            other.boxHeight == boxHeight &&
            other.spacing == spacing &&
            other.borderWidth == borderWidth &&
            other.focusedBorderWidth == focusedBorderWidth);
  }

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    disabledBackgroundColor,
    borderColor,
    focusedBorderColor,
    errorBorderColor,
    disabledBorderColor,
    textStyle,
    disabledTextStyle,
    cursorColor,
    borderRadius,
    labelStyle,
    boxWidth,
    boxHeight,
    spacing,
    borderWidth,
    focusedBorderWidth,
  );
}
