import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrListHorizontal`.
final class ListHorizontalCode extends ComponentCodeTab<TrListHorizontal> {
  /// Cria uma [ListHorizontalCode].
  const ListHorizontalCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrListHorizontal(
  title: 'Destaques',
  onPressedShowAll: () => openAllHighlights(),
  size: CardSize.small,
  items: [
    TrCard(child: Text('Item 1')),
    TrCard(child: Text('Item 2')),
  ],
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Vitrine de produtos com CardSize.productTile',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
TrListHorizontal(
  title: 'Mais vendidos da semana',
  onPressedShowAll: () => context.push('/produtos/mais-vendidos'),
  size: CardSize.productTile,
  items: products
      .map((product) => ProductTileCard(product: product))
      .toList(),
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature:
          'TrListHorizontal({required items, title, onPressedShowAll, size})',
      whenToUse: 'Renderiza uma seção horizontal com cabeçalho opcional e preset de tamanho.',
      requiredParameters: ['items'],
      differencesFromDefault: 'Construtor padrão.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'items',
      type: 'List<Widget>',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description:
          'Lista de widgets renderizados horizontalmente com separador '
          'ds.spacing.sm.',
    ),
    DocumentationParameter(
      name: 'title',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Título da seção exibido no topo à esquerda.',
    ),
    DocumentationParameter(
      name: 'onPressedShowAll',
      type: 'VoidCallback?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description:
          'Quando fornecido, exibe o botão "Ver tudo" alinhado à direita '
          'no cabeçalho.',
    ),
    DocumentationParameter(
      name: 'size',
      type: 'CardSize',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'CardSize.small',
      description:
          'Define as dimensões dos slots da lista horizontal '
          '(small, medium, large ou productTile).',
    ),
  ];

  @override
  List<DocumentationEnumReference> get enums => [
    DocumentationEnumReference(
      name: 'CardSize',
      values: const [
        DocumentationEnumValue(
          name: 'small',
          description: 'Itens de 220x96px para cards compactos e atalhos.',
        ),
        DocumentationEnumValue(
          name: 'medium',
          description: 'Banners de 86% da largura da tela por 160px em TrCard.',
        ),
        DocumentationEnumValue(
          name: 'large',
          description: 'Banners amplos de 92% da largura por 200px em TrCard.',
        ),
        DocumentationEnumValue(
          name: 'productTile',
          description: 'Tiles verticais de 172x340px para vitrines de produto.',
        ),
      ],
    ),
  ];
}
