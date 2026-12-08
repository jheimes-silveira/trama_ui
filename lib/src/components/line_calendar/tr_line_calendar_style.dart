import 'dart:ui' show lerpDouble;

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/tappable/tappable.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Configuração de estilo visual para [TrLineCalendar].
@immutable
final class TrLineCalendarStyle {
  /// Cria um [TrLineCalendarStyle].
  const TrLineCalendarStyle({
    required this.itemBackgroundColor,
    required this.selectedBackgroundColor,
    required this.disabledBackgroundColor,
    required this.borderColor,
    required this.selectedBorderColor,
    required this.todayIndicatorColor,
    required this.weekdayTextStyle,
    required this.selectedWeekdayTextStyle,
    required this.disabledWeekdayTextStyle,
    required this.dayTextStyle,
    required this.selectedDayTextStyle,
    required this.disabledDayTextStyle,
    required this.borderRadius,
    required this.padding,
    required this.itemPadding,
    required this.tappableStyle,
    this.itemWidth = 52.0,
    this.itemHeight = 68.0,
    this.itemSpacing = 8.0,
    this.borderWidth = 1.0,
  }) : assert(itemWidth > 0.0, 'itemWidth must be strictly positive'),
       assert(itemHeight > 0.0, 'itemHeight must be strictly positive'),
       assert(itemSpacing >= 0.0, 'itemSpacing must not be negative'),
       assert(borderWidth >= 0.0, 'borderWidth must not be negative');

  /// Deriva um [TrLineCalendarStyle] a partir de [theme].
  factory TrLineCalendarStyle.inherit(TrTheme theme) {
    final colors = theme.colors;
    return TrLineCalendarStyle(
      itemBackgroundColor: colors.surface,
      selectedBackgroundColor: colors.primary,
      disabledBackgroundColor: colors.surfaceVariant,
      borderColor: colors.outlineVariant,
      selectedBorderColor: colors.primary,
      todayIndicatorColor: colors.primary,
      weekdayTextStyle: theme.typography.labelSmall.copyWith(
        color: colors.onSurfaceVariant,
      ),
      selectedWeekdayTextStyle: theme.typography.labelSmall.copyWith(
        color: colors.onPrimary,
      ),
      disabledWeekdayTextStyle: theme.typography.labelSmall.copyWith(
        color: colors.disabled,
      ),
      dayTextStyle: theme.typography.titleSmall.copyWith(
        color: colors.onSurface,
        fontWeight: FontWeight.w600,
      ),
      selectedDayTextStyle: theme.typography.titleSmall.copyWith(
        color: colors.onPrimary,
        fontWeight: FontWeight.w700,
      ),
      disabledDayTextStyle: theme.typography.titleSmall.copyWith(
        color: colors.disabled,
      ),
      borderRadius: theme.borderRadius.md,
      borderWidth: theme.borderWidth,
      padding: EdgeInsets.symmetric(horizontal: theme.spacing.xxs),
      itemPadding: EdgeInsets.symmetric(
        horizontal: theme.spacing.xs,
        vertical: theme.spacing.xs,
      ),
      tappableStyle: TrTappableStyle.inherit(theme),
      itemSpacing: theme.spacing.xs,
    );
  }

  /// Cor de preenchimento de fundo de uma pílula de data não selecionada.
  final Color itemBackgroundColor;

  /// Cor de preenchimento de fundo da pílula de data selecionada.
  final Color selectedBackgroundColor;

  /// Cor de preenchimento de fundo de uma pílula de data desabilitada.
  final Color disabledBackgroundColor;

  /// Cor do traço da borda de uma pílula de data não selecionada.
  final Color borderColor;

  /// Cor do traço da borda da pílula de data selecionada.
  final Color selectedBorderColor;

  /// Cor do indicador que marca a data de referência `today`.
  final Color todayIndicatorColor;

  /// Estilo de texto para o rótulo abreviado do dia da semana em itens não selecionados.
  final TextStyle weekdayTextStyle;

  /// Estilo de texto para o rótulo abreviado do dia da semana no item selecionado.
  final TextStyle selectedWeekdayTextStyle;

  /// Estilo de texto para o rótulo abreviado do dia da semana em itens desabilitados.
  final TextStyle disabledWeekdayTextStyle;

  /// Estilo de texto para o número do dia do mês em itens não selecionados.
  final TextStyle dayTextStyle;

