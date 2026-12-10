import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/src/components/focused_outline/tr_focused_outline_style.dart';
import 'package:trama_ui/src/components/label/tr_label_style.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Configuração de estilo visual para [TrSlider].
@immutable
final class TrSliderStyle {
  /// Cria um [TrSliderStyle].
  const TrSliderStyle({
    required this.activeTrackColor,
    required this.inactiveTrackColor,
    required this.disabledActiveTrackColor,
    required this.disabledInactiveTrackColor,
    required this.thumbColor,
    required this.thumbBorderColor,
    required this.disabledThumbColor,
    required this.markColor,
    required this.activeMarkColor,
    required this.labelStyle,
    required this.focusedOutlineStyle,
    this.trackHeight = 6.0,
    this.thumbSize = 20.0,
    this.thumbBorderWidth = 2.0,
    this.markSize = 4.0,
  }) : assert(trackHeight > 0.0, 'trackHeight must be positive'),
       assert(thumbSize > 0.0, 'thumbSize must be positive'),
       assert(thumbBorderWidth >= 0.0, 'thumbBorderWidth must be non-negative'),
       assert(markSize > 0.0, 'markSize must be positive');

  /// Deriva um [TrSliderStyle] a partir de [theme].
  factory TrSliderStyle.inherit(TrTheme theme) {
    final colors = theme.colors;
    return TrSliderStyle(
      activeTrackColor: colors.primary,
      inactiveTrackColor: colors.surfaceContainerHighest,
      disabledActiveTrackColor: colors.disabled.withValues(alpha: 0.5),
      disabledInactiveTrackColor: colors.surfaceContainerHighest,
      thumbColor: colors.surface,
      thumbBorderColor: colors.primary,
      disabledThumbColor: colors.disabled,
      markColor: colors.outline,
      activeMarkColor: colors.onPrimary.withValues(alpha: 0.8),
      labelStyle: TrLabelStyle.inherit(theme),
      focusedOutlineStyle: TrFocusedOutlineStyle.inherit(theme)
          .copyWith(borderRadius: theme.borderRadius.full),
    );
  }

  /// Cor da trilha preenchida ativa quando habilitado.
  final Color activeTrackColor;

  /// Cor de fundo da trilha inativa quando habilitado.
  final Color inactiveTrackColor;

  /// Cor da trilha ativa quando desabilitado.
  final Color disabledActiveTrackColor;

  /// Cor da trilha inativa quando desabilitado.
  final Color disabledInactiveTrackColor;

  /// Cor de preenchimento do polegar quando habilitado.
  final Color thumbColor;

  /// Cor da borda do polegar quando habilitado.
  final Color thumbBorderColor;

  /// Cor do polegar quando desabilitado.
  final Color disabledThumbColor;

  /// Cor do ponto de marca de passo na trilha inativa.
  final Color markColor;

  /// Cor do ponto de marca de passo na trilha ativa.
  final Color activeMarkColor;

  /// Estilo encaminhado ao [TrLabel] composto.
  final TrLabelStyle labelStyle;

  /// Estilo do anel de contorno de foco desenhado ao redor do polegar.
  final TrFocusedOutlineStyle focusedOutlineStyle;

  /// Altura da trilha do controle deslizante em pixels lógicos.
  final double trackHeight;

  /// Diâmetro do polegar arrastável em pixels lógicos.
  final double thumbSize;

  /// Espessura do traço da borda do polegar.
  final double thumbBorderWidth;

  /// Diâmetro das marcas de passo ao longo da trilha.
  final double markSize;

  /// Retorna uma cópia deste estilo com os campos fornecidos substituídos.
  TrSliderStyle copyWith({
    Color? activeTrackColor,
    Color? inactiveTrackColor,
    Color? disabledActiveTrackColor,
    Color? disabledInactiveTrackColor,
    Color? thumbColor,
    Color? thumbBorderColor,
    Color? disabledThumbColor,
    Color? markColor,
    Color? activeMarkColor,
    TrLabelStyle? labelStyle,
    TrFocusedOutlineStyle? focusedOutlineStyle,
    double? trackHeight,
    double? thumbSize,
    double? thumbBorderWidth,
    double? markSize,
  }) {
    return TrSliderStyle(
      activeTrackColor: activeTrackColor ?? this.activeTrackColor,
      inactiveTrackColor: inactiveTrackColor ?? this.inactiveTrackColor,
      disabledActiveTrackColor:
          disabledActiveTrackColor ?? this.disabledActiveTrackColor,
      disabledInactiveTrackColor:
          disabledInactiveTrackColor ?? this.disabledInactiveTrackColor,
      thumbColor: thumbColor ?? this.thumbColor,
      thumbBorderColor: thumbBorderColor ?? this.thumbBorderColor,
      disabledThumbColor: disabledThumbColor ?? this.disabledThumbColor,
      markColor: markColor ?? this.markColor,
      activeMarkColor: activeMarkColor ?? this.activeMarkColor,
      labelStyle: labelStyle ?? this.labelStyle,
      focusedOutlineStyle: focusedOutlineStyle ?? this.focusedOutlineStyle,
      trackHeight: trackHeight ?? this.trackHeight,
      thumbSize: thumbSize ?? this.thumbSize,
      thumbBorderWidth: thumbBorderWidth ?? this.thumbBorderWidth,
      markSize: markSize ?? this.markSize,
    );
  }

