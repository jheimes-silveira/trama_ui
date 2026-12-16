import 'dart:ui' show lerpDouble;

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Configuração de estilo visual para o `TrScheduler`.
///
/// Derive com `TrSchedulerStyle.inherit(theme)` e personalize com `copyWith`:
///
/// ```dart
/// final style = TrSchedulerStyle.inherit(TrTheme.of(context)).copyWith(
///   eventBorderRadius: BorderRadius.circular(12),
/// );
/// ```
@immutable
final class TrSchedulerStyle {
  /// Cria um [TrSchedulerStyle].
  const TrSchedulerStyle({
    required this.backgroundColor,
    required this.headerBackgroundColor,
    required this.allDayBackgroundColor,
    required this.gridLineColor,
    required this.todayIndicatorColor,
    required this.timeIndicatorColor,
    required this.eventBackgroundColor,
    required this.eventSelectedBorderColor,
    required this.weekdayTextStyle,
    required this.dayNumberTextStyle,
    required this.todayDayNumberTextStyle,
    required this.hourTextStyle,
    required this.eventTitleTextStyle,
    required this.eventTimeTextStyle,
    required this.allDayTextStyle,
    required this.monthCellTextStyle,
    required this.eventBorderRadius,
    required this.eventPadding,
    this.headerHeight = 56.0,
    this.timeGutterWidth = 52.0,
    this.borderWidth = 1.0,
  }) : assert(headerHeight > 0, 'headerHeight must be strictly positive'),
       assert(timeGutterWidth > 0, 'timeGutterWidth must be strictly positive'),
       assert(borderWidth >= 0, 'borderWidth must not be negative');

  /// Deriva um [TrSchedulerStyle] a partir dos tokens de [theme].
  factory TrSchedulerStyle.inherit(TrTheme theme) {
    final colors = theme.colors;
    return TrSchedulerStyle(
      backgroundColor: colors.surface,
      headerBackgroundColor: colors.surface,
      allDayBackgroundColor: colors.surfaceVariant,
      gridLineColor: colors.outlineVariant,
      todayIndicatorColor: colors.primary,
      timeIndicatorColor: colors.error,
      eventBackgroundColor: colors.primaryContainer,
      eventSelectedBorderColor: colors.primary,
      weekdayTextStyle: theme.typography.labelSmall.copyWith(
        color: colors.onSurfaceVariant,
      ),
      dayNumberTextStyle: theme.typography.titleSmall.copyWith(
        color: colors.onSurface,
        fontWeight: FontWeight.w600,
      ),
      todayDayNumberTextStyle: theme.typography.titleSmall.copyWith(
        color: colors.onPrimary,
        fontWeight: FontWeight.w700,
      ),
      hourTextStyle: theme.typography.labelSmall.copyWith(
        color: colors.onSurfaceVariant,
      ),
      eventTitleTextStyle: theme.typography.labelMedium.copyWith(
        color: colors.onPrimaryContainer,
        fontWeight: FontWeight.w600,
      ),
      eventTimeTextStyle: theme.typography.labelSmall.copyWith(
        color: colors.onPrimaryContainer,
      ),
      allDayTextStyle: theme.typography.labelSmall.copyWith(
        color: colors.onSurfaceVariant,
        fontWeight: FontWeight.w600,
      ),
      monthCellTextStyle: theme.typography.labelSmall.copyWith(
        color: colors.onPrimaryContainer,
      ),
      eventBorderRadius: theme.borderRadius.sm,
      eventPadding: EdgeInsets.symmetric(
        horizontal: theme.spacing.xs,
        vertical: theme.spacing.xxs,
      ),
      borderWidth: theme.borderWidth,
    );
  }

  /// Cor de fundo da grade do scheduler.
  final Color backgroundColor;

  /// Cor de fundo do cabeçalho de dias/horas.
  final Color headerBackgroundColor;

  /// Cor de fundo da faixa de eventos de dia inteiro.
  final Color allDayBackgroundColor;

  /// Cor das linhas da grade (horas e divisores de dia).
  final Color gridLineColor;

  /// Cor do destaque do dia atual (círculo do número do dia).
  final Color todayIndicatorColor;

  /// Cor da linha do horário atual ("agora") na grade horária.
  final Color timeIndicatorColor;

  /// Cor padrão dos blocos de evento (quando o evento não define `color`).
  final Color eventBackgroundColor;

  /// Cor da borda do evento selecionado/focado.
  final Color eventSelectedBorderColor;

  /// Estilo do rótulo abreviado do dia da semana no cabeçalho.
  final TextStyle weekdayTextStyle;

  /// Estilo do número do dia no cabeçalho.
  final TextStyle dayNumberTextStyle;

