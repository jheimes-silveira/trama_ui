import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrRefreshIndicator`.
final class RefreshIndicatorCode extends ComponentCodeTab<TrRefreshIndicator> {
  /// Cria uma [RefreshIndicatorCode].
  const RefreshIndicatorCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrRefreshIndicator(
  onRefresh: () async {
    await loadItems();
  },
  child: ListView.builder(
    physics: const AlwaysScrollableScrollPhysics(),
    itemCount: items.length,
    itemBuilder: (context, index) => ItemTile(item: items[index]),
  ),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Feed com barra superior e edgeOffset',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
TrRefreshIndicator(
  edgeOffset: 56,
  displacement: 40,
  triggerMode: RefreshIndicatorTriggerMode.onEdge,
  onRefresh: () => ordersController.refresh(),
  child: ListView.separated(
    physics: const AlwaysScrollableScrollPhysics(),
    itemCount: orders.length,
    separatorBuilder: (_, _) => SizedBox(height: ds.spacing.sm),
    itemBuilder: (context, index) => OrderCard(order: orders[index]),
  ),
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrRefreshIndicator({required onRefresh, required child, triggerMode, displacement, edgeOffset})',
      whenToUse: 'Envolve uma lista rolável com indicador pull-to-refresh estilizado pelo TrTheme.',
      requiredParameters: ['onRefresh', 'child'],
      differencesFromDefault: 'Construtor padrão.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'onRefresh',
      type: 'Future<void> Function()',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description:
          'Callback assíncrono executado ao completar o gesto de pull-to-refresh. '
          'O indicador permanece ativo até o Future concluir.',
    ),
    DocumentationParameter(
      name: 'child',
      type: 'Widget',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description:
          'Subárvore rolável (ex.: ListView, GridView ou CustomScrollView) '
          'que emite ScrollNotification.',
    ),
    DocumentationParameter(
      name: 'triggerMode',
      type: 'RefreshIndicatorTriggerMode',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'RefreshIndicatorTriggerMode.onEdge',
      description:
          'Define se o gesto dispara apenas na borda superior (onEdge) ou de '
          'qualquer posição (anywhere).',
    ),
    DocumentationParameter(
      name: 'displacement',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '40',
      description:
          'Distância vertical (em pixels lógicos) que o indicador percorre '
          'a partir de edgeOffset até sua posição de repouso.',
    ),
    DocumentationParameter(
      name: 'edgeOffset',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '0',
      description:
          'Deslocamento inicial a partir do topo do contêiner onde o indicador '
          'começa a aparecer.',
    ),
  ];
}
