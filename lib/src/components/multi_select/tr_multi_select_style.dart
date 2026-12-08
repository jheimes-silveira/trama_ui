import 'dart:ui' show lerpDouble;

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/label/tr_label_style.dart';
import 'package:trama_ui/src/components/popover/tr_popover_style.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Estilo visual para [TrMultiSelect].
@immutable
class TrMultiSelectStyle {
  /// Cria um [TrMultiSelectStyle].
  const TrMultiSelectStyle({
    required this.backgroundColor,
    required this.disabledBackgroundColor,
    required this.borderColor,
    required this.focusedBorderColor,
    required this.errorBorderColor,
    required this.disabledBorderColor,
    required this.borderWidth,
    required this.focusedBorderWidth,
    required this.borderRadius,
    required this.contentPadding,
    required this.placeholderTextStyle,
    required this.disabledTextStyle,
    required this.iconColor,
    required this.disabledIconColor,
    required this.chipBackgroundColor,
    required this.chipTextStyle,
    required this.chipBorderRadius,
    required this.chipPadding,
    required this.chipSpacing,
    required this.chipDeleteIconColor,
    required this.popoverStyle,
    required this.popoverMaxHeight,
    required this.sectionHeaderTextStyle,
    required this.sectionHeaderPadding,
    required this.optionTextStyle,
    required this.selectedOptionTextStyle,
    required this.optionBackgroundColor,
    required this.selectedOptionBackgroundColor,
    required this.optionPadding,
    required this.emptyTextStyle,
    required this.labelStyle,
  });

  /// Deriva um [TrMultiSelectStyle] padrão a partir de [theme].
  factory TrMultiSelectStyle.inherit(TrTheme theme) {
    final colors = theme.colors;
    final typography = theme.typography;
    final spacing = theme.spacing;
    return TrMultiSelectStyle(
      backgroundColor: colors.surface,
      disabledBackgroundColor: colors.surfaceVariant,
      borderColor: colors.outline,
      focusedBorderColor: colors.primary,
      errorBorderColor: colors.error,
      disabledBorderColor: colors.outlineVariant,
      borderWidth: theme.borderWidth,
      focusedBorderWidth:
          theme.borderWidth > 0 ? theme.borderWidth * 1.5 : 1.5,
      borderRadius: theme.borderRadius.md,
      contentPadding: EdgeInsets.symmetric(
        horizontal: spacing.md,
        vertical: spacing.sm,
      ),
      placeholderTextStyle: typography.bodyMedium.copyWith(
        color: colors.onSurfaceVariant,
      ),
      disabledTextStyle: typography.bodyMedium.copyWith(
        color: colors.onSurface.withValues(alpha: 0.38),
      ),
      iconColor: colors.onSurfaceVariant,
      disabledIconColor: colors.onSurface.withValues(alpha: 0.38),
      chipBackgroundColor: colors.primary.withValues(alpha: 0.12),
      chipTextStyle: typography.labelMedium.copyWith(color: colors.primary),
      chipBorderRadius: theme.borderRadius.sm,
      chipPadding: EdgeInsets.symmetric(
        horizontal: spacing.sm,
        vertical: spacing.xxs,
      ),
      chipSpacing: spacing.xs,
      chipDeleteIconColor: colors.primary,
      popoverStyle: TrPopoverStyle.inherit(theme).copyWith(
        padding: EdgeInsets.all(spacing.xs),
        minWidth: 220,
        maxWidth: 360,
      ),
      popoverMaxHeight: 280,
      sectionHeaderTextStyle: typography.labelSmall.copyWith(
        color: colors.onSurfaceVariant,
        fontWeight: FontWeight.w600,
      ),
      sectionHeaderPadding: EdgeInsets.symmetric(
        horizontal: spacing.sm,
        vertical: spacing.xs,
      ),
      optionTextStyle: typography.bodyMedium.copyWith(color: colors.onSurface),
      selectedOptionTextStyle: typography.bodyMedium.copyWith(
        color: colors.primary,
        fontWeight: FontWeight.w600,
      ),
      optionBackgroundColor: const Color(0x00000000),
      selectedOptionBackgroundColor: colors.primary.withValues(alpha: 0.1),
      optionPadding: EdgeInsets.symmetric(
        horizontal: spacing.sm,
        vertical: spacing.xs + spacing.xxs,
      ),
      emptyTextStyle: typography.bodyMedium.copyWith(
        color: colors.onSurfaceVariant,
      ),
      labelStyle: TrLabelStyle.inherit(theme),
    );
  }

