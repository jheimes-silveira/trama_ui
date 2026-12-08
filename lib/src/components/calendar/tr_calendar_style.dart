import 'dart:ui' show lerpDouble;

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/tappable/tappable.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Configuração de estilização visual para [TrCalendar].
@immutable
final class TrCalendarStyle {
  /// Cria um [TrCalendarStyle].
  const TrCalendarStyle({
    required this.backgroundColor,
    required this.borderColor,
    required this.borderRadius,
    required this.padding,
    required this.headerTextStyle,
    required this.weekdayTextStyle,
    required this.dayTextStyle,
    required this.selectedDayTextStyle,
    required this.rangeDayTextStyle,
    required this.disabledDayTextStyle,
    required this.selectedDayBackgroundColor,
    required this.rangeDayBackgroundColor,
    required this.todayBorderColor,
    required this.headerIconColor,
    required this.dayBorderRadius,
    required this.tappableStyle,
    this.borderWidth = 1.0,
    this.headerIconSize = 18.0,
    this.dayExtent = 38.0,
    this.headerSpacing = 12.0,
    this.gridSpacing = 4.0,
  }) : assert(borderWidth >= 0.0, 'borderWidth must not be negative'),
       assert(headerIconSize >= 0.0, 'headerIconSize must not be negative'),
       assert(dayExtent > 0.0, 'dayExtent must be strictly positive'),
       assert(headerSpacing >= 0.0, 'headerSpacing must not be negative'),
       assert(gridSpacing >= 0.0, 'gridSpacing must not be negative');

  /// Deriva um [TrCalendarStyle] a partir de [theme].
  factory TrCalendarStyle.inherit(TrTheme theme) {
    final colors = theme.colors;
    return TrCalendarStyle(
      backgroundColor: colors.surface,
      borderColor: colors.outlineVariant,
      borderWidth: theme.borderWidth,
      borderRadius: theme.borderRadius.md,
      padding: EdgeInsets.all(theme.spacing.md),
      headerTextStyle: theme.typography.titleSmall.copyWith(
        color: colors.onSurface,
        fontWeight: FontWeight.w600,
      ),
      weekdayTextStyle: theme.typography.labelSmall.copyWith(
        color: colors.onSurfaceVariant,
        fontWeight: FontWeight.w600,
      ),
      dayTextStyle: theme.typography.bodySmall.copyWith(
        color: colors.onSurface,
        fontWeight: FontWeight.w500,
      ),
      selectedDayTextStyle: theme.typography.bodySmall.copyWith(
        color: colors.onPrimary,
        fontWeight: FontWeight.w600,
      ),
      rangeDayTextStyle: theme.typography.bodySmall.copyWith(
        color: colors.onPrimaryContainer,
        fontWeight: FontWeight.w500,
      ),
      disabledDayTextStyle: theme.typography.bodySmall.copyWith(
        color: colors.disabled,
      ),
      selectedDayBackgroundColor: colors.primary,
      rangeDayBackgroundColor: colors.primaryContainer,
      todayBorderColor: colors.primary,
      headerIconColor: colors.onSurface,
      dayBorderRadius: theme.borderRadius.sm,
      tappableStyle: TrTappableStyle.inherit(theme),
      headerSpacing: theme.spacing.sm,
      gridSpacing: theme.spacing.xxs,
    );
  }

  /// Cor de fundo da superfície do contêiner do calendário.
  final Color backgroundColor;

  /// Cor do traço da borda do contêiner do calendário.
  final Color borderColor;

  /// Espessura do traço da borda em pixels lógicos.
  final double borderWidth;

  /// Raio de borda externo do contêiner do calendário.
  final BorderRadiusGeometry borderRadius;

  /// Preenchimento interno ao redor do cabeçalho e da grade do calendário.
  final EdgeInsetsGeometry padding;

  /// Estilo de texto aplicado ao botão de cabeçalho de mês/ano.
  final TextStyle headerTextStyle;

  /// Estilo de texto aplicado aos cabeçalhos localizados das colunas de dias da semana.
  final TextStyle weekdayTextStyle;

  /// Estilo de texto aplicado a dias selecionáveis não selecionados.
  final TextStyle dayTextStyle;

