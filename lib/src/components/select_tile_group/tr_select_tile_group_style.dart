import 'dart:ui' show lerpDouble;

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/tile/tile.dart';
import 'package:trama_ui/src/components/tile_group/tile_group.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Configuração de estilização visual para [TrSelectTileGroup].
@immutable
final class TrSelectTileGroupStyle {
  /// Cria um [TrSelectTileGroupStyle].
  const TrSelectTileGroupStyle({
    required this.tileGroupStyle,
    required this.tileStyle,
    required this.checkIconColor,
    required this.disabledCheckIconColor,
    this.checkIconSize = 18.0,
  }) : assert(checkIconSize >= 0.0, 'checkIconSize must not be negative');

  /// Deriva um [TrSelectTileGroupStyle] a partir de [theme].
  factory TrSelectTileGroupStyle.inherit(TrTheme theme) {
    final colors = theme.colors;
    return TrSelectTileGroupStyle(
      tileGroupStyle: TrTileGroupStyle.inherit(theme),
      tileStyle: TrTileStyle.inherit(theme),
      checkIconColor: colors.primary,
      disabledCheckIconColor: colors.disabled,
    );
  }

  /// Estilo encaminhado para o [TrTileGroup] subjacente.
  final TrTileGroupStyle tileGroupStyle;

  /// Estilo encaminhado para cada [TrTile] renderizado.
  final TrTileStyle tileStyle;

  /// Cor do ícone de marcação padrão em tiles selecionados habilitados.
  final Color checkIconColor;

  /// Cor do ícone de marcação padrão em tiles selecionados desabilitados.
  final Color disabledCheckIconColor;

  /// Tamanho do ícone de marcação padrão.
  final double checkIconSize;

  /// Retorna uma cópia deste estilo com os campos fornecidos substituídos.
  TrSelectTileGroupStyle copyWith({
    TrTileGroupStyle? tileGroupStyle,
    TrTileStyle? tileStyle,
    Color? checkIconColor,
    Color? disabledCheckIconColor,
    double? checkIconSize,
  }) {
    return TrSelectTileGroupStyle(
      tileGroupStyle: tileGroupStyle ?? this.tileGroupStyle,
      tileStyle: tileStyle ?? this.tileStyle,
      checkIconColor: checkIconColor ?? this.checkIconColor,
      disabledCheckIconColor:
          disabledCheckIconColor ?? this.disabledCheckIconColor,
      checkIconSize: checkIconSize ?? this.checkIconSize,
    );
  }

  /// Interpola linearmente entre duas instâncias de [TrSelectTileGroupStyle].
  static TrSelectTileGroupStyle lerp(
    TrSelectTileGroupStyle a,
    TrSelectTileGroupStyle b,
    double t,
  ) {
    return TrSelectTileGroupStyle(
      tileGroupStyle: TrTileGroupStyle.lerp(
        a.tileGroupStyle,
        b.tileGroupStyle,
        t,
      ),
      tileStyle: TrTileStyle.lerp(a.tileStyle, b.tileStyle, t),
      checkIconColor:
          Color.lerp(a.checkIconColor, b.checkIconColor, t) ?? a.checkIconColor,
      disabledCheckIconColor:
          Color.lerp(a.disabledCheckIconColor, b.disabledCheckIconColor, t) ??
          a.disabledCheckIconColor,
      checkIconSize:
          lerpDouble(a.checkIconSize, b.checkIconSize, t) ?? a.checkIconSize,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrSelectTileGroupStyle &&
            other.tileGroupStyle == tileGroupStyle &&
            other.tileStyle == tileStyle &&
            other.checkIconColor == checkIconColor &&
            other.disabledCheckIconColor == disabledCheckIconColor &&
            other.checkIconSize == checkIconSize);
  }

  @override
  int get hashCode => Object.hash(
    tileGroupStyle,
    tileStyle,
    checkIconColor,
    disabledCheckIconColor,
    checkIconSize,
  );
}
