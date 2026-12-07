import 'dart:ui' show lerpDouble;

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/item/item.dart';
import 'package:trama_ui/src/components/item_group/item_group.dart';
import 'package:trama_ui/src/components/popover_menu/popover_menu.dart';
import 'package:trama_ui/src/components/tile/tile.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Configuração de estilização visual para [TrSelectMenuTile].
@immutable
final class TrSelectMenuTileStyle {
  /// Cria um [TrSelectMenuTileStyle].
  const TrSelectMenuTileStyle({
    required this.tileStyle,
    required this.popoverMenuStyle,
    required this.itemStyle,
    required this.itemGroupStyle,
    required this.chevronColor,
    required this.disabledChevronColor,
    required this.checkIconColor,
    this.chevronSize = 16.0,
    this.checkIconSize = 16.0,
  }) : assert(chevronSize >= 0.0, 'chevronSize must not be negative'),
       assert(checkIconSize >= 0.0, 'checkIconSize must not be negative');

  /// Deriva um [TrSelectMenuTileStyle] a partir de [theme].
  factory TrSelectMenuTileStyle.inherit(TrTheme theme) {
    final colors = theme.colors;
    return TrSelectMenuTileStyle(
      tileStyle: TrTileStyle.inherit(theme),
      popoverMenuStyle: TrPopoverMenuStyle.inherit(theme),
      itemStyle: TrItemStyle.inherit(theme),
      itemGroupStyle: TrItemGroupStyle.inherit(theme),
      chevronColor: colors.onSurfaceVariant,
      disabledChevronColor: colors.disabled,
      checkIconColor: colors.primary,
    );
  }

  /// Estilo encaminhado para o [TrTile] gatilho.
  final TrTileStyle tileStyle;

  /// Estilo encaminhado para [TrPopoverMenu].
  final TrPopoverMenuStyle popoverMenuStyle;

  /// Estilo encaminhado para cada opção [TrItem] dentro do menu popover.
  final TrItemStyle itemStyle;

  /// Estilo encaminhado para o [TrItemGroup] que envolve as opções dentro do menu.
  final TrItemGroupStyle itemGroupStyle;

  /// Cor do ícone chevron final padrão quando habilitado.
  final Color chevronColor;

  /// Cor do ícone chevron final padrão quando desabilitado.
  final Color disabledChevronColor;

  /// Cor do ícone de marcação na opção de menu atualmente selecionada.
  final Color checkIconColor;

  /// Tamanho do ícone chevron final padrão.
  final double chevronSize;

  /// Tamanho do ícone de marcação na opção de menu atualmente selecionada.
  final double checkIconSize;

  /// Retorna uma cópia deste estilo com os campos fornecidos substituídos.
  TrSelectMenuTileStyle copyWith({
    TrTileStyle? tileStyle,
    TrPopoverMenuStyle? popoverMenuStyle,
    TrItemStyle? itemStyle,
    TrItemGroupStyle? itemGroupStyle,
    Color? chevronColor,
    Color? disabledChevronColor,
    Color? checkIconColor,
    double? chevronSize,
    double? checkIconSize,
  }) {
    return TrSelectMenuTileStyle(
      tileStyle: tileStyle ?? this.tileStyle,
      popoverMenuStyle: popoverMenuStyle ?? this.popoverMenuStyle,
      itemStyle: itemStyle ?? this.itemStyle,
      itemGroupStyle: itemGroupStyle ?? this.itemGroupStyle,
      chevronColor: chevronColor ?? this.chevronColor,
      disabledChevronColor: disabledChevronColor ?? this.disabledChevronColor,
      checkIconColor: checkIconColor ?? this.checkIconColor,
      chevronSize: chevronSize ?? this.chevronSize,
      checkIconSize: checkIconSize ?? this.checkIconSize,
    );
  }

  /// Interpola linearmente entre duas instâncias de [TrSelectMenuTileStyle].
  static TrSelectMenuTileStyle lerp(
    TrSelectMenuTileStyle a,
    TrSelectMenuTileStyle b,
    double t,
  ) {
    return TrSelectMenuTileStyle(
      tileStyle: TrTileStyle.lerp(a.tileStyle, b.tileStyle, t),
      popoverMenuStyle: TrPopoverMenuStyle.lerp(
        a.popoverMenuStyle,
        b.popoverMenuStyle,
        t,
      ),
      itemStyle: TrItemStyle.lerp(a.itemStyle, b.itemStyle, t),
      itemGroupStyle: TrItemGroupStyle.lerp(
        a.itemGroupStyle,
        b.itemGroupStyle,
        t,
      ),
      chevronColor:
          Color.lerp(a.chevronColor, b.chevronColor, t) ?? a.chevronColor,
      disabledChevronColor:
          Color.lerp(a.disabledChevronColor, b.disabledChevronColor, t) ??
          a.disabledChevronColor,
      checkIconColor:
          Color.lerp(a.checkIconColor, b.checkIconColor, t) ?? a.checkIconColor,
      chevronSize: lerpDouble(a.chevronSize, b.chevronSize, t) ?? a.chevronSize,
      checkIconSize:
          lerpDouble(a.checkIconSize, b.checkIconSize, t) ?? a.checkIconSize,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrSelectMenuTileStyle &&
            other.tileStyle == tileStyle &&
            other.popoverMenuStyle == popoverMenuStyle &&
            other.itemStyle == itemStyle &&
            other.itemGroupStyle == itemGroupStyle &&
            other.chevronColor == chevronColor &&
            other.disabledChevronColor == disabledChevronColor &&
            other.checkIconColor == checkIconColor &&
            other.chevronSize == chevronSize &&
            other.checkIconSize == checkIconSize);
  }

  @override
  int get hashCode => Object.hash(
    tileStyle,
    popoverMenuStyle,
    itemStyle,
    itemGroupStyle,
    chevronColor,
    disabledChevronColor,
    checkIconColor,
    chevronSize,
    checkIconSize,
  );
}