  /// Estilo de texto aplicado a dias selecionados.
  final TextStyle selectedDayTextStyle;

  /// Estilo de texto aplicado a dias estritamente dentro de um intervalo selecionado.
  final TextStyle rangeDayTextStyle;

  /// Estilo de texto aplicado a dias desabilitados/não selecionáveis.
  final TextStyle disabledDayTextStyle;

  /// Cor de preenchimento das células de dias selecionados.
  final Color selectedDayBackgroundColor;

  /// Cor de preenchimento dos dias intermediários dentro de um intervalo selecionado.
  final Color rangeDayBackgroundColor;

  /// Cor da borda de contorno que destaca a data de referência `today`.
  final Color todayBorderColor;

  /// Cor dos ícones dos botões de navegação anterior/próximo.
  final Color headerIconColor;

  /// Raio de borda das células individuais de dia/mês/ano.
  final BorderRadiusGeometry dayBorderRadius;

  /// Configuração de estado de interação aplicada às células interativas e aos
  /// controles do cabeçalho.
  final TrTappableStyle tappableStyle;

  /// Tamanho do ícone dos botões de navegação do cabeçalho.
  final double headerIconSize;

  /// Altura fixa de cada célula de linha de dia.
  final double dayExtent;

  /// Espaçamento vertical abaixo do cabeçalho e das linhas de dias da semana.
  final double headerSpacing;

  /// Espaçamento vertical entre as linhas da grade do calendário.
  final double gridSpacing;

