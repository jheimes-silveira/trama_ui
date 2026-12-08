import 'dart:ui' show lerpDouble;

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/tappable/tappable.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Configuração de estilização visual para [TrCard].
@immutable
final class TrCardStyle {
  /// Cria um [TrCardStyle].
  const TrCardStyle({
    required this.backgroundColor,
    required this.borderColor,
    required this.borderRadius,
    required this.padding,
    required this.shadows,
    required this.titleTextStyle,
    required this.subtitleTextStyle,
    required this.tappableStyle,
    this.borderWidth = 1.0,
    this.titleSpacing = 4.0,
    this.contentSpacing = 12.0,
  }) : assert(borderWidth >= 0.0, 'borderWidth must not be negative'),
       assert(titleSpacing >= 0.0, 'titleSpacing must not be negative'),
       assert(contentSpacing >= 0.0, 'contentSpacing must not be negative');

  /// Deriva um [TrCardStyle] a partir de [theme].
  factory TrCardStyle.inherit(TrTheme theme) {
    final colors = theme.colors;
    return TrCardStyle(
      backgroundColor: colors.surface,
      borderColor: colors.outlineVariant,
      borderWidth: theme.borderWidth,
      borderRadius: theme.borderRadius.md,
      padding: EdgeInsets.all(theme.spacing.md),
      shadows: <BoxShadow>[theme.shadows.sm],
      titleTextStyle: theme.typography.titleMedium.copyWith(
        color: colors.onSurface,
      ),
      subtitleTextStyle: theme.typography.bodyMedium.copyWith(
        color: colors.onSurfaceVariant,
      ),
      tappableStyle: TrTappableStyle.inherit(theme),
      titleSpacing: theme.spacing.xxs,
      contentSpacing: theme.spacing.sm,
    );
  }

  /// Cor de fundo da superfície do card.
  final Color backgroundColor;

  /// Cor do traço da borda ao redor do card.
  final Color borderColor;

  /// Espessura do traço da borda em pixels lógicos.
  final double borderWidth;

  /// Raio de borda externo do contêiner do card e limite de recorte.
  final BorderRadiusGeometry borderRadius;

  /// Preenchimento interno padrão ao redor do conteúdo de cabeçalho e corpo.
  final EdgeInsetsGeometry padding;

  /// Sombras de elevação aplicadas à superfície do card.
  final List<BoxShadow> shadows;

  /// Estilo de texto aplicado a [TrCard.title].
  final TextStyle titleTextStyle;

  /// Estilo de texto aplicado a [TrCard.subtitle].
  final TextStyle subtitleTextStyle;

  /// Espaçamento vertical entre [TrCard.title] e [TrCard.subtitle].
  final double titleSpacing;

  /// Espaçamento vertical entre o cabeçalho (`title`/`subtitle`) e [TrCard.child].
  final double contentSpacing;

  /// Configuração de estado de interação aplicada quando [TrCard.onTap] é fornecido.
  final TrTappableStyle tappableStyle;

  /// Retorna uma cópia deste estilo com os campos informados substituídos.
  TrCardStyle copyWith({
    Color? backgroundColor,
    Color? borderColor,
    double? borderWidth,
    BorderRadiusGeometry? borderRadius,
    EdgeInsetsGeometry? padding,
    List<BoxShadow>? shadows,
    TextStyle? titleTextStyle,
    TextStyle? subtitleTextStyle,
    double? titleSpacing,
    double? contentSpacing,
    TrTappableStyle? tappableStyle,
  }) {
    return TrCardStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      borderColor: borderColor ?? this.borderColor,
      borderWidth: borderWidth ?? this.borderWidth,
      borderRadius: borderRadius ?? this.borderRadius,
      padding: padding ?? this.padding,
      shadows: shadows ?? this.shadows,
      titleTextStyle: titleTextStyle ?? this.titleTextStyle,
      subtitleTextStyle: subtitleTextStyle ?? this.subtitleTextStyle,
      titleSpacing: titleSpacing ?? this.titleSpacing,
      contentSpacing: contentSpacing ?? this.contentSpacing,
      tappableStyle: tappableStyle ?? this.tappableStyle,
    );
  }

  /// Interpola linearmente entre duas instâncias de [TrCardStyle].
  static TrCardStyle lerp(TrCardStyle a, TrCardStyle b, double t) {
    return TrCardStyle(
      backgroundColor:
          Color.lerp(a.backgroundColor, b.backgroundColor, t) ??
          a.backgroundColor,
      borderColor:
          Color.lerp(a.borderColor, b.borderColor, t) ?? a.borderColor,
      borderWidth: lerpDouble(a.borderWidth, b.borderWidth, t) ?? a.borderWidth,
      borderRadius:
          BorderRadiusGeometry.lerp(a.borderRadius, b.borderRadius, t) ??
          a.borderRadius,
      padding: EdgeInsetsGeometry.lerp(a.padding, b.padding, t) ?? a.padding,
      shadows: BoxShadow.lerpList(a.shadows, b.shadows, t) ?? a.shadows,
      titleTextStyle:
          TextStyle.lerp(a.titleTextStyle, b.titleTextStyle, t) ??
          a.titleTextStyle,
      subtitleTextStyle:
          TextStyle.lerp(a.subtitleTextStyle, b.subtitleTextStyle, t) ??
          a.subtitleTextStyle,
      titleSpacing:
          lerpDouble(a.titleSpacing, b.titleSpacing, t) ?? a.titleSpacing,
      contentSpacing:
          lerpDouble(a.contentSpacing, b.contentSpacing, t) ?? a.contentSpacing,
      tappableStyle: t < 0.5 ? a.tappableStyle : b.tappableStyle,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! TrCardStyle) return false;
    if (other.shadows.length != shadows.length) return false;
    for (var i = 0; i < shadows.length; i++) {
      if (other.shadows[i] != shadows[i]) return false;
    }
    return other.backgroundColor == backgroundColor &&
        other.borderColor == borderColor &&
        other.borderWidth == borderWidth &&
        other.borderRadius == borderRadius &&
        other.padding == padding &&
        other.titleTextStyle == titleTextStyle &&
        other.subtitleTextStyle == subtitleTextStyle &&
        other.titleSpacing == titleSpacing &&
        other.contentSpacing == contentSpacing &&
        other.tappableStyle == tappableStyle;
  }

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    borderColor,
    borderWidth,
    borderRadius,
    padding,
    Object.hashAll(shadows),
    titleTextStyle,
    subtitleTextStyle,
    titleSpacing,
    contentSpacing,
    tappableStyle,
  );
}
