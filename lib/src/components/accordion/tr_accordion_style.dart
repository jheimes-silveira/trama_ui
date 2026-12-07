import 'dart:ui' show lerpDouble;

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/collapsible/collapsible.dart';
import 'package:trama_ui/src/components/divider/divider.dart';
import 'package:trama_ui/src/components/tappable/tappable.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Configuração visual e de animação para [TrAccordion].
@immutable
final class TrAccordionStyle {
  /// Cria um [TrAccordionStyle].
  const TrAccordionStyle({
    required this.titleTextStyle,
    required this.expandedTitleTextStyle,
    required this.disabledTitleTextStyle,
    required this.contentTextStyle,
    required this.iconColor,
    required this.disabledIconColor,
    required this.titlePadding,
    required this.contentPadding,
    required this.borderRadius,
    required this.dividerStyle,
    required this.collapsibleStyle,
    required this.tappableStyle,
    this.iconSize = 18.0,
    this.titleSpacing = 12.0,
    this.showDividers = true,
  }) : assert(iconSize >= 0.0, 'iconSize must not be negative'),
       assert(titleSpacing >= 0.0, 'titleSpacing must not be negative');

  /// Deriva um [TrAccordionStyle] a partir de [theme].
  factory TrAccordionStyle.inherit(TrTheme theme) {
    final colors = theme.colors;
    return TrAccordionStyle(
      titleTextStyle: theme.typography.titleSmall.copyWith(
        color: colors.onSurface,
      ),
      expandedTitleTextStyle: theme.typography.titleSmall.copyWith(
        color: colors.primary,
      ),
      disabledTitleTextStyle: theme.typography.titleSmall.copyWith(
        color: colors.disabled,
      ),
      contentTextStyle: theme.typography.bodyMedium.copyWith(
        color: colors.onSurfaceVariant,
      ),
      iconColor: colors.onSurfaceVariant,
      disabledIconColor: colors.disabled,
      titlePadding: EdgeInsets.symmetric(
        horizontal: theme.spacing.xs,
        vertical: theme.spacing.md,
      ),
      contentPadding: EdgeInsets.only(
        left: theme.spacing.xs,
        right: theme.spacing.xs,
        bottom: theme.spacing.md,
      ),
      borderRadius: theme.borderRadius.sm,
      dividerStyle: TrDividerStyle.inherit(theme).copyWith(
        padding: EdgeInsets.zero,
      ),
      collapsibleStyle: TrCollapsibleStyle.inherit(theme),
      tappableStyle: TrTappableStyle.inherit(theme),
    );
  }

  /// Estilo de texto aplicado aos títulos de itens recolhidos.
  final TextStyle titleTextStyle;

  /// Estilo de texto aplicado aos títulos de itens expandidos.
  final TextStyle expandedTitleTextStyle;

  /// Estilo de texto aplicado aos títulos de itens desabilitados.
  final TextStyle disabledTitleTextStyle;

  /// Estilo de texto aplicado ao conteúdo do corpo dos itens expandidos.
  final TextStyle contentTextStyle;

  /// Cor do ícone indicador de expansão quando habilitado.
  final Color iconColor;

  /// Cor do ícone indicador de expansão quando desabilitado.
  final Color disabledIconColor;

  /// Preenchimento interno de cada cabeçalho clicável do acordeão.
  final EdgeInsetsGeometry titlePadding;

  /// Preenchimento ao redor de cada painel de corpo expandido.
  final EdgeInsetsGeometry contentPadding;

  /// Raio de borda aplicado ao destaque do cabeçalho e ao anel de foco.
  final BorderRadiusGeometry borderRadius;

  /// Estilo aplicado aos divisores que separam os itens do acordeão.
  final TrDividerStyle dividerStyle;

  /// Configuração de animação e recorte repassada para [TrCollapsible].
  final TrCollapsibleStyle collapsibleStyle;

  /// Configuração de estado de interação repassada para [TrTappable].
  final TrTappableStyle tappableStyle;

  /// Tamanho do ícone indicador de expansão.
  final double iconSize;

  /// Espaçamento horizontal entre o título do item e o ícone indicador de expansão.
  final double titleSpacing;

  /// Se divisores horizontais são renderizados entre os itens.
  final bool showDividers;

