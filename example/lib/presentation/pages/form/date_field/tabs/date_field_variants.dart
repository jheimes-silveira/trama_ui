import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Variantes da documentação de `TrDateField`.
final class DateFieldVariants extends ComponentVariantsTab<TrDateField> {
  /// Cria uma [DateFieldVariants].
  const DateFieldVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrDateField>> get variants => [
    DocumentationVariant<TrDateField>(
      name: 'Padrão (digitação + calendário)',
      description:
          'Permite digitar a data no formato localizado ou abrir o TrCalendar '
          'ancorado pelo botão de calendário.',
      example: DocumentationExample<TrDateField>(
        title: 'Campo de data padrão',
        description: 'Com data inicial pré-preenchida.',
        componentBuilder: (context) => TrDateField(
          label: const Text('Data de início'),
          initialDate: TrLocalDate(2026, 6, 15),
        ),
        contextBuilder: (context, component) =>
            SizedBox(width: 320, child: component),
      ),
    ),
    DocumentationVariant<TrDateField>(
      name: 'Com botão limpar (clearable: true)',
      description:
          'Adiciona ação rápida para limpar o valor selecionado e o texto.',
      example: DocumentationExample<TrDateField>(
        title: 'Data com clearable',
        description: 'Ideal para filtros opcionais.',
        componentBuilder: (context) => TrDateField(
          label: const Text('Data limite'),
          initialDate: TrLocalDate(2026, 7, 20),
          clearable: true,
        ),
        contextBuilder: (context, component) =>
            SizedBox(width: 320, child: component),
      ),
    ),
    DocumentationVariant<TrDateField>(
      name: 'Somente leitura (readOnly: true)',
      description:
          'Exibe o valor sem permitir digitação ou abertura do popover.',
      example: DocumentationExample<TrDateField>(
        title: 'Data somente leitura',
        description: 'Preserva contraste de leitura sem edição.',
        componentBuilder: (context) => TrDateField(
          label: const Text('Data de emissão'),
          initialDate: TrLocalDate(2026, 3, 1),
          readOnly: true,
        ),
        contextBuilder: (context, component) =>
            SizedBox(width: 320, child: component),
      ),
    ),
    DocumentationVariant<TrDateField>(
      name: 'Desabilitado (enabled: false)',
      description: 'Desativa campo, ícone de calendário e validação.',
      example: DocumentationExample<TrDateField>(
        title: 'Data desabilitada',
        description: 'Indica campo indisponível no estado atual do fluxo.',
        componentBuilder: (context) => const TrDateField(
          label: Text('Data de cancelamento'),
          enabled: false,
        ),
        contextBuilder: (context, component) =>
            SizedBox(width: 320, child: component),
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Repouso',
      description:
          'Campo fechado com data formatada ou placeholder localizado.',
    ),
    StateItem(
      name: 'Popover aberto',
      description:
          'Exibe TrCalendar ancorado em TrPopover para seleção visual.',
    ),
    StateItem(
      name: 'Erro de formato ou intervalo',
      description: 'Exibe mensagem localizada de erro quando a data é inválida ou está fora de [start, end].',
    ),
    StateItem(
      name: 'Somente leitura / Desabilitado',
      description: 'Bloqueia edição mantendo visualização clara do valor.',
    ),
  ];
}