  /// Estilo do número do dia quando é hoje (sobre [todayIndicatorColor]).
  final TextStyle todayDayNumberTextStyle;

  /// Estilo dos rótulos de hora na lateral da grade.
  final TextStyle hourTextStyle;

  /// Estilo do título dentro do bloco de evento.
  final TextStyle eventTitleTextStyle;

  /// Estilo do intervalo de horários dentro do bloco de evento.
  final TextStyle eventTimeTextStyle;

  /// Estilo dos blocos de dia inteiro.
  final TextStyle allDayTextStyle;

  /// Estilo dos mini-blocos de evento na vista mensal.
  final TextStyle monthCellTextStyle;

  /// Raio de borda dos blocos de evento.
  final BorderRadiusGeometry eventBorderRadius;

  /// Preenchimento interno dos blocos de evento.
  final EdgeInsetsGeometry eventPadding;

  /// Altura do cabeçalho de dias (vista multi-dia/dia).
  final double headerHeight;

  /// Largura da coluna de horários à esquerda da grade.
  final double timeGutterWidth;

  /// Espessura das linhas da grade.
  final double borderWidth;

  /// Retorna uma cópia deste estilo com os campos fornecidos substituídos.
  TrSchedulerStyle copyWith({
    Color? backgroundColor,
    Color? headerBackgroundColor,
    Color? allDayBackgroundColor,
    Color? gridLineColor,
    Color? todayIndicatorColor,
    Color? timeIndicatorColor,
    Color? eventBackgroundColor,
    Color? eventSelectedBorderColor,
    TextStyle? weekdayTextStyle,
    TextStyle? dayNumberTextStyle,
    TextStyle? todayDayNumberTextStyle,
    TextStyle? hourTextStyle,
    TextStyle? eventTitleTextStyle,
    TextStyle? eventTimeTextStyle,
    TextStyle? allDayTextStyle,
    TextStyle? monthCellTextStyle,
    BorderRadiusGeometry? eventBorderRadius,
    EdgeInsetsGeometry? eventPadding,
    double? headerHeight,
    double? timeGutterWidth,
    double? borderWidth,
  }) {
    return TrSchedulerStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      headerBackgroundColor:
          headerBackgroundColor ?? this.headerBackgroundColor,
      allDayBackgroundColor:
          allDayBackgroundColor ?? this.allDayBackgroundColor,
      gridLineColor: gridLineColor ?? this.gridLineColor,
      todayIndicatorColor: todayIndicatorColor ?? this.todayIndicatorColor,
      timeIndicatorColor: timeIndicatorColor ?? this.timeIndicatorColor,
      eventBackgroundColor: eventBackgroundColor ?? this.eventBackgroundColor,
      eventSelectedBorderColor:
          eventSelectedBorderColor ?? this.eventSelectedBorderColor,
      weekdayTextStyle: weekdayTextStyle ?? this.weekdayTextStyle,
      dayNumberTextStyle: dayNumberTextStyle ?? this.dayNumberTextStyle,
      todayDayNumberTextStyle:
          todayDayNumberTextStyle ?? this.todayDayNumberTextStyle,
      hourTextStyle: hourTextStyle ?? this.hourTextStyle,
      eventTitleTextStyle: eventTitleTextStyle ?? this.eventTitleTextStyle,
      eventTimeTextStyle: eventTimeTextStyle ?? this.eventTimeTextStyle,
      allDayTextStyle: allDayTextStyle ?? this.allDayTextStyle,
      monthCellTextStyle: monthCellTextStyle ?? this.monthCellTextStyle,
      eventBorderRadius: eventBorderRadius ?? this.eventBorderRadius,
      eventPadding: eventPadding ?? this.eventPadding,
      headerHeight: headerHeight ?? this.headerHeight,
      timeGutterWidth: timeGutterWidth ?? this.timeGutterWidth,
      borderWidth: borderWidth ?? this.borderWidth,
    );
  }

  /// Interpola linearmente entre dois [TrSchedulerStyle].
  static TrSchedulerStyle lerp(
    TrSchedulerStyle a,
    TrSchedulerStyle b,
    double t,
  ) {
    return TrSchedulerStyle(
      backgroundColor:
          Color.lerp(a.backgroundColor, b.backgroundColor, t) ??
          a.backgroundColor,
      headerBackgroundColor:
          Color.lerp(a.headerBackgroundColor, b.headerBackgroundColor, t) ??
          a.headerBackgroundColor,
      allDayBackgroundColor:
          Color.lerp(a.allDayBackgroundColor, b.allDayBackgroundColor, t) ??
          a.allDayBackgroundColor,
      gridLineColor:
          Color.lerp(a.gridLineColor, b.gridLineColor, t) ?? a.gridLineColor,
      todayIndicatorColor:
          Color.lerp(a.todayIndicatorColor, b.todayIndicatorColor, t) ??
          a.todayIndicatorColor,
      timeIndicatorColor:
          Color.lerp(a.timeIndicatorColor, b.timeIndicatorColor, t) ??
          a.timeIndicatorColor,
      eventBackgroundColor:
          Color.lerp(a.eventBackgroundColor, b.eventBackgroundColor, t) ??
          a.eventBackgroundColor,
      eventSelectedBorderColor:
          Color.lerp(
            a.eventSelectedBorderColor,
            b.eventSelectedBorderColor,
            t,
          ) ??
          a.eventSelectedBorderColor,
      weekdayTextStyle:
          TextStyle.lerp(a.weekdayTextStyle, b.weekdayTextStyle, t) ??
          a.weekdayTextStyle,
      dayNumberTextStyle:
          TextStyle.lerp(a.dayNumberTextStyle, b.dayNumberTextStyle, t) ??
          a.dayNumberTextStyle,
      todayDayNumberTextStyle:
          TextStyle.lerp(
            a.todayDayNumberTextStyle,
            b.todayDayNumberTextStyle,
            t,
          ) ??
          a.todayDayNumberTextStyle,
      hourTextStyle:
          TextStyle.lerp(a.hourTextStyle, b.hourTextStyle, t) ??
          a.hourTextStyle,
      eventTitleTextStyle:
          TextStyle.lerp(a.eventTitleTextStyle, b.eventTitleTextStyle, t) ??
          a.eventTitleTextStyle,
      eventTimeTextStyle:
          TextStyle.lerp(a.eventTimeTextStyle, b.eventTimeTextStyle, t) ??
          a.eventTimeTextStyle,
      allDayTextStyle:
          TextStyle.lerp(a.allDayTextStyle, b.allDayTextStyle, t) ??
          a.allDayTextStyle,
      monthCellTextStyle:
          TextStyle.lerp(a.monthCellTextStyle, b.monthCellTextStyle, t) ??
          a.monthCellTextStyle,
      eventBorderRadius:
          BorderRadiusGeometry.lerp(
            a.eventBorderRadius,
            b.eventBorderRadius,
            t,
          ) ??
          a.eventBorderRadius,
      eventPadding:
          EdgeInsetsGeometry.lerp(a.eventPadding, b.eventPadding, t) ??
          a.eventPadding,
      headerHeight:
          lerpDouble(a.headerHeight, b.headerHeight, t) ?? a.headerHeight,
      timeGutterWidth:
          lerpDouble(a.timeGutterWidth, b.timeGutterWidth, t) ??
          a.timeGutterWidth,
      borderWidth: lerpDouble(a.borderWidth, b.borderWidth, t) ?? a.borderWidth,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrSchedulerStyle &&
            other.backgroundColor == backgroundColor &&
            other.headerBackgroundColor == headerBackgroundColor &&
            other.allDayBackgroundColor == allDayBackgroundColor &&
            other.gridLineColor == gridLineColor &&
            other.todayIndicatorColor == todayIndicatorColor &&
            other.timeIndicatorColor == timeIndicatorColor &&
            other.eventBackgroundColor == eventBackgroundColor &&
            other.eventSelectedBorderColor == eventSelectedBorderColor &&
            other.weekdayTextStyle == weekdayTextStyle &&
            other.dayNumberTextStyle == dayNumberTextStyle &&
            other.todayDayNumberTextStyle == todayDayNumberTextStyle &&
            other.hourTextStyle == hourTextStyle &&
            other.eventTitleTextStyle == eventTitleTextStyle &&
            other.eventTimeTextStyle == eventTimeTextStyle &&
            other.allDayTextStyle == allDayTextStyle &&
            other.monthCellTextStyle == monthCellTextStyle &&
            other.eventBorderRadius == eventBorderRadius &&
            other.eventPadding == eventPadding &&
            other.headerHeight == headerHeight &&
            other.timeGutterWidth == timeGutterWidth &&
            other.borderWidth == borderWidth);
  }

  @override
  int get hashCode => Object.hashAll(<Object?>[
    backgroundColor,
    headerBackgroundColor,
    allDayBackgroundColor,
    gridLineColor,
    todayIndicatorColor,
    timeIndicatorColor,
    eventBackgroundColor,
    eventSelectedBorderColor,
    weekdayTextStyle,
    dayNumberTextStyle,
    todayDayNumberTextStyle,
    hourTextStyle,
    eventTitleTextStyle,
    eventTimeTextStyle,
    allDayTextStyle,
    monthCellTextStyle,
    eventBorderRadius,
    eventPadding,
    headerHeight,
    timeGutterWidth,
    borderWidth,
  ]);
}
