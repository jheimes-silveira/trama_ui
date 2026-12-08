import 'dart:ui' show lerpDouble;

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Configuração de estilização visual para [TrAvatar].
@immutable
final class TrAvatarStyle {
  /// Cria um [TrAvatarStyle].
  const TrAvatarStyle({
    required this.backgroundColor,
    required this.foregroundColor,
    required this.borderColor,
    required this.textStyle,
    required this.borderRadius,
    this.size = 40.0,
    this.borderWidth = 1.0,
  }) : assert(size > 0.0, 'size must be strictly positive'),
       assert(borderWidth >= 0.0, 'borderWidth must not be negative');

  /// Deriva um [TrAvatarStyle] a partir de [theme].
  factory TrAvatarStyle.inherit(TrTheme theme) {
    final colors = theme.colors;
    return TrAvatarStyle(
      backgroundColor: colors.surfaceContainerHighest,
      foregroundColor: colors.onSurface,
      borderColor: colors.outlineVariant,
      borderWidth: theme.borderWidth,
      textStyle: theme.typography.labelLarge.copyWith(
        color: colors.onSurface,
        fontWeight: FontWeight.w600,
      ),
      borderRadius: theme.borderRadius.full,
    );
  }

  /// Cor de preenchimento do contêiner renderizada atrás de [TrAvatar.fallback] e placeholders.
  final Color backgroundColor;

  /// Cor de primeiro plano aplicada ao texto de fallback e aos ícones de placeholder.
  final Color foregroundColor;

  /// Cor do traço da borda opcional do avatar.
  final Color borderColor;

  /// Estilo de texto aplicado a widgets de fallback de iniciais/texto.
  final TextStyle textStyle;

  /// Raio de borda externo (o padrão é um círculo completo).
  final BorderRadiusGeometry borderRadius;

  /// Diâmetro/dimensão padrão em pixels lógicos quando `TrAvatar.size` é omitido.
  final double size;

  /// Espessura do traço da borda em pixels lógicos.
  final double borderWidth;

  /// Retorna uma cópia deste estilo com os campos informados substituídos.
  TrAvatarStyle copyWith({
    Color? backgroundColor,
    Color? foregroundColor,
    Color? borderColor,
    TextStyle? textStyle,
    BorderRadiusGeometry? borderRadius,
    double? size,
    double? borderWidth,
  }) {
    return TrAvatarStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      foregroundColor: foregroundColor ?? this.foregroundColor,
      borderColor: borderColor ?? this.borderColor,
      textStyle: textStyle ?? this.textStyle,
      borderRadius: borderRadius ?? this.borderRadius,
      size: size ?? this.size,
      borderWidth: borderWidth ?? this.borderWidth,
    );
  }

  /// Interpola linearmente entre duas instâncias de [TrAvatarStyle].
  static TrAvatarStyle lerp(TrAvatarStyle a, TrAvatarStyle b, double t) {
    return TrAvatarStyle(
      backgroundColor:
          Color.lerp(a.backgroundColor, b.backgroundColor, t) ??
          a.backgroundColor,
      foregroundColor:
          Color.lerp(a.foregroundColor, b.foregroundColor, t) ??
          a.foregroundColor,
      borderColor:
          Color.lerp(a.borderColor, b.borderColor, t) ?? a.borderColor,
      textStyle: TextStyle.lerp(a.textStyle, b.textStyle, t) ?? a.textStyle,
      borderRadius:
          BorderRadiusGeometry.lerp(a.borderRadius, b.borderRadius, t) ??
          a.borderRadius,
      size: lerpDouble(a.size, b.size, t) ?? a.size,
      borderWidth: lerpDouble(a.borderWidth, b.borderWidth, t) ?? a.borderWidth,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrAvatarStyle &&
            other.backgroundColor == backgroundColor &&
            other.foregroundColor == foregroundColor &&
            other.borderColor == borderColor &&
            other.textStyle == textStyle &&
            other.borderRadius == borderRadius &&
            other.size == size &&
            other.borderWidth == borderWidth);
  }

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    foregroundColor,
    borderColor,
    textStyle,
    borderRadius,
    size,
    borderWidth,
  );
}
