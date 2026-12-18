import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrHeader` (App Bar).
final class AppBarCode extends ComponentCodeTab<TrHeader> {
  /// Cria uma [AppBarCode].
  const AppBarCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrHeader(
  title: const Text('Clientes'),
  suffixes: [
    TrHeaderAction(
      icon: TrIcons.search,
      onPress: _onSearch,
      semanticsLabel: 'Buscar',
    ),
  ],
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Construtor nomeado — TrHeader.nested',
      kind: DocumentationSnippetKind.namedConstructor,
      constructorName: 'nested',
      code: '''
TrHeader.nested(
  title: const Text('Editar cliente'),
  prefixes: [
    TrHeaderAction.back(onPress: () => Navigator.pop(context)),
  ],
  suffixes: [
    TrHeaderAction(
      icon: TrIcons.check,
      onPress: _save,
      semanticsLabel: 'Salvar',
    ),
  ],
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — App bar integrado ao Scaffold',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
Scaffold(
  appBar: TrHeader.nested(
    title: const Text('Pedido #4821'),
    safeAreaTop: true,
    prefixes: [TrHeaderAction.back(onPress: () => Navigator.pop(context))],
    suffixes: [
      TrHeaderAction(
        icon: TrIcons.moreVertical,
        onPress: _openOrderOptions,
        semanticsLabel: 'Opções do pedido',
      ),
    ],
  ),
  body: const OrderDetailsBody(),
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrHeader({required title, ...})',
      whenToUse: 'Telas raiz com título alinhado à esquerda e ações de sufixo.',
      requiredParameters: ['title'],
      differencesFromDefault: 'Construtor padrão.',
    ),
    DocumentationConstructor(
      name: 'nested',
      signature: 'TrHeader.nested({required title, prefixes, suffixes, ...})',
      whenToUse:
          'Subtelas com título centralizado e ação de voltar no prefixo.',
      requiredParameters: ['title'],
      differencesFromDefault: 'Centraliza o título e aceita lista de prefixes.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'title',
      type: 'Widget',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description: 'Widget de título exibido no cabeçalho.',
    ),
    DocumentationParameter(
      name: 'prefixes',
      type: 'List<Widget>',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'const <Widget>[]',
      description: 'Widgets de ação iniciais (disponível em TrHeader.nested).',
    ),
    DocumentationParameter(
      name: 'suffixes',
      type: 'List<Widget>',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'const <Widget>[]',
      description: 'Widgets de ação finais exibidos à direita.',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrHeaderStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrHeaderStyle.inherit(theme)',
      description: 'Sobrescrita opcional de cores, tipografia e dimensões.',
    ),
    DocumentationParameter(
      name: 'safeAreaTop',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description: 'Aplica espaçamento superior de SafeArea quando verdadeiro.',
    ),
  ];

  @override
  String get styleName => 'TrHeaderStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'backgroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.surface',
      description: 'Cor de fundo do cabeçalho.',
    ),
    DocumentationParameter(
      name: 'borderColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.outlineVariant',
      description: 'Cor da borda inferior.',
    ),
    DocumentationParameter(
      name: 'rootTitleStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'typography.titleLarge (w600)',
      description: 'Estilo do título no modo raiz.',
    ),
    DocumentationParameter(
      name: 'nestedTitleStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'typography.titleMedium (w600)',
      description: 'Estilo do título no modo aninhado.',
    ),
    DocumentationParameter(
      name: 'actionColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.onSurface',
      description: 'Cor padrão dos ícones de ação.',
    ),
    DocumentationParameter(
      name: 'padding',
      type: 'EdgeInsetsGeometry',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'horizontal: md, vertical: sm',
      description: 'Espaçamento interno do cabeçalho.',
    ),
    DocumentationParameter(
      name: 'actionSpacing',
      type: 'double',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'spacing.xs',
      description: 'Espaçamento entre botões de ação.',
    ),
    DocumentationParameter(
      name: 'minHeight',
      type: 'double',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '56',
      description:
          'Altura mínima do cabeçalho (também usada em preferredSize).',
    ),
  ];
}
