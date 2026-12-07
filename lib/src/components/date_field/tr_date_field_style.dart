import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/calendar/tr_calendar_style.dart';
import 'package:trama_ui/src/components/popover/tr_popover_style.dart';
import 'package:trama_ui/src/components/text_field/tr_text_field_style.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Tokens de estilização visual para [TrDateField].
@immutable
class TrDateFieldStyle {
  /// Cria um [TrDateFieldStyle].
  const TrDateFieldStyle({
    required this.textFieldStyle,
    required this.calendarStyle,
    required this.popoverStyle,
    required this.popoverWidth,
  });

  /// Deriva um [TrDateFieldStyle] a partir de [theme].
  factory TrDateFieldStyle.inherit(TrTheme theme) {
    return TrDateFieldStyle(
      textFieldStyle: TrTextFieldStyle.inherit(theme),
      calendarStyle: TrCalendarStyle.inherit(theme),
      popoverStyle: TrPopoverStyle.inherit(theme),
      popoverWidth: 320,
    );
  }

  /// Estilização para o [TrTextField] subjacente.
  final TrTextFieldStyle textFieldStyle;

  /// Estilização para o [TrCalendar] do popover.
  final TrCalendarStyle calendarStyle;

  /// Estilização para a superfície ancorada do [TrPopover].
  final TrPopoverStyle popoverStyle;

  /// Largura da superfície do popover de calendário.
  final double popoverWidth;

  /// Retorna uma cópia com propriedades substituídas seletivamente.
  TrDateFieldStyle copyWith({
    TrTextFieldStyle? textFieldStyle,
    TrCalendarStyle? calendarStyle,
    TrPopoverStyle? popoverStyle,
    double? popoverWidth,
  }) {
    return TrDateFieldStyle(
      textFieldStyle: textFieldStyle ?? this.textFieldStyle,
      calendarStyle: calendarStyle ?? this.calendarStyle,
      popoverStyle: popoverStyle ?? this.popoverStyle,
      popoverWidth: popoverWidth ?? this.popoverWidth,
    );
  }

  /// Interpola linearmente entre duas instâncias de [TrDateFieldStyle].
  static TrDateFieldStyle lerp(
    TrDateFieldStyle a,
    TrDateFieldStyle b,
    double t,
  ) {
    return TrDateFieldStyle(
      textFieldStyle: TrTextFieldStyle.lerp(
        a.textFieldStyle,
        b.textFieldStyle,
        t,
      ),
      calendarStyle: TrCalendarStyle.lerp(a.calendarStyle, b.calendarStyle, t),
      popoverStyle: TrPopoverStyle.lerp(a.popoverStyle, b.popoverStyle, t),
      popoverWidth:
          lerpDouble(a.popoverWidth, b.popoverWidth, t) ?? b.popoverWidth,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrDateFieldStyle &&
            other.textFieldStyle == textFieldStyle &&
            other.calendarStyle == calendarStyle &&
            other.popoverStyle == popoverStyle &&
            other.popoverWidth == popoverWidth);
  }

  @override
  int get hashCode =>
      Object.hash(textFieldStyle, calendarStyle, popoverStyle, popoverWidth);
}
