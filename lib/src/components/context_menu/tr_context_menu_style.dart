import 'dart:ui' show lerpDouble;

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/item_group/item_group.dart';
import 'package:trama_ui/src/components/popover/tr_popover_style.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Configuração visual para [TrContextMenu].
@immutable
final class TrContextMenuStyle {
  /// Cria um [TrContextMenuStyle].
  const TrContextMenuStyle({
    required this.popoverStyle,
    required this.itemGroupStyle,
    this.minWidth = 200.0,
    this.maxWidth = 320.0,
    this.maxHeight,
    this.groupSpacing = 8.0,
  }) : assert(minWidth >= 0.0, 'minWidth must not be negative'),
       assert(maxWidth >= minWidth, 'maxWidth must be >= minWidth'),
       assert(
         maxHeight == null || maxHeight > 0.0,
         'maxHeight must be strictly positive when specified',
       ),
       assert(groupSpacing >= 0.0, 'groupSpacing must not be negative');

  /// Deriva um [TrContextMenuStyle] a partir de [theme].
  factory TrContextMenuStyle.inherit(TrTheme theme) {
    return TrContextMenuStyle(
      popoverStyle: TrPopoverStyle.inherit(theme).copyWith(
        padding: EdgeInsets.all(theme.spacing.xs),
        minWidth: 200.0,
        maxWidth: 320.0,
        offset: Offset.zero,
      ),
      itemGroupStyle: TrItemGroupStyle.inherit(theme),
      minWidth: 200.0,
      maxWidth: 320.0,
      groupSpacing: theme.spacing.xs,
    );
  }

  /// Estilo de superfície aplicado ao contêiner do menu de contexto.
  final TrPopoverStyle popoverStyle;

  /// Estilo padrão para itens de menu agrupados.
  final TrItemGroupStyle itemGroupStyle;

  /// Largura mínima do contêiner do menu de contexto.
  final double minWidth;

  /// Largura máxima do contêiner do menu de contexto.
  final double maxWidth;

  /// Altura máxima opcional que habilita rolagem vertical dentro do menu.
  final double? maxHeight;

  /// Espaçamento vertical entre múltiplos grupos de menu.
  final double groupSpacing;

  /// Retorna uma cópia deste estilo com os campos informados substituídos.
  TrContextMenuStyle copyWith({
    TrPopoverStyle? popoverStyle,
    TrItemGroupStyle? itemGroupStyle,
    double? minWidth,
    double? maxWidth,
    double? maxHeight,
    double? groupSpacing,
  }) {
    return TrContextMenuStyle(
      popoverStyle: popoverStyle ?? this.popoverStyle,
      itemGroupStyle: itemGroupStyle ?? this.itemGroupStyle,
      minWidth: minWidth ?? this.minWidth,
      maxWidth: maxWidth ?? this.maxWidth,
      maxHeight: maxHeight ?? this.maxHeight,
      groupSpacing: groupSpacing ?? this.groupSpacing,
    );
  }

  /// Interpola linearmente entre duas instâncias de [TrContextMenuStyle].
  static TrContextMenuStyle lerp(
    TrContextMenuStyle a,
    TrContextMenuStyle b,
    double t,
  ) {
    return TrContextMenuStyle(
      popoverStyle: TrPopoverStyle.lerp(a.popoverStyle, b.popoverStyle, t),
      itemGroupStyle: TrItemGroupStyle.lerp(
        a.itemGroupStyle,
        b.itemGroupStyle,
        t,
      ),
      minWidth: lerpDouble(a.minWidth, b.minWidth, t) ?? a.minWidth,
      maxWidth: lerpDouble(a.maxWidth, b.maxWidth, t) ?? a.maxWidth,
      maxHeight: lerpDouble(a.maxHeight, b.maxHeight, t),
      groupSpacing:
          lerpDouble(a.groupSpacing, b.groupSpacing, t) ?? a.groupSpacing,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrContextMenuStyle &&
            other.popoverStyle == popoverStyle &&
            other.itemGroupStyle == itemGroupStyle &&
            other.minWidth == minWidth &&
            other.maxWidth == maxWidth &&
            other.maxHeight == maxHeight &&
            other.groupSpacing == groupSpacing);
  }

  @override
  int get hashCode => Object.hash(
    popoverStyle,
    itemGroupStyle,
    minWidth,
    maxWidth,
    maxHeight,
    groupSpacing,
  );
}
