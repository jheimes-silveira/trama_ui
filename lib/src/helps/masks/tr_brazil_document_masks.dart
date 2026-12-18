import 'package:flutter/services.dart';

/// Formatador de texto nativo e leve baseado em máscara (ex.: `###.###.###-##`).
class TrMaskTextInputFormatter extends TextInputFormatter {
  TrMaskTextInputFormatter({
    required this.mask,
    Map<String, RegExp>? filter,
    String? initialText,
  }) : filter = filter ?? {'#': RegExp('[0-9]')},
       _maskedText = '',
       _unmaskedText = '' {
    if (initialText != null && initialText.isNotEmpty) {
      formatEditUpdate(
        TextEditingValue.empty,
        TextEditingValue(text: initialText),
      );
    }
  }

  /// Padrão da máscara (ex.: `'###.###.###-##'`).
  final String mask;

  /// Mapa de caracteres curinga da máscara para expressões regulares aceitas.
  final Map<String, RegExp> filter;

  String _maskedText;
  String _unmaskedText;

  /// Texto atual com a máscara aplicada.
  String getMaskedText() => _maskedText;

  /// Texto atual contendo apenas os caracteres capturados pelos filtros.
  String getUnmaskedText() => _unmaskedText;

  /// Indica se todos os placeholders da máscara foram preenchidos.
  bool isFill() => _maskedText.length == mask.length;

  /// Limpa o estado interno do formatador.
  void clear() {
    _maskedText = '';
    _unmaskedText = '';
  }

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final raw = newValue.text;
    final maskedBuffer = StringBuffer();
    final unmaskedBuffer = StringBuffer();

    var rawIndex = 0;
    for (var maskIndex = 0; maskIndex < mask.length; maskIndex++) {
      if (rawIndex >= raw.length) break;

      final maskChar = mask[maskIndex];
      final regex = filter[maskChar];

      if (regex != null) {
        while (rawIndex < raw.length && !regex.hasMatch(raw[rawIndex])) {
          rawIndex++;
        }
        if (rawIndex >= raw.length) break;

        final matchedChar = raw[rawIndex];
        maskedBuffer.write(matchedChar);
        unmaskedBuffer.write(matchedChar);
        rawIndex++;
      } else {
        if (raw[rawIndex] == maskChar) {
          rawIndex++;
        }
        maskedBuffer.write(maskChar);
      }
    }

    _maskedText = maskedBuffer.toString();
    _unmaskedText = unmaskedBuffer.toString();

    return TextEditingValue(
      text: _maskedText,
      selection: TextSelection.collapsed(offset: _maskedText.length),
    );
  }
}

/// Máscaras de documentos e campos brasileiros para uso com inputs do trama_ui.
class TrBrazilDocumentMasks {
  TrBrazilDocumentMasks._();

  /// Máscara de CPF (`###.###.###-##`).
  static TrMaskTextInputFormatter cpf({String? initialText}) =>
      TrMaskTextInputFormatter(
        mask: '###.###.###-##',
        filter: {'#': RegExp('[0-9]')},
        initialText: initialText,
      );

  /// Máscara de CNPJ (`##.###.###/####-##`).
  static TrMaskTextInputFormatter cnpj({String? initialText}) =>
      TrMaskTextInputFormatter(
        mask: '##.###.###/####-##',
        filter: {'#': RegExp('[0-9]')},
        initialText: initialText,
      );

  /// Máscara de CEP (`#####-###`).
  static TrMaskTextInputFormatter cep({String? initialText}) =>
      TrMaskTextInputFormatter(
        mask: '#####-###',
        filter: {'#': RegExp('[0-9]')},
        initialText: initialText,
      );

  /// Máscara de data no padrão brasileiro (`##/##/####`).
  static TrMaskTextInputFormatter date({String? initialText}) =>
      TrMaskTextInputFormatter(
        mask: '##/##/####',
        filter: {'#': RegExp('[0-9]')},
        initialText: initialText,
      );
}
