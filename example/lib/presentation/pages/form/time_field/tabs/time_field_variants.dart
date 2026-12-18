import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Variantes da documentação de `TrTimeField`.
final class TimeFieldVariants extends ComponentVariantsTab<TrTimeField> {
  /// Cria uma [TimeFieldVariants].
  const TimeFieldVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrTimeField>> get variants => [
    DocumentationVariant<TrTimeField>(
      name: 'Formato 24 Horas (hour24: true)',
      description: 'Aceita e formata horários no padrão HH:mm (00:00 a 23:59).',
      example: DocumentationExample<TrTimeField>(
        title: 'Modo 24h',
        description: 'Padrão recomendado para pt-BR.',
        componentBuilder: (context) => TrTimeField(
          label: const Text('Horário (24h)'),
          initialTime: TrLocalTime(18, 45),
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationVariant<TrTimeField>(
      name: 'Formato 12 Horas (hour24: false)',
      description: 'Aceita e formata horários com indicador AM/PM.',
      example: DocumentationExample<TrTimeField>(
        title: 'Modo 12h (AM/PM)',
        description: 'Popover exibe terceira roleta de período.',
        componentBuilder: (context) => TrTimeField(
          label: const Text('Horário (12h)'),
          hour24: false,
          initialTime: TrLocalTime(14, 0),
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationVariant<TrTimeField>(
      name: 'Desabilitado',
      description: 'Bloqueia digitação e abertura do popover.',
      example: DocumentationExample<TrTimeField>(
        title: 'Campo desabilitado',
        description: 'enabled: false.',
        componentBuilder: (context) => TrTimeField(
          label: const Text('Horário fixo'),
          initialTime: TrLocalTime(9, 0),
          enabled: false,
        ),
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Repouso / Focado',
      description: 'Herda os estados de borda e preenchimento de TrTextField.',
    ),
    StateItem(
      name: 'Popover aberto',
      description:
          'Exibe TrTimePicker ancorado com sincronização bidirecional.',
    ),
    StateItem(
      name: 'Erro de parsing ou validação',
      description: 'Exibe erro localizado quando o texto digitado não é um horário válido ou falha no validator.',
    ),
  ];
}
