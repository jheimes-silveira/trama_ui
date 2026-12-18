import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Variantes da documentação de `TrTimePicker`.
final class TimePickerVariants extends ComponentVariantsTab<TrTimePicker> {
  /// Cria uma [TimePickerVariants].
  const TimePickerVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrTimePicker>> get variants => [
    DocumentationVariant<TrTimePicker>(
      name: 'Formato 24 Horas (hour24: true)',
      description: 'Duas roletas: horas 00..23 e minutos 00..59.',
      example: DocumentationExample<TrTimePicker>(
        title: 'Modo 24h',
        description: 'Padrão do componente.',
        componentBuilder: (context) =>
            TrTimePicker(hour24: true, onChanged: (_) {}),
        contextBuilder: (context, component) =>
            SizedBox(height: 160, child: component),
      ),
    ),
    DocumentationVariant<TrTimePicker>(
      name: 'Formato 12 Horas (hour24: false)',
      description: 'Três roletas: horas 01..12, minutos e período AM/PM.',
      example: DocumentationExample<TrTimePicker>(
        title: 'Modo 12h',
        description: 'Converte automaticamente para TrLocalTime em 24h.',
        componentBuilder: (context) =>
            TrTimePicker(hour24: false, onChanged: (_) {}),
        contextBuilder: (context, component) =>
            SizedBox(height: 160, child: component),
      ),
    ),
    DocumentationVariant<TrTimePicker>(
      name: 'Desabilitado',
      description: 'Bloqueia rolagem das roletas mantendo o horário visível.',
      example: DocumentationExample<TrTimePicker>(
        title: 'Seletor desabilitado',
        description: 'enabled: false.',
        componentBuilder: (context) => const TrTimePicker(enabled: false),
        contextBuilder: (context, component) =>
            SizedBox(height: 160, child: component),
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Habilitado',
      description: 'Roletas interativas com destaque visual no item central.',
    ),
    StateItem(
      name: 'Desabilitado',
      description: 'Impede rolagem e alterações via interação.',
    ),
  ];
}
