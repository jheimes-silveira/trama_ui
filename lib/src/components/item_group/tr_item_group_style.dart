import 'dart:ui' show lerpDouble;

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/divider/divider.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Configuração de estilização visual para [TrItemGroup].
@immutable
final class TrItemGroupStyle {
  /// Cria um [TrItemGroupStyle].
  const TrItemGroupStyle({
    required this.backgroundColor,
    required this.borderColor,
    required this.borderRadius,
    required this.padding,
    required this.dividerStyle,
    required this.labelTextStyle,
    required this.descriptionTextStyle,
    this.borderWidth = 1.0,
    this.headerSpacing = 6.0,
    this.footerSpacing = 6.0,
  }) : assert(borderWidth >= 0.0, 'borderWidth must not be negative'),
       assert(headerSpacing >= 0.0, 'headerSpacing must not be negative'),
       assert(footerSpacing >= 0.0, 'footerSpacing must not be negative');

  /// Deriva um [TrItemGroupStyle] a partir de [theme].
  factory TrItemGroupStyle.inherit(TrTheme theme) {
    final colors = theme.colors;
    return TrItemGroupStyle(
      backgroundColor: colors.surface,
      borderColor: colors.outlineVariant,
      borderWidth: theme.borderWidth,
      borderRadius: theme.borderRadius.md,
      padding: EdgeInsets.zero,
      dividerStyle: TrDividerStyle.inherit(theme).copyWith(
        padding: EdgeInsets.zero,
      ),
      labelTextStyle: theme.typography.labelMedium.copyWith(
        color: colors.onSurface,
        fontWeight: FontWeight.w600,
      ),
      descriptionTextStyle: theme.typography.bodySmall.copyWith(
        color: colors.onSurfaceVariant,
      ),
    );
  }

  /// Cor de fundo do contêiner agrupado.
  final Color backgroundColor;

  /// Cor da borda do contêiner agrupado.
  final Color borderColor;

  /// Espessura da borda em pixels lógicos.
  final double borderWidth;

  /// Raio de canto externo do contêiner agrupado.
  final BorderRadiusGeometry borderRadius;

  /// Espaçamento interno ao redor da lista de itens.
  final EdgeInsetsGeometry padding;

  /// Estilo aplicado aos `N - 1` [TrDivider]s inseridos entre os itens.
  final TrDividerStyle dividerStyle;

  /// Estilo de texto aplicado a [TrItemGroup.label].
  final TextStyle labelTextStyle;

  /// Estilo de texto aplicado a [TrItemGroup.description].
  final TextStyle descriptionTextStyle;

  /// Espaço vertical entre [TrItemGroup.label] e o contêiner do grupo.
  final double headerSpacing;

  /// Espaço vertical entre o contêiner do grupo e [TrItemGroup.description].
  final double footerSpacing;

  /// Retorna uma cópia deste estilo com os campos informados substituídos.
  TrItemGroupStyle copyWith({
    Color? backgroundColor,
    Color? borderColor,
    double? borderWidth,
    BorderRadiusGeometry? borderRadius,
    EdgeInsetsGeometry? padding,
    TrDividerStyle? dividerStyle,
    TextStyle? labelTextStyle,
    TextStyle? descriptionTextStyle,
    double? headerSpacing,
    double? footerSpacing,
  }) {
    return TrItemGroupStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      borderColor: borderColor ?? this.borderColor,
      borderWidth: borderWidth ?? this.borderWidth,
      borderRadius: borderRadius ?? this.borderRadius,
      padding: padding ?? this.padding,
      dividerStyle: dividerStyle ?? this.dividerStyle,
      labelTextStyle: labelTextStyle ?? this.labelTextStyle,
      descriptionTextStyle: descriptionTextStyle ?? this.descriptionTextStyle,
      headerSpacing: headerSpacing ?? this.headerSpacing,
      footerSpacing: footerSpacing ?? this.footerSpacing,
    );
  }

  /// Interpola linearmente entre duas instâncias de [TrItemGroupStyle].
  static TrItemGroupStyle lerp(
    TrItemGroupStyle a,
    TrItemGroupStyle b,
    double t,
  ) {
    return TrItemGroupStyle(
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
      dividerStyle: TrDividerStyle.lerp(a.dividerStyle, b.dividerStyle, t),
      labelTextStyle:
          TextStyle.lerp(a.labelTextStyle, b.labelTextStyle, t) ??
          a.labelTextStyle,
      descriptionTextStyle:
          TextStyle.lerp(a.descriptionTextStyle, b.descriptionTextStyle, t) ??
          a.descriptionTextStyle,
      headerSpacing:
          lerpDouble(a.headerSpacing, b.headerSpacing, t) ?? a.headerSpacing,
      footerSpacing:
          lerpDouble(a.footerSpacing, b.footerSpacing, t) ?? a.footerSpacing,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrItemGroupStyle &&
            other.backgroundColor == backgroundColor &&
            other.borderColor == borderColor &&
            other.borderWidth == borderWidth &&
            other.borderRadius == borderRadius &&
            other.padding == padding &&
            other.dividerStyle == dividerStyle &&
            other.labelTextStyle == labelTextStyle &&
            other.descriptionTextStyle == descriptionTextStyle &&
            other.headerSpacing == headerSpacing &&
            other.footerSpacing == footerSpacing);
  }

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    borderColor,
    borderWidth,
    borderRadius,
    padding,
    dividerStyle,
    labelTextStyle,
    descriptionTextStyle,
    headerSpacing,
    footerSpacing,
  );
}
