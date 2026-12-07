import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/popover/tr_popover_style.dart';
import 'package:trama_ui/src/components/text_field/tr_text_field_style.dart';
import 'package:trama_ui/src/components/time_picker/tr_time_picker_style.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Tokens de estilização visual para [TrTimeField].
@immutable
class TrTimeFieldStyle {
  /// Cria um [TrTimeFieldStyle].
  const TrTimeFieldStyle({
    required this.textFieldStyle,
    required this.timePickerStyle,
    required this.popoverStyle,
    required this.popoverWidth,
  });

  /// Deriva um [TrTimeFieldStyle] a partir de [theme].
  factory TrTimeFieldStyle.inherit(TrTheme theme) {
    return TrTimeFieldStyle(
      textFieldStyle: TrTextFieldStyle.inherit(theme),
      timePickerStyle: TrTimePickerStyle.inherit(theme),
      popoverStyle: TrPopoverStyle.inherit(theme),
      popoverWidth: 240,
    );
  }

  /// Estilização para o [TrTextField] subjacente.
  final TrTextFieldStyle textFieldStyle;

  /// Estilização para o [TrTimePicker] do popover.
  final TrTimePickerStyle timePickerStyle;

  /// Estilização para a superfície do [TrPopover] ancorado.
  final TrPopoverStyle popoverStyle;

  /// Largura da superfície do popover do seletor de horário.
  final double popoverWidth;

  /// Retorna uma cópia com propriedades substituídas seletivamente.
  TrTimeFieldStyle copyWith({
    TrTextFieldStyle? textFieldStyle,
    TrTimePickerStyle? timePickerStyle,
    TrPopoverStyle? popoverStyle,
    double? popoverWidth,
  }) {
    return TrTimeFieldStyle(
      textFieldStyle: textFieldStyle ?? this.textFieldStyle,
      timePickerStyle: timePickerStyle ?? this.timePickerStyle,
      popoverStyle: popoverStyle ?? this.popoverStyle,
      popoverWidth: popoverWidth ?? this.popoverWidth,
    );
  }

  /// Interpola linearmente entre duas instâncias de [TrTimeFieldStyle].
  static TrTimeFieldStyle lerp(
    TrTimeFieldStyle a,
    TrTimeFieldStyle b,
    double t,
  ) {
    return TrTimeFieldStyle(
      textFieldStyle: TrTextFieldStyle.lerp(
        a.textFieldStyle,
        b.textFieldStyle,
        t,
      ),
      timePickerStyle: TrTimePickerStyle.lerp(
        a.timePickerStyle,
        b.timePickerStyle,
        t,
      ),
      popoverStyle: TrPopoverStyle.lerp(a.popoverStyle, b.popoverStyle, t),
      popoverWidth:
          lerpDouble(a.popoverWidth, b.popoverWidth, t) ?? b.popoverWidth,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrTimeFieldStyle &&
            other.textFieldStyle == textFieldStyle &&
            other.timePickerStyle == timePickerStyle &&
            other.popoverStyle == popoverStyle &&
            other.popoverWidth == popoverWidth);
  }

  @override
  int get hashCode =>
      Object.hash(textFieldStyle, timePickerStyle, popoverStyle, popoverWidth);
}
