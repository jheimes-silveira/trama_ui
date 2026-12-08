import 'dart:ui' show lerpDouble;

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/label/tr_label_style.dart';
import 'package:trama_ui/src/components/popover/tr_popover_style.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Estilização visual para [TrSelect].
@immutable
class TrSelectStyle {
  /// Cria um [TrSelectStyle].
  const TrSelectStyle({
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
    required this.textStyle,
    required this.placeholderTextStyle,
    required this.disabledTextStyle,
    required this.iconColor,
    required this.disabledIconColor,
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

  /// Deriva um [TrSelectStyle] padrão a partir de [theme].
  factory TrSelectStyle.inherit(TrTheme theme) {
    final colors = theme.colors;
    final typography = theme.typography;
    final spacing = theme.spacing;
    return TrSelectStyle(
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
        vertical: spacing.sm + spacing.xxs,
      ),
      textStyle: typography.bodyMedium.copyWith(color: colors.onSurface),
      placeholderTextStyle: typography.bodyMedium.copyWith(
        color: colors.onSurfaceVariant,
      ),
      disabledTextStyle: typography.bodyMedium.copyWith(
        color: colors.onSurface.withValues(alpha: 0.38),
      ),
      iconColor: colors.onSurfaceVariant,
      disabledIconColor: colors.onSurface.withValues(alpha: 0.38),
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

  /// Cor da borda quando o dropdown está aberto ou em foco.
  final Color focusedBorderColor;

  /// Cor da borda quando em estado de erro.
  final Color errorBorderColor;

  /// Cor da borda quando desabilitado.
  final Color disabledBorderColor;

  /// Espessura do traço da borda em repouso.
  final double borderWidth;

  /// Espessura do traço da borda quando em foco ou aberto.
  final double focusedBorderWidth;

  /// Raio da borda do gatilho.
  final BorderRadius borderRadius;

  /// Preenchimento interno do gatilho.
  final EdgeInsetsGeometry contentPadding;

  /// Estilo de texto para o valor selecionado.
  final TextStyle textStyle;

  /// Estilo de texto para o placeholder quando nada está selecionado.
  final TextStyle placeholderTextStyle;

  /// Estilo de texto quando desabilitado.
  final TextStyle disabledTextStyle;

  /// Cor do ícone final quando habilitado.
  final Color iconColor;

  /// Cor do ícone final quando desabilitado.
  final Color disabledIconColor;

  /// Estilo do popover ancorado de opções.
  final TrPopoverStyle popoverStyle;

  /// Altura máxima da lista rolável de opções dentro do popover.
  final double popoverMaxHeight;

  /// Estilo de texto para cabeçalhos de grupos de seção.
  final TextStyle sectionHeaderTextStyle;

  /// Preenchimento ao redor dos cabeçalhos de grupos de seção.
  final EdgeInsetsGeometry sectionHeaderPadding;

  /// Estilo de texto para opções não selecionadas.
  final TextStyle optionTextStyle;

  /// Estilo de texto para a opção atualmente selecionada.
  final TextStyle selectedOptionTextStyle;

  /// Cor de fundo para opções não selecionadas.
  final Color optionBackgroundColor;

  /// Cor de fundo para a opção atualmente selecionada.
  final Color selectedOptionBackgroundColor;

  /// Preenchimento interno de cada linha de opção.
  final EdgeInsetsGeometry optionPadding;

  /// Estilo de texto para o estado vazio localizado da busca.
  final TextStyle emptyTextStyle;

  /// Estilo de rótulo encaminhado para [TrLabel].
  final TrLabelStyle labelStyle;

  /// Retorna uma cópia deste estilo com os campos especificados substituídos.
  TrSelectStyle copyWith({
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
    TextStyle? textStyle,
    TextStyle? placeholderTextStyle,
    TextStyle? disabledTextStyle,
    Color? iconColor,
    Color? disabledIconColor,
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
    return TrSelectStyle(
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
      textStyle: textStyle ?? this.textStyle,
      placeholderTextStyle: placeholderTextStyle ?? this.placeholderTextStyle,
      disabledTextStyle: disabledTextStyle ?? this.disabledTextStyle,
      iconColor: iconColor ?? this.iconColor,
      disabledIconColor: disabledIconColor ?? this.disabledIconColor,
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
  TrSelectStyle lerp(TrSelectStyle? other, double t) {
    if (other == null) return this;
    return TrSelectStyle(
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
      textStyle: TextStyle.lerp(textStyle, other.textStyle, t)!,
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
    return other is TrSelectStyle &&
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
        other.textStyle == textStyle &&
        other.placeholderTextStyle == placeholderTextStyle &&
        other.disabledTextStyle == disabledTextStyle &&
        other.iconColor == iconColor &&
        other.disabledIconColor == disabledIconColor &&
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
    textStyle,
    placeholderTextStyle,
    disabledTextStyle,
    iconColor,
    disabledIconColor,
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