  /// Cor de fundo do gatilho quando habilitado.
  final Color backgroundColor;

  /// Cor de fundo do gatilho quando desabilitado.
  final Color disabledBackgroundColor;

  /// Cor da borda em repouso.
  final Color borderColor;

  /// Cor da borda quando o dropdown está aberto ou focado.
  final Color focusedBorderColor;

  /// Cor da borda em estado de erro.
  final Color errorBorderColor;

  /// Cor da borda quando desabilitado.
  final Color disabledBorderColor;

  /// Espessura do traço da borda em repouso.
  final double borderWidth;

  /// Espessura do traço da borda quando focado ou aberto.
  final double focusedBorderWidth;

  /// Raio de borda do gatilho.
  final BorderRadius borderRadius;

  /// Preenchimento interno do gatilho.
  final EdgeInsetsGeometry contentPadding;

  /// Estilo de texto para o placeholder quando nada está selecionado.
  final TextStyle placeholderTextStyle;

  /// Estilo de texto quando desabilitado.
  final TextStyle disabledTextStyle;

  /// Cor do ícone à direita quando habilitado.
  final Color iconColor;

  /// Cor do ícone à direita quando desabilitado.
  final Color disabledIconColor;

  /// Cor de fundo dos chips de itens selecionados.
  final Color chipBackgroundColor;

  /// Estilo de texto dos chips de itens selecionados.
  final TextStyle chipTextStyle;

  /// Raio de borda dos chips de itens selecionados.
  final BorderRadius chipBorderRadius;

  /// Preenchimento interno dos chips de itens selecionados.
  final EdgeInsetsGeometry chipPadding;

  /// Espaçamento entre os chips de itens selecionados.
  final double chipSpacing;

  /// Cor do ícone de remoção dentro de cada chip.
  final Color chipDeleteIconColor;

  /// Estilo do popover ancorado de opções.
  final TrPopoverStyle popoverStyle;

  /// Altura máxima da lista rolável de opções dentro do popover.
  final double popoverMaxHeight;

  /// Estilo de texto para os cabeçalhos de seção.
  final TextStyle sectionHeaderTextStyle;

  /// Preenchimento ao redor dos cabeçalhos de seção.
  final EdgeInsetsGeometry sectionHeaderPadding;

  /// Estilo de texto para opções não selecionadas.
  final TextStyle optionTextStyle;

  /// Estilo de texto para opções selecionadas.
  final TextStyle selectedOptionTextStyle;

  /// Cor de fundo para opções não selecionadas.
  final Color optionBackgroundColor;

  /// Cor de fundo para opções selecionadas.
  final Color selectedOptionBackgroundColor;

  /// Preenchimento interno para cada linha de opção.
  final EdgeInsetsGeometry optionPadding;

  /// Estilo de texto para o estado localizado de busca vazia.
  final TextStyle emptyTextStyle;

  /// Estilo de rótulo encaminhado para [TrLabel].
  final TrLabelStyle labelStyle;

