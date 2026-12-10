import 'dart:ui' show lerpDouble;

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/checkbox/tr_checkbox_style.dart';
import 'package:trama_ui/src/components/label/tr_label_style.dart';
import 'package:trama_ui/src/components/radio/tr_radio_style.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Estilização visual para [TrSelectGroup].
@immutable
class TrSelectGroupStyle {
  /// Cria um [TrSelectGroupStyle].
  const TrSelectGroupStyle({
    required this.itemSpacing,
    required this.labelStyle,
    required this.radioStyle,
    required this.checkboxStyle,
    required this.errorTextStyle,
  });

  /// Deriva um [TrSelectGroupStyle] padrão a partir de [theme].
  factory TrSelectGroupStyle.inherit(TrTheme theme) {
    final labelStyle = TrLabelStyle.inherit(theme);
    return TrSelectGroupStyle(
      itemSpacing: theme.spacing.sm,
      labelStyle: labelStyle,
      radioStyle: TrRadioStyle.inherit(theme),
      checkboxStyle: TrCheckboxStyle.inherit(theme),
      errorTextStyle: labelStyle.errorTextStyle,
    );
  }

  /// Espaçamento vertical entre as opções do grupo.
  final double itemSpacing;

  /// Estilo de rótulo encaminhado para [TrLabel].
  final TrLabelStyle labelStyle;

  /// Estilo de rádio encaminhado para os itens [TrRadio].
  final TrRadioStyle radioStyle;

  /// Estilo de checkbox encaminhado para os itens [TrCheckbox].
  final TrCheckboxStyle checkboxStyle;

  /// Estilo do texto de erro renderizado quando a validação falha.
  final TextStyle errorTextStyle;

  /// Retorna uma cópia deste estilo com os campos especificados substituídos.
  TrSelectGroupStyle copyWith({
    double? itemSpacing,
    TrLabelStyle? labelStyle,
    TrRadioStyle? radioStyle,
    TrCheckboxStyle? checkboxStyle,
    TextStyle? errorTextStyle,
  }) {
    return TrSelectGroupStyle(
      itemSpacing: itemSpacing ?? this.itemSpacing,
      labelStyle: labelStyle ?? this.labelStyle,
      radioStyle: radioStyle ?? this.radioStyle,
      checkboxStyle: checkboxStyle ?? this.checkboxStyle,
      errorTextStyle: errorTextStyle ?? this.errorTextStyle,
    );
  }

  /// Interpola linearmente entre este estilo e [other].
  TrSelectGroupStyle lerp(TrSelectGroupStyle? other, double t) {
    if (other == null) return this;
    return TrSelectGroupStyle(
      itemSpacing: lerpDouble(itemSpacing, other.itemSpacing, t)!,
      labelStyle: TrLabelStyle.lerp(labelStyle, other.labelStyle, t),
      radioStyle: TrRadioStyle.lerp(radioStyle, other.radioStyle, t),
      checkboxStyle: TrCheckboxStyle.lerp(
        checkboxStyle,
        other.checkboxStyle,
        t,
      ),
      errorTextStyle: TextStyle.lerp(errorTextStyle, other.errorTextStyle, t)!,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TrSelectGroupStyle &&
        other.itemSpacing == itemSpacing &&
        other.labelStyle == labelStyle &&
        other.radioStyle == radioStyle &&
        other.checkboxStyle == checkboxStyle &&
        other.errorTextStyle == errorTextStyle;
  }

  @override
  int get hashCode => Object.hash(
    itemSpacing,
    labelStyle,
    radioStyle,
    checkboxStyle,
    errorTextStyle,
  );
}
