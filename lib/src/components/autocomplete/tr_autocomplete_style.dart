import 'dart:ui' show lerpDouble;

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/popover/tr_popover_style.dart';
import 'package:trama_ui/src/components/text_field/tr_text_field_style.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Estilização visual para [TrAutocomplete].
@immutable
class TrAutocompleteStyle {
  /// Cria um [TrAutocompleteStyle].
  const TrAutocompleteStyle({
    required this.textFieldStyle,
    required this.popoverStyle,
    required this.popoverMaxHeight,
    required this.optionTextStyle,
    required this.highlightedOptionTextStyle,
    required this.optionBackgroundColor,
    required this.highlightedOptionBackgroundColor,
    required this.optionPadding,
    required this.emptyTextStyle,
  });

  /// Deriva um [TrAutocompleteStyle] padrão a partir de [theme].
  factory TrAutocompleteStyle.inherit(TrTheme theme) {
    final colors = theme.colors;
    final typography = theme.typography;
    final spacing = theme.spacing;
    return TrAutocompleteStyle(
      textFieldStyle: TrTextFieldStyle.inherit(theme),
      popoverStyle: TrPopoverStyle.inherit(theme).copyWith(
        padding: EdgeInsets.all(spacing.xs),
        minWidth: 220,
        maxWidth: 360,
      ),
      popoverMaxHeight: 240,
      optionTextStyle: typography.bodyMedium.copyWith(color: colors.onSurface),
      highlightedOptionTextStyle: typography.bodyMedium.copyWith(
        color: colors.primary,
        fontWeight: FontWeight.w600,
      ),
      optionBackgroundColor: const Color(0x00000000),
      highlightedOptionBackgroundColor: colors.primary.withValues(alpha: 0.1),
      optionPadding: EdgeInsets.symmetric(
        horizontal: spacing.sm,
        vertical: spacing.xs + spacing.xxs,
      ),
      emptyTextStyle: typography.bodyMedium.copyWith(
        color: colors.onSurfaceVariant,
      ),
    );
  }

  /// Estilo repassado para o [TrTextField] composto.
  final TrTextFieldStyle textFieldStyle;

  /// Estilo repassado para o [TrPopover] composto.
  final TrPopoverStyle popoverStyle;

  /// Altura máxima da lista rolável de sugestões dentro do popover.
  final double popoverMaxHeight;

  /// Estilo de texto para itens de sugestão em repouso.
  final TextStyle optionTextStyle;

  /// Estilo de texto para o item de sugestão destacado pelo teclado.
  final TextStyle highlightedOptionTextStyle;

  /// Cor de fundo para itens de sugestão em repouso.
  final Color optionBackgroundColor;

  /// Cor de fundo para o item de sugestão destacado pelo teclado.
  final Color highlightedOptionBackgroundColor;

  /// Preenchimento interno de cada linha de sugestão.
  final EdgeInsetsGeometry optionPadding;

  /// Estilo de texto para o estado vazio localizado quando nenhuma sugestão corresponde.
  final TextStyle emptyTextStyle;

  /// Retorna uma cópia deste estilo com os campos especificados substituídos.
  TrAutocompleteStyle copyWith({
    TrTextFieldStyle? textFieldStyle,
    TrPopoverStyle? popoverStyle,
    double? popoverMaxHeight,
    TextStyle? optionTextStyle,
    TextStyle? highlightedOptionTextStyle,
    Color? optionBackgroundColor,
    Color? highlightedOptionBackgroundColor,
    EdgeInsetsGeometry? optionPadding,
    TextStyle? emptyTextStyle,
  }) {
    return TrAutocompleteStyle(
      textFieldStyle: textFieldStyle ?? this.textFieldStyle,
      popoverStyle: popoverStyle ?? this.popoverStyle,
      popoverMaxHeight: popoverMaxHeight ?? this.popoverMaxHeight,
      optionTextStyle: optionTextStyle ?? this.optionTextStyle,
      highlightedOptionTextStyle:
          highlightedOptionTextStyle ?? this.highlightedOptionTextStyle,
      optionBackgroundColor:
          optionBackgroundColor ?? this.optionBackgroundColor,
      highlightedOptionBackgroundColor:
          highlightedOptionBackgroundColor ??
          this.highlightedOptionBackgroundColor,
      optionPadding: optionPadding ?? this.optionPadding,
      emptyTextStyle: emptyTextStyle ?? this.emptyTextStyle,
    );
  }

  /// Interpola linearmente entre este estilo e [other].
  TrAutocompleteStyle lerp(TrAutocompleteStyle? other, double t) {
    if (other == null) return this;
    return TrAutocompleteStyle(
      textFieldStyle: TrTextFieldStyle.lerp(
        textFieldStyle,
        other.textFieldStyle,
        t,
      ),
      popoverStyle: TrPopoverStyle.lerp(popoverStyle, other.popoverStyle, t),
      popoverMaxHeight: lerpDouble(
        popoverMaxHeight,
        other.popoverMaxHeight,
        t,
      )!,
      optionTextStyle: TextStyle.lerp(
        optionTextStyle,
        other.optionTextStyle,
        t,
      )!,
      highlightedOptionTextStyle: TextStyle.lerp(
        highlightedOptionTextStyle,
        other.highlightedOptionTextStyle,
        t,
      )!,
      optionBackgroundColor: Color.lerp(
        optionBackgroundColor,
        other.optionBackgroundColor,
        t,
      )!,
      highlightedOptionBackgroundColor: Color.lerp(
        highlightedOptionBackgroundColor,
        other.highlightedOptionBackgroundColor,
        t,
      )!,
      optionPadding: EdgeInsetsGeometry.lerp(
        optionPadding,
        other.optionPadding,
        t,
      )!,
      emptyTextStyle: TextStyle.lerp(emptyTextStyle, other.emptyTextStyle, t)!,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TrAutocompleteStyle &&
        other.textFieldStyle == textFieldStyle &&
        other.popoverStyle == popoverStyle &&
        other.popoverMaxHeight == popoverMaxHeight &&
        other.optionTextStyle == optionTextStyle &&
        other.highlightedOptionTextStyle == highlightedOptionTextStyle &&
        other.optionBackgroundColor == optionBackgroundColor &&
        other.highlightedOptionBackgroundColor ==
            highlightedOptionBackgroundColor &&
        other.optionPadding == optionPadding &&
        other.emptyTextStyle == emptyTextStyle;
  }

  @override
  int get hashCode => Object.hash(
    textFieldStyle,
    popoverStyle,
    popoverMaxHeight,
    optionTextStyle,
    highlightedOptionTextStyle,
    optionBackgroundColor,
    highlightedOptionBackgroundColor,
    optionPadding,
    emptyTextStyle,
  );
}