  /// Estilo de texto para o número do dia do mês no item selecionado.
  final TextStyle selectedDayTextStyle;

  /// Estilo de texto para o número do dia do mês em itens desabilitados.
  final TextStyle disabledDayTextStyle;

  /// Raio de borda de cada pílula de data.
  final BorderRadiusGeometry borderRadius;

  /// Preenchimento externo do [ListView] horizontal.
  final EdgeInsetsGeometry padding;

  /// Preenchimento interno de cada pílula de data.
  final EdgeInsetsGeometry itemPadding;

  /// Configuração de estado de interação encaminhada para [TrTappable].
  final TrTappableStyle tappableStyle;

  /// Largura de cada pílula de data em pixels lógicos.
  final double itemWidth;

  /// Altura de cada pílula de data (e da faixa horizontal) em pixels lógicos.
  final double itemHeight;

  /// Espaçamento horizontal entre pílulas de data adjacentes.
  final double itemSpacing;

  /// Espessura do traço da borda de cada pílula de data.
  final double borderWidth;

  /// Retorna uma cópia deste estilo com os campos fornecidos substituídos.
  TrLineCalendarStyle copyWith({
    Color? itemBackgroundColor,
    Color? selectedBackgroundColor,
    Color? disabledBackgroundColor,
    Color? borderColor,
    Color? selectedBorderColor,
    Color? todayIndicatorColor,
    TextStyle? weekdayTextStyle,
    TextStyle? selectedWeekdayTextStyle,
    TextStyle? disabledWeekdayTextStyle,
    TextStyle? dayTextStyle,
    TextStyle? selectedDayTextStyle,
    TextStyle? disabledDayTextStyle,
    BorderRadiusGeometry? borderRadius,
    EdgeInsetsGeometry? padding,
    EdgeInsetsGeometry? itemPadding,
    TrTappableStyle? tappableStyle,
    double? itemWidth,
    double? itemHeight,
    double? itemSpacing,
    double? borderWidth,
  }) {
    return TrLineCalendarStyle(
      itemBackgroundColor: itemBackgroundColor ?? this.itemBackgroundColor,
      selectedBackgroundColor:
          selectedBackgroundColor ?? this.selectedBackgroundColor,
      disabledBackgroundColor:
          disabledBackgroundColor ?? this.disabledBackgroundColor,
      borderColor: borderColor ?? this.borderColor,
      selectedBorderColor: selectedBorderColor ?? this.selectedBorderColor,
      todayIndicatorColor: todayIndicatorColor ?? this.todayIndicatorColor,
      weekdayTextStyle: weekdayTextStyle ?? this.weekdayTextStyle,
      selectedWeekdayTextStyle:
          selectedWeekdayTextStyle ?? this.selectedWeekdayTextStyle,
      disabledWeekdayTextStyle:
          disabledWeekdayTextStyle ?? this.disabledWeekdayTextStyle,
      dayTextStyle: dayTextStyle ?? this.dayTextStyle,
      selectedDayTextStyle: selectedDayTextStyle ?? this.selectedDayTextStyle,
      disabledDayTextStyle: disabledDayTextStyle ?? this.disabledDayTextStyle,
      borderRadius: borderRadius ?? this.borderRadius,
      padding: padding ?? this.padding,
      itemPadding: itemPadding ?? this.itemPadding,
      tappableStyle: tappableStyle ?? this.tappableStyle,
      itemWidth: itemWidth ?? this.itemWidth,
      itemHeight: itemHeight ?? this.itemHeight,
      itemSpacing: itemSpacing ?? this.itemSpacing,
      borderWidth: borderWidth ?? this.borderWidth,
    );
  }