  /// Retorna uma cópia deste estilo com os campos informados substituídos.
  TrCalendarStyle copyWith({
    Color? backgroundColor,
    Color? borderColor,
    double? borderWidth,
    BorderRadiusGeometry? borderRadius,
    EdgeInsetsGeometry? padding,
    TextStyle? headerTextStyle,
    TextStyle? weekdayTextStyle,
    TextStyle? dayTextStyle,
    TextStyle? selectedDayTextStyle,
    TextStyle? rangeDayTextStyle,
    TextStyle? disabledDayTextStyle,
    Color? selectedDayBackgroundColor,
    Color? rangeDayBackgroundColor,
    Color? todayBorderColor,
    Color? headerIconColor,
    BorderRadiusGeometry? dayBorderRadius,
    TrTappableStyle? tappableStyle,
    double? headerIconSize,
    double? dayExtent,
    double? headerSpacing,
    double? gridSpacing,
  }) {
    return TrCalendarStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      borderColor: borderColor ?? this.borderColor,
      borderWidth: borderWidth ?? this.borderWidth,
      borderRadius: borderRadius ?? this.borderRadius,
      padding: padding ?? this.padding,
      headerTextStyle: headerTextStyle ?? this.headerTextStyle,
      weekdayTextStyle: weekdayTextStyle ?? this.weekdayTextStyle,
      dayTextStyle: dayTextStyle ?? this.dayTextStyle,
      selectedDayTextStyle: selectedDayTextStyle ?? this.selectedDayTextStyle,
      rangeDayTextStyle: rangeDayTextStyle ?? this.rangeDayTextStyle,
      disabledDayTextStyle: disabledDayTextStyle ?? this.disabledDayTextStyle,
      selectedDayBackgroundColor:
          selectedDayBackgroundColor ?? this.selectedDayBackgroundColor,
      rangeDayBackgroundColor:
          rangeDayBackgroundColor ?? this.rangeDayBackgroundColor,
      todayBorderColor: todayBorderColor ?? this.todayBorderColor,
      headerIconColor: headerIconColor ?? this.headerIconColor,
      dayBorderRadius: dayBorderRadius ?? this.dayBorderRadius,
      tappableStyle: tappableStyle ?? this.tappableStyle,
      headerIconSize: headerIconSize ?? this.headerIconSize,
      dayExtent: dayExtent ?? this.dayExtent,
      headerSpacing: headerSpacing ?? this.headerSpacing,
      gridSpacing: gridSpacing ?? this.gridSpacing,
    );
  }

  /// Interpola linearmente entre duas instâncias de [TrCalendarStyle].
  static TrCalendarStyle lerp(TrCalendarStyle a, TrCalendarStyle b, double t) {
    return TrCalendarStyle(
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
      headerTextStyle:
          TextStyle.lerp(a.headerTextStyle, b.headerTextStyle, t) ??
          a.headerTextStyle,
      weekdayTextStyle:
          TextStyle.lerp(a.weekdayTextStyle, b.weekdayTextStyle, t) ??
          a.weekdayTextStyle,
      dayTextStyle:
          TextStyle.lerp(a.dayTextStyle, b.dayTextStyle, t) ?? a.dayTextStyle,
      selectedDayTextStyle:
          TextStyle.lerp(a.selectedDayTextStyle, b.selectedDayTextStyle, t) ??
          a.selectedDayTextStyle,
      rangeDayTextStyle:
          TextStyle.lerp(a.rangeDayTextStyle, b.rangeDayTextStyle, t) ??
          a.rangeDayTextStyle,
      disabledDayTextStyle:
          TextStyle.lerp(a.disabledDayTextStyle, b.disabledDayTextStyle, t) ??
          a.disabledDayTextStyle,
      selectedDayBackgroundColor:
          Color.lerp(
            a.selectedDayBackgroundColor,
            b.selectedDayBackgroundColor,
            t,
          ) ??
          a.selectedDayBackgroundColor,
      rangeDayBackgroundColor:
          Color.lerp(a.rangeDayBackgroundColor, b.rangeDayBackgroundColor, t) ??
          a.rangeDayBackgroundColor,
      todayBorderColor:
          Color.lerp(a.todayBorderColor, b.todayBorderColor, t) ??
          a.todayBorderColor,
      headerIconColor:
          Color.lerp(a.headerIconColor, b.headerIconColor, t) ??
          a.headerIconColor,
      dayBorderRadius:
          BorderRadiusGeometry.lerp(a.dayBorderRadius, b.dayBorderRadius, t) ??
          a.dayBorderRadius,
      tappableStyle: t < 0.5 ? a.tappableStyle : b.tappableStyle,
      headerIconSize:
          lerpDouble(a.headerIconSize, b.headerIconSize, t) ?? a.headerIconSize,
      dayExtent: lerpDouble(a.dayExtent, b.dayExtent, t) ?? a.dayExtent,
      headerSpacing:
          lerpDouble(a.headerSpacing, b.headerSpacing, t) ?? a.headerSpacing,
      gridSpacing: lerpDouble(a.gridSpacing, b.gridSpacing, t) ?? a.gridSpacing,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrCalendarStyle &&
            other.backgroundColor == backgroundColor &&
            other.borderColor == borderColor &&
            other.borderWidth == borderWidth &&
            other.borderRadius == borderRadius &&
            other.padding == padding &&
            other.headerTextStyle == headerTextStyle &&
            other.weekdayTextStyle == weekdayTextStyle &&
            other.dayTextStyle == dayTextStyle &&
            other.selectedDayTextStyle == selectedDayTextStyle &&
            other.rangeDayTextStyle == rangeDayTextStyle &&
            other.disabledDayTextStyle == disabledDayTextStyle &&
            other.selectedDayBackgroundColor == selectedDayBackgroundColor &&
            other.rangeDayBackgroundColor == rangeDayBackgroundColor &&
            other.todayBorderColor == todayBorderColor &&
            other.headerIconColor == headerIconColor &&
            other.dayBorderRadius == dayBorderRadius &&
            other.tappableStyle == tappableStyle &&
            other.headerIconSize == headerIconSize &&
            other.dayExtent == dayExtent &&
            other.headerSpacing == headerSpacing &&
            other.gridSpacing == gridSpacing);
  }

  @override
  int get hashCode => Object.hashAll(<Object?>[
    backgroundColor,
    borderColor,
    borderWidth,
    borderRadius,
    padding,
    headerTextStyle,
    weekdayTextStyle,
    dayTextStyle,
    selectedDayTextStyle,
    rangeDayTextStyle,
    disabledDayTextStyle,
    selectedDayBackgroundColor,
    rangeDayBackgroundColor,
    todayBorderColor,
    headerIconColor,
    dayBorderRadius,
    tappableStyle,
    headerIconSize,
    dayExtent,
    headerSpacing,
    gridSpacing,
  ]);
}
