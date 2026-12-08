import 'dart:ui' show lerpDouble;

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/_internal/internal.dart';
import 'package:trama_ui/src/components/tappable/tappable.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Configuração visual e de estado para [TrTile].
@immutable
final class TrTileStyle {
  /// Cria um [TrTileStyle].
  const TrTileStyle({
    required this.backgroundColor,
    required this.hoverColor,
    required this.pressedColor,
    required this.selectedColor,
    required this.disabledColor,
    required this.foregroundColor,
    required this.selectedForegroundColor,
    required this.disabledForegroundColor,
    required this.borderColor,
    required this.selectedBorderColor,
    required this.disabledBorderColor,
    required this.titleTextStyle,
    required this.subtitleTextStyle,
    required this.detailsTextStyle,
    required this.padding,
    required this.borderRadius,
    required this.tappableStyle,
    this.borderWidth = 1.0,
    this.prefixSpacing = 12.0,
    this.suffixSpacing = 12.0,
    this.subtitleSpacing = 2.0,
    this.iconSize = 18.0,
    this.minHeight = 48.0,
  }) : assert(borderWidth >= 0.0, 'borderWidth must not be negative'),
       assert(prefixSpacing >= 0.0, 'prefixSpacing must not be negative'),
       assert(suffixSpacing >= 0.0, 'suffixSpacing must not be negative'),
       assert(subtitleSpacing >= 0.0, 'subtitleSpacing must not be negative'),
       assert(iconSize >= 0.0, 'iconSize must not be negative'),
       assert(minHeight >= 0.0, 'minHeight must not be negative');

  /// Deriva um [TrTileStyle] a partir de [theme].
  factory TrTileStyle.inherit(TrTheme theme) {
    final colors = theme.colors;
    return TrTileStyle(
      backgroundColor: colors.surface,
      hoverColor: colors.surfaceVariant,
      pressedColor: colors.surfaceContainerHighest,
      selectedColor: colors.primaryContainer,
      disabledColor: colors.surface,
      foregroundColor: colors.onSurface,
      selectedForegroundColor: colors.onPrimaryContainer,
      disabledForegroundColor: colors.disabled,
      borderColor: colors.outlineVariant,
      selectedBorderColor: colors.primary,
      disabledBorderColor: colors.outlineVariant,
      borderWidth: theme.borderWidth,
      titleTextStyle: theme.typography.bodyMedium.copyWith(
        color: colors.onSurface,
        fontWeight: FontWeight.w500,
      ),
      subtitleTextStyle: theme.typography.bodySmall.copyWith(
        color: colors.onSurfaceVariant,
      ),
      detailsTextStyle: theme.typography.bodySmall.copyWith(
        color: colors.onSurfaceVariant,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: theme.spacing.md,
        vertical: theme.spacing.sm,
      ),
      borderRadius: theme.borderRadius.md,
      tappableStyle: TrTappableStyle.inherit(theme),
      prefixSpacing: theme.spacing.sm,
      suffixSpacing: theme.spacing.sm,
    );
  }

  /// Cor de fundo padrão em repouso.
  final Color backgroundColor;

  /// Cor de fundo quando o ponteiro passa sobre um tile interativo.
  final Color hoverColor;

  /// Cor de fundo enquanto o ponteiro ou tecla está pressionado.
  final Color pressedColor;

  /// Cor de fundo quando [TrTile.selected] é `true`.
  final Color selectedColor;

  /// Cor de fundo quando [TrTile.enabled] é `false`.
  final Color disabledColor;

  /// Cor de primeiro plano padrão para título e ícones.
  final Color foregroundColor;

  /// Cor de primeiro plano quando [TrTile.selected] é `true`.
  final Color selectedForegroundColor;

  /// Cor de primeiro plano quando [TrTile.enabled] é `false`.
  final Color disabledForegroundColor;

  /// Cor da borda para tiles isolados no estado de repouso.
  final Color borderColor;

  /// Cor da borda quando [TrTile.selected] é `true`.
  final Color selectedBorderColor;

  /// Cor da borda quando [TrTile.enabled] é `false`.
  final Color disabledBorderColor;

  /// Espessura do traço da borda em pixels lógicos para tiles isolados.
  final double borderWidth;

  /// Estilo de texto aplicado a [TrTile.title].
  final TextStyle titleTextStyle;

  /// Estilo de texto aplicado a [TrTile.subtitle].
  final TextStyle subtitleTextStyle;

  /// Estilo de texto aplicado a [TrTile.details].
  final TextStyle detailsTextStyle;

  /// Preenchimento interno ao redor dos slots do tile.
  final EdgeInsetsGeometry padding;