  /// Retorna uma cópia deste estilo com os campos especificados substituídos.
  TrMultiSelectStyle copyWith({
    Color? backgroundColor,
    Color? disabledBackgroundColor,
    Color? borderColor,
    Color? focusedBorderColor,
    Color? errorBorderColor,
    Color? disabledBorderColor,
    double? borderWidth,
    double? focusedBorderWidth,
    BorderRadius? borderRadius,
    EdgeInsetsGeometry? contentPadding,
    TextStyle? placeholderTextStyle,
    TextStyle? disabledTextStyle,
    Color? iconColor,
    Color? disabledIconColor,
    Color? chipBackgroundColor,
    TextStyle? chipTextStyle,
    BorderRadius? chipBorderRadius,
    EdgeInsetsGeometry? chipPadding,
    double? chipSpacing,
    Color? chipDeleteIconColor,
    TrPopoverStyle? popoverStyle,
    double? popoverMaxHeight,
    TextStyle? sectionHeaderTextStyle,
    EdgeInsetsGeometry? sectionHeaderPadding,
    TextStyle? optionTextStyle,
    TextStyle? selectedOptionTextStyle,
    Color? optionBackgroundColor,
    Color? selectedOptionBackgroundColor,
    EdgeInsetsGeometry? optionPadding,
    TextStyle? emptyTextStyle,
    TrLabelStyle? labelStyle,
  }) {
    return TrMultiSelectStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      disabledBackgroundColor:
          disabledBackgroundColor ?? this.disabledBackgroundColor,
      borderColor: borderColor ?? this.borderColor,
      focusedBorderColor: focusedBorderColor ?? this.focusedBorderColor,
      errorBorderColor: errorBorderColor ?? this.errorBorderColor,
      disabledBorderColor: disabledBorderColor ?? this.disabledBorderColor,
      borderWidth: borderWidth ?? this.borderWidth,
      focusedBorderWidth: focusedBorderWidth ?? this.focusedBorderWidth,
      borderRadius: borderRadius ?? this.borderRadius,
      contentPadding: contentPadding ?? this.contentPadding,
      placeholderTextStyle: placeholderTextStyle ?? this.placeholderTextStyle,
      disabledTextStyle: disabledTextStyle ?? this.disabledTextStyle,
      iconColor: iconColor ?? this.iconColor,
      disabledIconColor: disabledIconColor ?? this.disabledIconColor,
      chipBackgroundColor: chipBackgroundColor ?? this.chipBackgroundColor,
      chipTextStyle: chipTextStyle ?? this.chipTextStyle,
      chipBorderRadius: chipBorderRadius ?? this.chipBorderRadius,
      chipPadding: chipPadding ?? this.chipPadding,
      chipSpacing: chipSpacing ?? this.chipSpacing,
      chipDeleteIconColor: chipDeleteIconColor ?? this.chipDeleteIconColor,
      popoverStyle: popoverStyle ?? this.popoverStyle,
      popoverMaxHeight: popoverMaxHeight ?? this.popoverMaxHeight,
      sectionHeaderTextStyle:
          sectionHeaderTextStyle ?? this.sectionHeaderTextStyle,
      sectionHeaderPadding: sectionHeaderPadding ?? this.sectionHeaderPadding,
      optionTextStyle: optionTextStyle ?? this.optionTextStyle,
      selectedOptionTextStyle:
          selectedOptionTextStyle ?? this.selectedOptionTextStyle,
      optionBackgroundColor:
          optionBackgroundColor ?? this.optionBackgroundColor,
      selectedOptionBackgroundColor:
          selectedOptionBackgroundColor ?? this.selectedOptionBackgroundColor,
      optionPadding: optionPadding ?? this.optionPadding,
      emptyTextStyle: emptyTextStyle ?? this.emptyTextStyle,
      labelStyle: labelStyle ?? this.labelStyle,
    );
  }

  /// Interpola linearmente entre este estilo e [other].
  TrMultiSelectStyle lerp(TrMultiSelectStyle? other, double t) {
    if (other == null) return this;
    return TrMultiSelectStyle(
      backgroundColor: Color.lerp(backgroundColor, other.backgroundColor, t)!,
      disabledBackgroundColor: Color.lerp(
        disabledBackgroundColor,
        other.disabledBackgroundColor,
        t,
      )!,
      borderColor: Color.lerp(borderColor, other.borderColor, t)!,
      focusedBorderColor: Color.lerp(
        focusedBorderColor,
        other.focusedBorderColor,
        t,
      )!,
      errorBorderColor: Color.lerp(
        errorBorderColor,
        other.errorBorderColor,
        t,
      )!,
      disabledBorderColor: Color.lerp(
        disabledBorderColor,
        other.disabledBorderColor,
        t,
      )!,
      borderWidth: lerpDouble(borderWidth, other.borderWidth, t)!,
      focusedBorderWidth: lerpDouble(
        focusedBorderWidth,
        other.focusedBorderWidth,
        t,
      )!,
      borderRadius: BorderRadius.lerp(borderRadius, other.borderRadius, t)!,
      contentPadding: EdgeInsetsGeometry.lerp(
        contentPadding,
        other.contentPadding,
        t,
      )!,
      placeholderTextStyle: TextStyle.lerp(
        placeholderTextStyle,
        other.placeholderTextStyle,
        t,
      )!,
      disabledTextStyle: TextStyle.lerp(
        disabledTextStyle,
        other.disabledTextStyle,
        t,
      )!,
      iconColor: Color.lerp(iconColor, other.iconColor, t)!,
      disabledIconColor: Color.lerp(
        disabledIconColor,
        other.disabledIconColor,
        t,
      )!,
      chipBackgroundColor: Color.lerp(
        chipBackgroundColor,
        other.chipBackgroundColor,
        t,
      )!,
      chipTextStyle: TextStyle.lerp(chipTextStyle, other.chipTextStyle, t)!,
      chipBorderRadius: BorderRadius.lerp(
        chipBorderRadius,
        other.chipBorderRadius,
        t,
      )!,
      chipPadding: EdgeInsetsGeometry.lerp(chipPadding, other.chipPadding, t)!,
      chipSpacing: lerpDouble(chipSpacing, other.chipSpacing, t)!,
      chipDeleteIconColor: Color.lerp(
        chipDeleteIconColor,
        other.chipDeleteIconColor,
        t,
      )!,
      popoverStyle: TrPopoverStyle.lerp(popoverStyle, other.popoverStyle, t),
      popoverMaxHeight: lerpDouble(
        popoverMaxHeight,
        other.popoverMaxHeight,
        t,
      )!,
      sectionHeaderTextStyle: TextStyle.lerp(
        sectionHeaderTextStyle,
        other.sectionHeaderTextStyle,
        t,
      )!,
      sectionHeaderPadding: EdgeInsetsGeometry.lerp(
        sectionHeaderPadding,
        other.sectionHeaderPadding,
        t,
      )!,
      optionTextStyle: TextStyle.lerp(
        optionTextStyle,
        other.optionTextStyle,
        t,
      )!,
      selectedOptionTextStyle: TextStyle.lerp(
        selectedOptionTextStyle,
        other.selectedOptionTextStyle,
        t,
      )!,
      optionBackgroundColor: Color.lerp(
        optionBackgroundColor,
        other.optionBackgroundColor,
        t,
      )!,
      selectedOptionBackgroundColor: Color.lerp(
        selectedOptionBackgroundColor,
        other.selectedOptionBackgroundColor,
        t,
      )!,
      optionPadding: EdgeInsetsGeometry.lerp(
        optionPadding,
        other.optionPadding,
        t,
      )!,
      emptyTextStyle: TextStyle.lerp(emptyTextStyle, other.emptyTextStyle, t)!,
      labelStyle: TrLabelStyle.lerp(labelStyle, other.labelStyle, t),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TrMultiSelectStyle &&
        other.backgroundColor == backgroundColor &&
        other.disabledBackgroundColor == disabledBackgroundColor &&
        other.borderColor == borderColor &&
        other.focusedBorderColor == focusedBorderColor &&
        other.errorBorderColor == errorBorderColor &&
        other.disabledBorderColor == disabledBorderColor &&
        other.borderWidth == borderWidth &&
        other.focusedBorderWidth == focusedBorderWidth &&
        other.borderRadius == borderRadius &&
        other.contentPadding == contentPadding &&
        other.placeholderTextStyle == placeholderTextStyle &&
        other.disabledTextStyle == disabledTextStyle &&
        other.iconColor == iconColor &&
        other.disabledIconColor == disabledIconColor &&
        other.chipBackgroundColor == chipBackgroundColor &&
        other.chipTextStyle == chipTextStyle &&
        other.chipBorderRadius == chipBorderRadius &&
        other.chipPadding == chipPadding &&
        other.chipSpacing == chipSpacing &&
        other.chipDeleteIconColor == chipDeleteIconColor &&
        other.popoverStyle == popoverStyle &&
        other.popoverMaxHeight == popoverMaxHeight &&
        other.sectionHeaderTextStyle == sectionHeaderTextStyle &&
        other.sectionHeaderPadding == sectionHeaderPadding &&
        other.optionTextStyle == optionTextStyle &&
        other.selectedOptionTextStyle == selectedOptionTextStyle &&
        other.optionBackgroundColor == optionBackgroundColor &&
        other.selectedOptionBackgroundColor == selectedOptionBackgroundColor &&
        other.optionPadding == optionPadding &&
        other.emptyTextStyle == emptyTextStyle &&
        other.labelStyle == labelStyle;
  }

  @override
  int get hashCode => Object.hashAll(<Object?>[
    backgroundColor,
    disabledBackgroundColor,
    borderColor,
    focusedBorderColor,
    errorBorderColor,
    disabledBorderColor,
    borderWidth,
    focusedBorderWidth,
    borderRadius,
    contentPadding,
    placeholderTextStyle,
    disabledTextStyle,
    iconColor,
    disabledIconColor,
    chipBackgroundColor,
    chipTextStyle,
    chipBorderRadius,
    chipPadding,
    chipSpacing,
    chipDeleteIconColor,
    popoverStyle,
    popoverMaxHeight,
    sectionHeaderTextStyle,
    sectionHeaderPadding,
    optionTextStyle,
    selectedOptionTextStyle,
    optionBackgroundColor,
    selectedOptionBackgroundColor,
    optionPadding,
    emptyTextStyle,
    labelStyle,
  ]);
}
