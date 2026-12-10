import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/src/components/label/tr_label_style.dart';
import 'package:trama_ui/src/components/tappable/tr_tappable_style.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Configuração de estilo visual para [TrSwitch].
@immutable
final class TrSwitchStyle {
  /// Cria um [TrSwitchStyle].
  const TrSwitchStyle({
    required this.activeTrackColor,
    required this.inactiveTrackColor,
    required this.disabledActiveTrackColor,
    required this.disabledInactiveTrackColor,
    required this.thumbColor,
    required this.disabledThumbColor,
    required this.labelStyle,
    required this.tappableStyle,
    this.trackWidth = 44.0,
    this.trackHeight = 24.0,
    this.thumbSize = 20.0,
    this.trackPadding = 2.0,
    this.animationDuration = const Duration(milliseconds: 160),
  }) : assert(trackWidth > trackHeight, 'trackWidth must exceed trackHeight'),
       assert(trackHeight > 0.0, 'trackHeight must be positive'),
       assert(thumbSize > 0.0, 'thumbSize must be positive'),
       assert(trackPadding >= 0.0, 'trackPadding must be non-negative');

  /// Deriva um [TrSwitchStyle] a partir de [theme].
  factory TrSwitchStyle.inherit(TrTheme theme) {
    final colors = theme.colors;
    final radius = theme.borderRadius.full;
    return TrSwitchStyle(
      activeTrackColor: colors.primary,
      inactiveTrackColor: colors.outline,
      disabledActiveTrackColor: colors.disabled.withValues(alpha: 0.45),
      disabledInactiveTrackColor: colors.surfaceContainerHighest,
      thumbColor: colors.surface,
      disabledThumbColor: colors.surface.withValues(alpha: 0.8),
      labelStyle: TrLabelStyle.inherit(theme),
      tappableStyle: TrTappableStyle.inherit(theme)
          .copyWith(borderRadius: radius),
    );
  }

  /// Cor de fundo da trilha quando ligado e habilitado.
  final Color activeTrackColor;

  /// Cor de fundo da trilha quando desligado e habilitado.
  final Color inactiveTrackColor;

  /// Cor de fundo da trilha quando ligado e desabilitado.
  final Color disabledActiveTrackColor;

  /// Cor de fundo da trilha quando desligado e desabilitado.
  final Color disabledInactiveTrackColor;

  /// Cor do círculo do polegar quando habilitado.
  final Color thumbColor;

  /// Cor do círculo do polegar quando desabilitado.
  final Color disabledThumbColor;

  /// Estilo encaminhado ao [TrLabel] composto.
  final TrLabelStyle labelStyle;

  /// [TrTappableStyle] subjacente usado para o anel de foco e cursor.
  final TrTappableStyle tappableStyle;

  /// Largura total da trilha do switch em pixels lógicos.
  final double trackWidth;

  /// Altura total da trilha do switch em pixels lógicos.
  final double trackHeight;

  /// Diâmetro do polegar deslizante em pixels lógicos.
  final double thumbSize;

  /// Preenchimento interno entre a borda da trilha e o polegar.
  final double trackPadding;

  /// Duração da transição ao alternar.
  final Duration animationDuration;

  /// Retorna uma cópia deste estilo com os campos fornecidos substituídos.
  TrSwitchStyle copyWith({
    Color? activeTrackColor,
    Color? inactiveTrackColor,
    Color? disabledActiveTrackColor,
    Color? disabledInactiveTrackColor,
    Color? thumbColor,
    Color? disabledThumbColor,
    TrLabelStyle? labelStyle,
    TrTappableStyle? tappableStyle,
    double? trackWidth,
    double? trackHeight,
    double? thumbSize,
    double? trackPadding,
    Duration? animationDuration,
  }) {
    return TrSwitchStyle(
      activeTrackColor: activeTrackColor ?? this.activeTrackColor,
      inactiveTrackColor: inactiveTrackColor ?? this.inactiveTrackColor,
      disabledActiveTrackColor:
          disabledActiveTrackColor ?? this.disabledActiveTrackColor,
      disabledInactiveTrackColor:
          disabledInactiveTrackColor ?? this.disabledInactiveTrackColor,
      thumbColor: thumbColor ?? this.thumbColor,
      disabledThumbColor: disabledThumbColor ?? this.disabledThumbColor,
      labelStyle: labelStyle ?? this.labelStyle,
      tappableStyle: tappableStyle ?? this.tappableStyle,
      trackWidth: trackWidth ?? this.trackWidth,
      trackHeight: trackHeight ?? this.trackHeight,
      thumbSize: thumbSize ?? this.thumbSize,
      trackPadding: trackPadding ?? this.trackPadding,
      animationDuration: animationDuration ?? this.animationDuration,
    );
  }

  /// Interpola linearmente entre duas instâncias de [TrSwitchStyle].
  static TrSwitchStyle lerp(TrSwitchStyle a, TrSwitchStyle b, double t) {
    return TrSwitchStyle(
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
      disabledThumbColor:
          Color.lerp(a.disabledThumbColor, b.disabledThumbColor, t) ??
          a.disabledThumbColor,
      labelStyle: TrLabelStyle.lerp(a.labelStyle, b.labelStyle, t),
      tappableStyle: t < 0.5 ? a.tappableStyle : b.tappableStyle,
      trackWidth: lerpDouble(a.trackWidth, b.trackWidth, t) ?? a.trackWidth,
      trackHeight: lerpDouble(a.trackHeight, b.trackHeight, t) ?? a.trackHeight,
      thumbSize: lerpDouble(a.thumbSize, b.thumbSize, t) ?? a.thumbSize,
      trackPadding:
          lerpDouble(a.trackPadding, b.trackPadding, t) ?? a.trackPadding,
      animationDuration: t < 0.5 ? a.animationDuration : b.animationDuration,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrSwitchStyle &&
            other.activeTrackColor == activeTrackColor &&
            other.inactiveTrackColor == inactiveTrackColor &&
            other.disabledActiveTrackColor == disabledActiveTrackColor &&
            other.disabledInactiveTrackColor == disabledInactiveTrackColor &&
            other.thumbColor == thumbColor &&
            other.disabledThumbColor == disabledThumbColor &&
            other.labelStyle == labelStyle &&
            other.tappableStyle == tappableStyle &&
            other.trackWidth == trackWidth &&
            other.trackHeight == trackHeight &&
            other.thumbSize == thumbSize &&
            other.trackPadding == trackPadding &&
            other.animationDuration == animationDuration);
  }

  @override
  int get hashCode => Object.hash(
    activeTrackColor,
    inactiveTrackColor,
    disabledActiveTrackColor,
    disabledInactiveTrackColor,
    thumbColor,
    disabledThumbColor,
    labelStyle,
    tappableStyle,
    trackWidth,
    trackHeight,
    thumbSize,
    trackPadding,
    animationDuration,
  );
}