  /// Raio dos cantos aplicado à superfície do tile isolado e ao contorno de foco.
  final BorderRadiusGeometry borderRadius;

  /// Configuração de interação encaminhada para [TrTappable].
  final TrTappableStyle tappableStyle;

  /// Espaçamento horizontal entre [TrTile.prefix] e a coluna de título.
  final double prefixSpacing;

  /// Espaçamento horizontal entre a coluna de título, [TrTile.details] e [TrTile.suffix].
  final double suffixSpacing;

  /// Espaçamento vertical entre [TrTile.title] e [TrTile.subtitle].
  final double subtitleSpacing;

  /// Tamanho do ícone aplicado a [TrTile.prefix] e [TrTile.suffix] via [IconTheme].
  final double iconSize;

  /// Altura mínima da linha interativa.
  final double minHeight;

  /// Resolve a cor de fundo para [states].
  Color resolveBackgroundColor(Set<WidgetState> states) {
    return resolveTrWidgetState<Color>(
      states: states,
      defaultValue: backgroundColor,
      disabled: disabledColor,
      pressed: pressedColor,
      hovered: hoverColor,
      selected: selectedColor,
    );
  }

  /// Resolve a cor de primeiro plano para [states].
  Color resolveForegroundColor(Set<WidgetState> states) {
    return resolveTrWidgetState<Color>(
      states: states,
      defaultValue: foregroundColor,
      disabled: disabledForegroundColor,
      selected: selectedForegroundColor,
    );
  }

  /// Resolve a cor da borda para [states].
  Color resolveBorderColor(Set<WidgetState> states) {
    return resolveTrWidgetState<Color>(
      states: states,
      defaultValue: borderColor,
      disabled: disabledBorderColor,
      selected: selectedBorderColor,
    );
  }