  /// Interpola linearmente entre duas instâncias de [TrLineCalendarStyle].
  static TrLineCalendarStyle lerp(
    TrLineCalendarStyle a,
    TrLineCalendarStyle b,
    double t,
  ) {
    return TrLineCalendarStyle(
      itemBackgroundColor:
          Color.lerp(a.itemBackgroundColor, b.itemBackgroundColor, t) ??
          a.itemBackgroundColor,
      selectedBackgroundColor:
          Color.lerp(a.selectedBackgroundColor, b.selectedBackgroundColor, t) ??
          a.selectedBackgroundColor,
      disabledBackgroundColor:
          Color.lerp(a.disabledBackgroundColor, b.disabledBackgroundColor, t) ??
          a.disabledBackgroundColor,
      borderColor:
          Color.lerp(a.borderColor, b.borderColor, t) ?? a.borderColor,
      selectedBorderColor:
          Color.lerp(a.selectedBorderColor, b.selectedBorderColor, t) ??
          a.selectedBorderColor,
      todayIndicatorColor:
          Color.lerp(a.todayIndicatorColor, b.todayIndicatorColor, t) ??
          a.todayIndicatorColor,
      weekdayTextStyle:
          TextStyle.lerp(a.weekdayTextStyle, b.weekdayTextStyle, t) ??
          a.weekdayTextStyle,
      selectedWeekdayTextStyle:
          TextStyle.lerp(
            a.selectedWeekdayTextStyle,
            b.selectedWeekdayTextStyle,
            t,
          ) ??
          a.selectedWeekdayTextStyle,
      disabledWeekdayTextStyle:
          TextStyle.lerp(
            a.disabledWeekdayTextStyle,
            b.disabledWeekdayTextStyle,
            t,
          ) ??
          a.disabledWeekdayTextStyle,
      dayTextStyle:
          TextStyle.lerp(a.dayTextStyle, b.dayTextStyle, t) ?? a.dayTextStyle,
      selectedDayTextStyle:
          TextStyle.lerp(a.selectedDayTextStyle, b.selectedDayTextStyle, t) ??
          a.selectedDayTextStyle,
      disabledDayTextStyle:
          TextStyle.lerp(a.disabledDayTextStyle, b.disabledDayTextStyle, t) ??
          a.disabledDayTextStyle,
      borderRadius:
          BorderRadiusGeometry.lerp(a.borderRadius, b.borderRadius, t) ??
          a.borderRadius,
      padding: EdgeInsetsGeometry.lerp(a.padding, b.padding, t) ?? a.padding,
      itemPadding:
          EdgeInsetsGeometry.lerp(a.itemPadding, b.itemPadding, t) ??
          a.itemPadding,
      tappableStyle: t < 0.5 ? a.tappableStyle : b.tappableStyle,
      itemWidth: lerpDouble(a.itemWidth, b.itemWidth, t) ?? a.itemWidth,
      itemHeight: lerpDouble(a.itemHeight, b.itemHeight, t) ?? a.itemHeight,
      itemSpacing: lerpDouble(a.itemSpacing, b.itemSpacing, t) ?? a.itemSpacing,
      borderWidth: lerpDouble(a.borderWidth, b.borderWidth, t) ?? a.borderWidth,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrLineCalendarStyle &&
            other.itemBackgroundColor == itemBackgroundColor &&
            other.selectedBackgroundColor == selectedBackgroundColor &&
            other.disabledBackgroundColor == disabledBackgroundColor &&
            other.borderColor == borderColor &&
            other.selectedBorderColor == selectedBorderColor &&
            other.todayIndicatorColor == todayIndicatorColor &&
            other.weekdayTextStyle == weekdayTextStyle &&
            other.selectedWeekdayTextStyle == selectedWeekdayTextStyle &&
            other.disabledWeekdayTextStyle == disabledWeekdayTextStyle &&
            other.dayTextStyle == dayTextStyle &&
            other.selectedDayTextStyle == selectedDayTextStyle &&
            other.disabledDayTextStyle == disabledDayTextStyle &&
            other.borderRadius == borderRadius &&
            other.padding == padding &&
            other.itemPadding == itemPadding &&
            other.tappableStyle == tappableStyle &&
            other.itemWidth == itemWidth &&
            other.itemHeight == itemHeight &&
            other.itemSpacing == itemSpacing &&
            other.borderWidth == borderWidth);
  }

  @override
  int get hashCode => Object.hashAll(<Object?>[
    itemBackgroundColor,
    selectedBackgroundColor,
    disabledBackgroundColor,
    borderColor,
    selectedBorderColor,
    todayIndicatorColor,
    weekdayTextStyle,
    selectedWeekdayTextStyle,
    disabledWeekdayTextStyle,
    dayTextStyle,
    selectedDayTextStyle,
    disabledDayTextStyle,
    borderRadius,
    padding,
    itemPadding,
    tappableStyle,
    itemWidth,
    itemHeight,
    itemSpacing,
    borderWidth,
  ]);
}
