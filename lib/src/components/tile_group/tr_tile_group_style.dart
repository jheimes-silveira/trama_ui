import 'dart:ui' show lerpDouble;

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/divider/divider.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Configuração de estilização visual para [TrTileGroup].
@immutable
final class TrTileGroupStyle {
  /// Cria um [TrTileGroupStyle].
  const TrTileGroupStyle({
    required this.backgroundColor,
    required this.borderColor,
    required this.errorBorderColor,
    required this.borderRadius,
    required this.padding,
    required this.dividerStyle,
    required this.labelTextStyle,
    required this.descriptionTextStyle,
    required this.errorTextStyle,
    this.borderWidth = 1.0,
    this.headerSpacing = 6.0,
    this.footerSpacing = 6.0,
  }) : assert(borderWidth >= 0.0, 'borderWidth must not be negative'),
       assert(headerSpacing >= 0.0, 'headerSpacing must not be negative'),
       assert(footerSpacing >= 0.0, 'footerSpacing must not be negative');

  /// Deriva um [TrTileGroupStyle] a partir de [theme].
  factory TrTileGroupStyle.inherit(TrTheme theme) {
    final colors = theme.colors;
    return TrTileGroupStyle(
      backgroundColor: colors.surface,
      borderColor: colors.outlineVariant,
      errorBorderColor: colors.error,
      borderWidth: theme.borderWidth,
      borderRadius: theme.borderRadius.md,
      padding: EdgeInsets.zero,
      dividerStyle: TrDividerStyle.inherit(
        theme,
      ).copyWith(padding: EdgeInsets.zero),
      labelTextStyle: theme.typography.labelMedium.copyWith(
        color: colors.onSurface,
        fontWeight: FontWeight.w600,
      ),
      descriptionTextStyle: theme.typography.bodySmall.copyWith(
        color: colors.onSurfaceVariant,
      ),
      errorTextStyle: theme.typography.bodySmall.copyWith(color: colors.error),
    );
  }

  /// Cor de fundo do contêiner agrupado.
  final Color backgroundColor;

  /// Cor do traço da borda do contêiner agrupado.
  final Color borderColor;

  /// Cor do traço da borda quando [TrTileGroup.error] é fornecido.
  final Color errorBorderColor;

  /// Espessura do traço da borda em pixels lógicos.
  final double borderWidth;

  /// Raio externo dos cantos do contêiner agrupado.
  final BorderRadiusGeometry borderRadius;

  /// Preenchimento interno ao redor da lista de tiles.
  final EdgeInsetsGeometry padding;

  /// Estilo aplicado aos `N - 1` [TrDivider]s inseridos entre os tiles.
  final TrDividerStyle dividerStyle;

  /// Estilo de texto aplicado a [TrTileGroup.label].
  final TextStyle labelTextStyle;

  /// Estilo de texto aplicado a [TrTileGroup.description].
  final TextStyle descriptionTextStyle;

  /// Estilo de texto aplicado a [TrTileGroup.error].
  final TextStyle errorTextStyle;

  /// Espaçamento vertical entre [TrTileGroup.label] e o contêiner do grupo.
  final double headerSpacing;

  /// Espaçamento vertical entre o contêiner do grupo e [TrTileGroup.description] /
  /// [TrTileGroup.error].
  final double footerSpacing;

  /// Retorna uma cópia deste estilo com os campos fornecidos substituídos.
  TrTileGroupStyle copyWith({
    Color? backgroundColor,
    Color? borderColor,
    Color? errorBorderColor,
    double? borderWidth,
    BorderRadiusGeometry? borderRadius,
    EdgeInsetsGeometry? padding,
    TrDividerStyle? dividerStyle,
    TextStyle? labelTextStyle,
    TextStyle? descriptionTextStyle,
    TextStyle? errorTextStyle,
    double? headerSpacing,
    double? footerSpacing,
  }) {
    return TrTileGroupStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      borderColor: borderColor ?? this.borderColor,
      errorBorderColor: errorBorderColor ?? this.errorBorderColor,
      borderWidth: borderWidth ?? this.borderWidth,
      borderRadius: borderRadius ?? this.borderRadius,
      padding: padding ?? this.padding,
      dividerStyle: dividerStyle ?? this.dividerStyle,
      labelTextStyle: labelTextStyle ?? this.labelTextStyle,
      descriptionTextStyle: descriptionTextStyle ?? this.descriptionTextStyle,
      errorTextStyle: errorTextStyle ?? this.errorTextStyle,
      headerSpacing: headerSpacing ?? this.headerSpacing,
      footerSpacing: footerSpacing ?? this.footerSpacing,
    );
  }

  /// Interpola linearmente entre duas instâncias de [TrTileGroupStyle].
  static TrTileGroupStyle lerp(
    TrTileGroupStyle a,
    TrTileGroupStyle b,
    double t,
  ) {
    return TrTileGroupStyle(
      backgroundColor:
          Color.lerp(a.backgroundColor, b.backgroundColor, t) ??
          a.backgroundColor,
      borderColor: Color.lerp(a.borderColor, b.borderColor, t) ?? a.borderColor,
      errorBorderColor:
          Color.lerp(a.errorBorderColor, b.errorBorderColor, t) ??
          a.errorBorderColor,
      borderWidth: lerpDouble(a.borderWidth, b.borderWidth, t) ?? a.borderWidth,
      borderRadius:
          BorderRadiusGeometry.lerp(a.borderRadius, b.borderRadius, t) ??
          a.borderRadius,
      padding: EdgeInsetsGeometry.lerp(a.padding, b.padding, t) ?? a.padding,
      dividerStyle: TrDividerStyle.lerp(a.dividerStyle, b.dividerStyle, t),
      labelTextStyle:
          TextStyle.lerp(a.labelTextStyle, b.labelTextStyle, t) ??
          a.labelTextStyle,
      descriptionTextStyle:
          TextStyle.lerp(a.descriptionTextStyle, b.descriptionTextStyle, t) ??
          a.descriptionTextStyle,
      errorTextStyle:
          TextStyle.lerp(a.errorTextStyle, b.errorTextStyle, t) ??
          a.errorTextStyle,
      headerSpacing:
          lerpDouble(a.headerSpacing, b.headerSpacing, t) ?? a.headerSpacing,
      footerSpacing:
          lerpDouble(a.footerSpacing, b.footerSpacing, t) ?? a.footerSpacing,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrTileGroupStyle &&
            other.backgroundColor == backgroundColor &&
            other.borderColor == borderColor &&
            other.errorBorderColor == errorBorderColor &&
            other.borderWidth == borderWidth &&
            other.borderRadius == borderRadius &&
            other.padding == padding &&
            other.dividerStyle == dividerStyle &&
            other.labelTextStyle == labelTextStyle &&
            other.descriptionTextStyle == descriptionTextStyle &&
            other.errorTextStyle == errorTextStyle &&
            other.headerSpacing == headerSpacing &&
            other.footerSpacing == footerSpacing);
  }

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    borderColor,
    errorBorderColor,
    borderWidth,
    borderRadius,
    padding,
    dividerStyle,
    labelTextStyle,
    descriptionTextStyle,
    errorTextStyle,
    headerSpacing,
    footerSpacing,
  );
}
