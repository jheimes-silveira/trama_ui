import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrHeader`.
final class HeaderCode extends ComponentCodeTab<TrHeader> {
  /// Cria uma [HeaderCode].
  const HeaderCode({super.key, required super.info});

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
      onPress: _onSave,
      semanticsLabel: 'Salvar',
    ),
  ],
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Cabeçalho com estilo customizado no Scaffold',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
final ds = TrTheme.of(context);

Scaffold(
  appBar: TrHeader(
    title: const Text('Relatórios'),
    safeAreaTop: true,
    style: TrHeaderStyle.inherit(ds).copyWith(minHeight: 64),
    suffixes: [
      TrHeaderAction(
        icon: TrIcons.download,
        onPress: _exportCsv,
        semanticsLabel: 'Exportar CSV',
      ),
    ],
  ),
  body: const ReportsList(),
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrHeader({required title, suffixes, style, safeAreaTop})',
      whenToUse: 'Cabeçalho raiz com título à esquerda e ações de sufixo.',
      requiredParameters: ['title'],
      differencesFromDefault: 'Construtor padrão.',
    ),
    DocumentationConstructor(
      name: 'nested',
      signature: 'TrHeader.nested({required title, prefixes, suffixes, style, safeAreaTop})',
      whenToUse: 'Cabeçalho de subtela com título centralizado e prefixos.',
      requiredParameters: ['title'],
      differencesFromDefault: 'Centraliza o título e aceita prefixes.',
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
      description: 'Ações iniciais (usadas em TrHeader.nested).',
    ),
    DocumentationParameter(
      name: 'suffixes',
      type: 'List<Widget>',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'const <Widget>[]',
      description: 'Ações finais exibidas à direita.',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrHeaderStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrHeaderStyle.inherit(theme)',
      description: 'Sobrescrita opcional de tokens visuais.',
    ),
    DocumentationParameter(
      name: 'safeAreaTop',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description: 'Aplica preenchimento superior de SafeArea.',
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
      description: 'Espaço horizontal entre ações.',
    ),
    DocumentationParameter(
      name: 'minHeight',
      type: 'double',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '56',
      description: 'Altura mínima do cabeçalho.',
    ),
  ];
}
