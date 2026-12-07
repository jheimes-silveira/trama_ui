import 'dart:ui' show lerpDouble;

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Configuração visual e de animação para [TrProgress].
@immutable
final class TrProgressStyle {
  /// Cria um [TrProgressStyle].
  const TrProgressStyle({
    required this.trackColor,
    required this.fillColor,
    required this.borderRadius,
    this.height = 8.0,
    this.circularSize = 24.0,
    this.strokeWidth = 3.0,
    this.indeterminateDuration = const Duration(milliseconds: 1400),
  }) : assert(height > 0.0, 'height must be positive'),
       assert(circularSize > 0.0, 'circularSize must be positive'),
       assert(strokeWidth > 0.0, 'strokeWidth must be positive');

  /// Deriva um [TrProgressStyle] a partir de [theme].
  factory TrProgressStyle.inherit(TrTheme theme) {
    return TrProgressStyle(
      trackColor: theme.colors.surfaceContainerHighest,
      fillColor: theme.colors.primary,
      borderRadius: theme.borderRadius.full,
    );
  }

  /// Cor da trilha de fundo atrás do preenchimento do progresso.
  final Color trackColor;

  /// Cor de preenchimento do indicador em primeiro plano.
  final Color fillColor;

  /// Raio dos cantos aplicado à trilha linear e à barra de preenchimento.
  final BorderRadiusGeometry borderRadius;

  /// Altura da barra de progresso linear em pixels lógicos.
  final double height;

  /// Diâmetro padrão do indicador de progresso circular em pixels lógicos.
  final double circularSize;

  /// Espessura padrão do traço do indicador de progresso circular em pixels lógicos.
  final double strokeWidth;

  /// Duração do ciclo para animações de progresso indeterminado.
  final Duration indeterminateDuration;

  /// Retorna uma cópia deste estilo com os campos fornecidos substituídos.
  TrProgressStyle copyWith({
    Color? trackColor,
    Color? fillColor,
    BorderRadiusGeometry? borderRadius,
    double? height,
    double? circularSize,
    double? strokeWidth,
    Duration? indeterminateDuration,
  }) {
    return TrProgressStyle(
      trackColor: trackColor ?? this.trackColor,
      fillColor: fillColor ?? this.fillColor,
      borderRadius: borderRadius ?? this.borderRadius,
      height: height ?? this.height,
      circularSize: circularSize ?? this.circularSize,
      strokeWidth: strokeWidth ?? this.strokeWidth,
      indeterminateDuration:
          indeterminateDuration ?? this.indeterminateDuration,
    );
  }

  /// Interpola linearmente entre duas instâncias de [TrProgressStyle].
  static TrProgressStyle lerp(
    TrProgressStyle a,
    TrProgressStyle b,
    double t,
  ) {
    return TrProgressStyle(
      trackColor: Color.lerp(a.trackColor, b.trackColor, t) ?? a.trackColor,
      fillColor: Color.lerp(a.fillColor, b.fillColor, t) ?? a.fillColor,
      borderRadius:
          BorderRadiusGeometry.lerp(a.borderRadius, b.borderRadius, t) ??
          a.borderRadius,
      height: lerpDouble(a.height, b.height, t) ?? a.height,
      circularSize:
          lerpDouble(a.circularSize, b.circularSize, t) ?? a.circularSize,
      strokeWidth:
          lerpDouble(a.strokeWidth, b.strokeWidth, t) ?? a.strokeWidth,
      indeterminateDuration: t < 0.5
          ? a.indeterminateDuration
          : b.indeterminateDuration,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrProgressStyle &&
            other.trackColor == trackColor &&
            other.fillColor == fillColor &&
            other.borderRadius == borderRadius &&
            other.height == height &&
            other.circularSize == circularSize &&
            other.strokeWidth == strokeWidth &&
            other.indeterminateDuration == indeterminateDuration);
  }

  @override
  int get hashCode => Object.hash(
    trackColor,
    fillColor,
    borderRadius,
    height,
    circularSize,
    strokeWidth,
    indeterminateDuration,
  );
}
