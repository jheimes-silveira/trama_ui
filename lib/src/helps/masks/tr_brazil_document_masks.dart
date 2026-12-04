import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

/// Máscaras de documentos e campos brasileiros para uso com inputs do trama_ui.
class TrBrazilDocumentMasks {
  TrBrazilDocumentMasks._();

  /// Máscara de CPF (`###.###.###-##`).
  static MaskTextInputFormatter cpf({String? initialText}) =>
      MaskTextInputFormatter(
        mask: '###.###.###-##',
        filter: {'#': RegExp('[0-9]')},
        initialText: initialText,
      );

  /// Máscara de CNPJ (`##.###.###/####-##`).
  static MaskTextInputFormatter cnpj({String? initialText}) =>
      MaskTextInputFormatter(
        mask: '##.###.###/####-##',
        filter: {'#': RegExp('[0-9]')},
        initialText: initialText,
      );

  /// Máscara de CEP (`#####-###`).
  static MaskTextInputFormatter cep({String? initialText}) =>
      MaskTextInputFormatter(
        mask: '#####-###',
        filter: {'#': RegExp('[0-9]')},
        initialText: initialText,
      );

  /// Máscara de data no padrão brasileiro (`##/##/####`).
  static MaskTextInputFormatter date({String? initialText}) =>
      MaskTextInputFormatter(
        mask: '##/##/####',
        filter: {'#': RegExp('[0-9]')},
        initialText: initialText,
      );
}
