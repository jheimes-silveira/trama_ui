// ignore_for_file: deprecated_member_use

import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrSelectionGroup`.
final class SelectionGroupCode
    extends ComponentCodeTab<TrSelectionGroup<String>> {
  /// Cria uma [SelectionGroupCode].
  const SelectionGroupCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrSelectionGroup<String>(
  items: [
    TrSelectionItem(value: 'monthly', label: 'Mensal'),
    TrSelectionItem(value: 'yearly', label: 'Anual'),
  ],
  selectedValue: billingCycle,
  onChanged: (value) => setState(() => billingCycle = value),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Filtro de período no dashboard financeiro',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
TrSelectionGroup<String>(
  items: [
    TrSelectionItem(value: '7d', label: '7 dias'),
    TrSelectionItem(value: '30d', label: '30 dias'),
    TrSelectionItem(value: '90d', label: '90 dias'),
  ],
  selectedValue: selectedPeriod,
  onChanged: (period) {
    if (period != null) {
      setState(() => selectedPeriod = period);
    }
  },
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Acessibilidade — Contexto semântico externo',
      kind: DocumentationSnippetKind.accessibility,
      code: '''
Semantics(
  label: 'Período do relatório',
  child: TrSelectionGroup<String>(
    items: [
      TrSelectionItem(value: '7d', label: '7 dias'),
      TrSelectionItem(value: '30d', label: '30 dias'),
    ],
    selectedValue: selectedPeriod,
    onChanged: (value) => setState(() => selectedPeriod = value),
  ),
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrSelectionGroup<T>({...})',
      whenToUse:
          'Seleção única segmentada entre 2 a 4 opções curtas. '
          '(Depreciado: prefira TrSelectGroup em novos fluxos.)',
      requiredParameters: ['items', 'onChanged'],
      differencesFromDefault: 'Construtor padrão.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'items',
      type: 'List<TrSelectionItem<T>>',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description: 'Lista de opções exibidas igualmente distribuídas em linha horizontal.',
    ),
    DocumentationParameter(
      name: 'onChanged',
      type: 'ValueChanged<T?>',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description: 'Callback disparado com o value do item tocado.',
    ),
    DocumentationParameter(
      name: 'selectedValue',
      type: 'T?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      description: 'Valor atualmente selecionado; destaca o segmento cujo value é igual.',
    ),
  ];
}
