import 'package:flutter/services.dart';
import 'package:trama_ui/src/helps/extensions/tr_string_extensions.dart';

/// Formatador dinâmico para CPF (até 11 dígitos) ou CNPJ (12 a 14 dígitos).
class TrBrazilCpfCnpjTextInputFormatter extends TextInputFormatter {
  const TrBrazilCpfCnpjTextInputFormatter();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final formatted = newValue.text.formattedCpfOrCnpj;
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}
