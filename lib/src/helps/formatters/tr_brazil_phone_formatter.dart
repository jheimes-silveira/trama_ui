import 'package:flutter/services.dart';
import 'package:trama_ui/src/helps/extensions/tr_string_extensions.dart';

/// Formatter para telefones brasileiros (10 dígitos fixo ou 11 dígitos celular).
class TrBrazilPhoneTextInputFormatter extends TextInputFormatter {
  const TrBrazilPhoneTextInputFormatter();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final formatted = newValue.text.formattedBrazilPhone;
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}