  /// Retorna uma cópia deste estilo com os campos fornecidos substituídos.
  TrTileStyle copyWith({
    Color? backgroundColor,
    Color? hoverColor,
    Color? pressedColor,
    Color? selectedColor,
    Color? disabledColor,
    Color? foregroundColor,
    Color? selectedForegroundColor,
    Color? disabledForegroundColor,
    Color? borderColor,
    Color? selectedBorderColor,
    Color? disabledBorderColor,
    double? borderWidth,
    TextStyle? titleTextStyle,
    TextStyle? subtitleTextStyle,
    TextStyle? detailsTextStyle,
    EdgeInsetsGeometry? padding,
    BorderRadiusGeometry? borderRadius,
    TrTappableStyle? tappableStyle,
    double? prefixSpacing,
    double? suffixSpacing,
    double? subtitleSpacing,
    double? iconSize,
    double? minHeight,
  }) {
    return TrTileStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      hoverColor: hoverColor ?? this.hoverColor,
      pressedColor: pressedColor ?? this.pressedColor,
      selectedColor: selectedColor ?? this.selectedColor,
      disabledColor: disabledColor ?? this.disabledColor,
      foregroundColor: foregroundColor ?? this.foregroundColor,
      selectedForegroundColor:
          selectedForegroundColor ?? this.selectedForegroundColor,
      disabledForegroundColor:
          disabledForegroundColor ?? this.disabledForegroundColor,
      borderColor: borderColor ?? this.borderColor,
      selectedBorderColor: selectedBorderColor ?? this.selectedBorderColor,
      disabledBorderColor: disabledBorderColor ?? this.disabledBorderColor,
      borderWidth: borderWidth ?? this.borderWidth,
      titleTextStyle: titleTextStyle ?? this.titleTextStyle,
      subtitleTextStyle: subtitleTextStyle ?? this.subtitleTextStyle,
      detailsTextStyle: detailsTextStyle ?? this.detailsTextStyle,
      padding: padding ?? this.padding,
      borderRadius: borderRadius ?? this.borderRadius,
      tappableStyle: tappableStyle ?? this.tappableStyle,
      prefixSpacing: prefixSpacing ?? this.prefixSpacing,
      suffixSpacing: suffixSpacing ?? this.suffixSpacing,
      subtitleSpacing: subtitleSpacing ?? this.subtitleSpacing,
      iconSize: iconSize ?? this.iconSize,
      minHeight: minHeight ?? this.minHeight,
    );
  }

  /// Interpola linearmente entre duas instâncias de [TrTileStyle].
  static TrTileStyle lerp(TrTileStyle a, TrTileStyle b, double t) {
    return TrTileStyle(
      backgroundColor:
          Color.lerp(a.backgroundColor, b.backgroundColor, t) ??
          a.backgroundColor,
      hoverColor: Color.lerp(a.hoverColor, b.hoverColor, t) ?? a.hoverColor,
      pressedColor:
          Color.lerp(a.pressedColor, b.pressedColor, t) ?? a.pressedColor,
      selectedColor:
          Color.lerp(a.selectedColor, b.selectedColor, t) ?? a.selectedColor,
      disabledColor:
          Color.lerp(a.disabledColor, b.disabledColor, t) ?? a.disabledColor,
      foregroundColor:
          Color.lerp(a.foregroundColor, b.foregroundColor, t) ??
          a.foregroundColor,
      selectedForegroundColor:
          Color.lerp(a.selectedForegroundColor, b.selectedForegroundColor, t) ??
          a.selectedForegroundColor,
      disabledForegroundColor:
          Color.lerp(a.disabledForegroundColor, b.disabledForegroundColor, t) ??
          a.disabledForegroundColor,
      borderColor: Color.lerp(a.borderColor, b.borderColor, t) ?? a.borderColor,
      selectedBorderColor:
          Color.lerp(a.selectedBorderColor, b.selectedBorderColor, t) ??
          a.selectedBorderColor,
      disabledBorderColor:
          Color.lerp(a.disabledBorderColor, b.disabledBorderColor, t) ??
          a.disabledBorderColor,
      borderWidth: lerpDouble(a.borderWidth, b.borderWidth, t) ?? a.borderWidth,
      titleTextStyle:
          TextStyle.lerp(a.titleTextStyle, b.titleTextStyle, t) ??
          a.titleTextStyle,
      subtitleTextStyle:
          TextStyle.lerp(a.subtitleTextStyle, b.subtitleTextStyle, t) ??
          a.subtitleTextStyle,
      detailsTextStyle:
          TextStyle.lerp(a.detailsTextStyle, b.detailsTextStyle, t) ??
          a.detailsTextStyle,
      padding: EdgeInsetsGeometry.lerp(a.padding, b.padding, t) ?? a.padding,
      borderRadius:
          BorderRadiusGeometry.lerp(a.borderRadius, b.borderRadius, t) ??
          a.borderRadius,
      tappableStyle: t < 0.5 ? a.tappableStyle : b.tappableStyle,
      prefixSpacing:
          lerpDouble(a.prefixSpacing, b.prefixSpacing, t) ?? a.prefixSpacing,
      suffixSpacing:
          lerpDouble(a.suffixSpacing, b.suffixSpacing, t) ?? a.suffixSpacing,
      subtitleSpacing:
          lerpDouble(a.subtitleSpacing, b.subtitleSpacing, t) ??
          a.subtitleSpacing,
      iconSize: lerpDouble(a.iconSize, b.iconSize, t) ?? a.iconSize,
      minHeight: lerpDouble(a.minHeight, b.minHeight, t) ?? a.minHeight,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrTileStyle &&
            other.backgroundColor == backgroundColor &&
            other.hoverColor == hoverColor &&
            other.pressedColor == pressedColor &&
            other.selectedColor == selectedColor &&
            other.disabledColor == disabledColor &&
            other.foregroundColor == foregroundColor &&
            other.selectedForegroundColor == selectedForegroundColor &&
            other.disabledForegroundColor == disabledForegroundColor &&
            other.borderColor == borderColor &&
            other.selectedBorderColor == selectedBorderColor &&
            other.disabledBorderColor == disabledBorderColor &&
            other.borderWidth == borderWidth &&
            other.titleTextStyle == titleTextStyle &&
            other.subtitleTextStyle == subtitleTextStyle &&
            other.detailsTextStyle == detailsTextStyle &&
            other.padding == padding &&
            other.borderRadius == borderRadius &&
            other.tappableStyle == tappableStyle &&
            other.prefixSpacing == prefixSpacing &&
            other.suffixSpacing == suffixSpacing &&
            other.subtitleSpacing == subtitleSpacing &&
            other.iconSize == iconSize &&
            other.minHeight == minHeight);
  }

  @override
  int get hashCode => Object.hashAll(<Object?>[
    backgroundColor,
    hoverColor,
    pressedColor,
    selectedColor,
    disabledColor,
    foregroundColor,
    selectedForegroundColor,
    disabledForegroundColor,
    borderColor,
    selectedBorderColor,
    disabledBorderColor,
    borderWidth,
    titleTextStyle,
    subtitleTextStyle,
    detailsTextStyle,
    padding,
    borderRadius,
    tappableStyle,
    prefixSpacing,
    suffixSpacing,
    subtitleSpacing,
    iconSize,
    minHeight,
  ]);
}