  /// Interpola linearmente entre duas instâncias de [TrSliderStyle].
  static TrSliderStyle lerp(TrSliderStyle a, TrSliderStyle b, double t) {
    return TrSliderStyle(
      activeTrackColor:
          Color.lerp(a.activeTrackColor, b.activeTrackColor, t) ??
          a.activeTrackColor,
      inactiveTrackColor:
          Color.lerp(a.inactiveTrackColor, b.inactiveTrackColor, t) ??
          a.inactiveTrackColor,
      disabledActiveTrackColor:
          Color.lerp(
            a.disabledActiveTrackColor,
            b.disabledActiveTrackColor,
            t,
          ) ??
          a.disabledActiveTrackColor,
      disabledInactiveTrackColor:
          Color.lerp(
            a.disabledInactiveTrackColor,
            b.disabledInactiveTrackColor,
            t,
          ) ??
          a.disabledInactiveTrackColor,
      thumbColor: Color.lerp(a.thumbColor, b.thumbColor, t) ?? a.thumbColor,
      thumbBorderColor:
          Color.lerp(a.thumbBorderColor, b.thumbBorderColor, t) ??
          a.thumbBorderColor,
      disabledThumbColor:
          Color.lerp(a.disabledThumbColor, b.disabledThumbColor, t) ??
          a.disabledThumbColor,
      markColor: Color.lerp(a.markColor, b.markColor, t) ?? a.markColor,
      activeMarkColor:
          Color.lerp(a.activeMarkColor, b.activeMarkColor, t) ??
          a.activeMarkColor,
      labelStyle: TrLabelStyle.lerp(a.labelStyle, b.labelStyle, t),
      focusedOutlineStyle: TrFocusedOutlineStyle.lerp(
        a.focusedOutlineStyle,
        b.focusedOutlineStyle,
        t,
      ),
      trackHeight: lerpDouble(a.trackHeight, b.trackHeight, t) ?? a.trackHeight,
      thumbSize: lerpDouble(a.thumbSize, b.thumbSize, t) ?? a.thumbSize,
      thumbBorderWidth:
          lerpDouble(a.thumbBorderWidth, b.thumbBorderWidth, t) ??
          a.thumbBorderWidth,
      markSize: lerpDouble(a.markSize, b.markSize, t) ?? a.markSize,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrSliderStyle &&
            other.activeTrackColor == activeTrackColor &&
            other.inactiveTrackColor == inactiveTrackColor &&
            other.disabledActiveTrackColor == disabledActiveTrackColor &&
            other.disabledInactiveTrackColor == disabledInactiveTrackColor &&
            other.thumbColor == thumbColor &&
            other.thumbBorderColor == thumbBorderColor &&
            other.disabledThumbColor == disabledThumbColor &&
            other.markColor == markColor &&
            other.activeMarkColor == activeMarkColor &&
            other.labelStyle == labelStyle &&
            other.focusedOutlineStyle == focusedOutlineStyle &&
            other.trackHeight == trackHeight &&
            other.thumbSize == thumbSize &&
            other.thumbBorderWidth == thumbBorderWidth &&
            other.markSize == markSize);
  }

  @override
  int get hashCode => Object.hash(
    activeTrackColor,
    inactiveTrackColor,
    disabledActiveTrackColor,
    disabledInactiveTrackColor,
    thumbColor,
    thumbBorderColor,
    disabledThumbColor,
    markColor,
    activeMarkColor,
    labelStyle,
    focusedOutlineStyle,
    trackHeight,
    thumbSize,
    thumbBorderWidth,
    markSize,
  );
}
