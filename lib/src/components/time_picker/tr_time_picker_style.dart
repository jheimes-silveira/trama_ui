import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/picker/tr_picker_style.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Tokens de estilização visual para [TrTimePicker].
@immutable
class TrTimePickerStyle {
  /// Cria um [TrTimePickerStyle].
  const TrTimePickerStyle({
    required this.pickerStyle,
    required this.padding,
    required this.separatorTextStyle,
  });

  /// Deriva um [TrTimePickerStyle] a partir de [theme].
  factory TrTimePickerStyle.inherit(TrTheme theme) {
    return TrTimePickerStyle(
      pickerStyle: TrPickerStyle.inherit(theme),
      padding: EdgeInsets.all(theme.spacing.sm),
      separatorTextStyle: theme.typography.titleMedium.copyWith(
        color: theme.colors.onSurfaceVariant,
      ),
    );
  }

  /// [TrPickerStyle] subjacente aplicado às roletas de hora/minuto/período.
  final TrPickerStyle pickerStyle;

  /// Preenchimento externo ao redor das roletas do seletor de horário.
  final EdgeInsetsGeometry padding;

  /// Estilo de texto para os separadores de horário (`:`).
  final TextStyle separatorTextStyle;

  /// Retorna uma cópia com propriedades substituídas seletivamente.
  TrTimePickerStyle copyWith({
    TrPickerStyle? pickerStyle,
    EdgeInsetsGeometry? padding,
    TextStyle? separatorTextStyle,
  }) {
    return TrTimePickerStyle(
      pickerStyle: pickerStyle ?? this.pickerStyle,
      padding: padding ?? this.padding,
      separatorTextStyle: separatorTextStyle ?? this.separatorTextStyle,
    );
  }

  /// Interpola linearmente entre duas instâncias de [TrTimePickerStyle].
  static TrTimePickerStyle lerp(
    TrTimePickerStyle a,
    TrTimePickerStyle b,
    double t,
  ) {
    return TrTimePickerStyle(
      pickerStyle: TrPickerStyle.lerp(a.pickerStyle, b.pickerStyle, t),
      padding: EdgeInsetsGeometry.lerp(a.padding, b.padding, t) ?? b.padding,
      separatorTextStyle:
          TextStyle.lerp(a.separatorTextStyle, b.separatorTextStyle, t) ??
          b.separatorTextStyle,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrTimePickerStyle &&
            other.pickerStyle == pickerStyle &&
            other.padding == padding &&
            other.separatorTextStyle == separatorTextStyle);
  }

  @override
  int get hashCode => Object.hash(pickerStyle, padding, separatorTextStyle);
}
