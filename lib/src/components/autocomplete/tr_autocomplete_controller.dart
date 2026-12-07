import 'package:flutter/widgets.dart';

/// Controlador que gerencia a entrada de texto e a seleção de sugestões de um
/// [TrAutocomplete].
class TrAutocompleteController extends TextEditingController {
  /// Cria um [TrAutocompleteController] com [text] inicial opcional.
  TrAutocompleteController({super.text});

  /// Substitui o texto atual por [suggestion] e move o cursor para o
  /// final da string.
  void selectSuggestion(String suggestion) {
    value = TextEditingValue(
      text: suggestion,
      selection: TextSelection.collapsed(offset: suggestion.length),
    );
  }
}