  /// Retorna uma cópia deste estilo com os campos informados substituídos.
  TrAccordionStyle copyWith({
    TextStyle? titleTextStyle,
    TextStyle? expandedTitleTextStyle,
    TextStyle? disabledTitleTextStyle,
    TextStyle? contentTextStyle,
    Color? iconColor,
    Color? disabledIconColor,
    EdgeInsetsGeometry? titlePadding,
    EdgeInsetsGeometry? contentPadding,
    BorderRadiusGeometry? borderRadius,
    TrDividerStyle? dividerStyle,
    TrCollapsibleStyle? collapsibleStyle,
    TrTappableStyle? tappableStyle,
    double? iconSize,
    double? titleSpacing,
    bool? showDividers,
  }) {
    return TrAccordionStyle(
      titleTextStyle: titleTextStyle ?? this.titleTextStyle,
      expandedTitleTextStyle:
          expandedTitleTextStyle ?? this.expandedTitleTextStyle,
      disabledTitleTextStyle:
          disabledTitleTextStyle ?? this.disabledTitleTextStyle,
      contentTextStyle: contentTextStyle ?? this.contentTextStyle,
      iconColor: iconColor ?? this.iconColor,
      disabledIconColor: disabledIconColor ?? this.disabledIconColor,
      titlePadding: titlePadding ?? this.titlePadding,
      contentPadding: contentPadding ?? this.contentPadding,
      borderRadius: borderRadius ?? this.borderRadius,
      dividerStyle: dividerStyle ?? this.dividerStyle,
      collapsibleStyle: collapsibleStyle ?? this.collapsibleStyle,
      tappableStyle: tappableStyle ?? this.tappableStyle,
      iconSize: iconSize ?? this.iconSize,
      titleSpacing: titleSpacing ?? this.titleSpacing,
      showDividers: showDividers ?? this.showDividers,
    );
  }

  /// Interpola linearmente entre duas instâncias de [TrAccordionStyle].
  static TrAccordionStyle lerp(
    TrAccordionStyle a,
    TrAccordionStyle b,
    double t,
  ) {
    return TrAccordionStyle(
      titleTextStyle:
          TextStyle.lerp(a.titleTextStyle, b.titleTextStyle, t) ??
          a.titleTextStyle,
      expandedTitleTextStyle:
          TextStyle.lerp(
            a.expandedTitleTextStyle,
            b.expandedTitleTextStyle,
            t,
          ) ??
          a.expandedTitleTextStyle,
      disabledTitleTextStyle:
          TextStyle.lerp(
            a.disabledTitleTextStyle,
            b.disabledTitleTextStyle,
            t,
          ) ??
          a.disabledTitleTextStyle,
      contentTextStyle:
          TextStyle.lerp(a.contentTextStyle, b.contentTextStyle, t) ??
          a.contentTextStyle,
      iconColor: Color.lerp(a.iconColor, b.iconColor, t) ?? a.iconColor,
      disabledIconColor:
          Color.lerp(a.disabledIconColor, b.disabledIconColor, t) ??
          a.disabledIconColor,
      titlePadding:
          EdgeInsetsGeometry.lerp(a.titlePadding, b.titlePadding, t) ??
          a.titlePadding,
      contentPadding:
          EdgeInsetsGeometry.lerp(a.contentPadding, b.contentPadding, t) ??
          a.contentPadding,
      borderRadius:
          BorderRadiusGeometry.lerp(a.borderRadius, b.borderRadius, t) ??
          a.borderRadius,
      dividerStyle: TrDividerStyle.lerp(a.dividerStyle, b.dividerStyle, t),
      collapsibleStyle: t < 0.5 ? a.collapsibleStyle : b.collapsibleStyle,
      tappableStyle: t < 0.5 ? a.tappableStyle : b.tappableStyle,
      iconSize: lerpDouble(a.iconSize, b.iconSize, t) ?? a.iconSize,
      titleSpacing:
          lerpDouble(a.titleSpacing, b.titleSpacing, t) ?? a.titleSpacing,
      showDividers: t < 0.5 ? a.showDividers : b.showDividers,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrAccordionStyle &&
            other.titleTextStyle == titleTextStyle &&
            other.expandedTitleTextStyle == expandedTitleTextStyle &&
            other.disabledTitleTextStyle == disabledTitleTextStyle &&
            other.contentTextStyle == contentTextStyle &&
            other.iconColor == iconColor &&
            other.disabledIconColor == disabledIconColor &&
            other.titlePadding == titlePadding &&
            other.contentPadding == contentPadding &&
            other.borderRadius == borderRadius &&
            other.dividerStyle == dividerStyle &&
            other.collapsibleStyle == collapsibleStyle &&
            other.tappableStyle == tappableStyle &&
            other.iconSize == iconSize &&
            other.titleSpacing == titleSpacing &&
            other.showDividers == showDividers);
  }

  @override
  int get hashCode => Object.hash(
    titleTextStyle,
    expandedTitleTextStyle,
    disabledTitleTextStyle,
    contentTextStyle,
    iconColor,
    disabledIconColor,
    titlePadding,
    contentPadding,
    borderRadius,
    dividerStyle,
    collapsibleStyle,
    tappableStyle,
    iconSize,
    titleSpacing,
    showDividers,
  );
}
