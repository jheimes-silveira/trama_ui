import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrSkeleton`.
final class SkeletonCode extends ComponentCodeTab<TrSkeleton> {
  /// Cria uma [SkeletonCode].
  const SkeletonCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrSkeleton(
  enabled: isLoading,
  child: OrderSummaryCard(order: order),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Lista de pedidos com carregamento',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
ListView.separated(
  itemCount: isLoading ? 5 : orders.length,
  separatorBuilder: (_, _) => const SizedBox(height: 12),
  itemBuilder: (context, index) {
    final order = isLoading ? Order.placeholder() : orders[index];
    return TrSkeleton(
      enabled: isLoading,
      child: OrderListTile(order: order),
    );
  },
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Construtor nomeado — TrSkeleton.sliver',
      kind: DocumentationSnippetKind.namedConstructor,
      constructorName: 'sliver',
      code: '''
CustomScrollView(
  slivers: [
    TrSkeleton.sliver(
      enabled: isLoading,
      child: SliverList.builder(
        itemCount: 6,
        itemBuilder: (context, index) => const ProductRowPlaceholder(),
      ),
    ),
  ],
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrSkeleton({required child, enabled, duration})',
      whenToUse:
          'Aplicar efeito shimmer em widgets box (cards, linhas, formulários).',
      requiredParameters: ['child'],
      differencesFromDefault: 'Construtor padrão (isSliver = false).',
    ),
    DocumentationConstructor(
      name: 'sliver',
      signature: 'TrSkeleton.sliver({required child, enabled, duration})',
      whenToUse:
          'Aplicar pulso de opacidade em slivers dentro de CustomScrollView.',
      requiredParameters: ['child'],
      differencesFromDefault:
          'Define isSliver = true e usa SliverIgnorePointer + SliverOpacity.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'child',
      type: 'Widget',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description: 'Conteúdo exibido sob o efeito skeleton ou diretamente quando enabled é false.',
    ),
    DocumentationParameter(
      name: 'enabled',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Ativa ou desativa o efeito de carregamento.',
    ),
    DocumentationParameter(
      name: 'duration',
      type: 'Duration',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'Duration(milliseconds: 1400)',
      description: 'Duração de um ciclo completo da animação shimmer/pulso.',
    ),
  ];
}
