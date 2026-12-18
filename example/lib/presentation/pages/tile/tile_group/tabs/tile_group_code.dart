import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrTileGroup`.
final class TileGroupCode extends ComponentCodeTab<TrTileGroup> {
  /// Cria uma [TileGroupCode].
  const TileGroupCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrTileGroup(
  label: const Text('Configurações'),
  children: [
    TrTile(
      title: const Text('Perfil'),
      suffix: const TrIcon(TrIcons.chevronRight),
      onPress: () {},
    ),
    TrTile(
      title: const Text('Segurança'),
      suffix: const TrIcon(TrIcons.chevronRight),
      onPress: () {},
    ),
  ],
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Lista com altura máxima e rolagem',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
TrTileGroup(
  label: const Text('Sessões ativas'),
  description: const Text('Encerre sessões desconhecidas imediatamente.'),
  maxHeight: 220,
  children: [
    for (final session in sessions)
      TrTile(
        title: Text(session.device),
        details: Text(session.lastSeen),
        onPress: () => inspectSession(session),
      ),
  ],
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Customização de estilo via TrTileGroupStyle',
      kind: DocumentationSnippetKind.styling,
      code: '''
final ds = TrTheme.of(context);

TrTileGroup(
  style: TrTileGroupStyle.inherit(ds).copyWith(
    borderRadius: ds.borderRadius.lg,
    headerSpacing: ds.spacing.sm,
  ),
  children: [...],
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrTileGroup({required children, ...})',
      whenToUse: 'Agrupamento visual de tiles com borda e divisores.',
      requiredParameters: ['children'],
      differencesFromDefault: 'Construtor padrão.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'children',
      type: 'List<Widget>',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description: 'Tiles ordenados renderizados dentro do grupo.',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrTileGroupStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrTileGroupStyle.inherit(theme)',
      description: 'Sobrescrita opcional de estilo do contêiner.',
    ),
    DocumentationParameter(
      name: 'label',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulo opcional renderizado acima do grupo.',
    ),
    DocumentationParameter(
      name: 'description',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Texto auxiliar opcional renderizado abaixo do grupo.',
    ),
    DocumentationParameter(
      name: 'error',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Mensagem de erro opcional que substitui description.',
    ),
    DocumentationParameter(
      name: 'showDividers',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Insere TrDivider entre filhos adjacentes.',
    ),
    DocumentationParameter(
      name: 'maxHeight',
      type: 'double?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Altura máxima (> 0) para habilitar ListView.separated.',
    ),
    DocumentationParameter(
      name: 'scrollController',
      type: 'ScrollController?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description:
          'Controlador de rolagem usado quando maxHeight está definido.',
    ),
    DocumentationParameter(
      name: 'physics',
      type: 'ScrollPhysics?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Física de rolagem usada quando maxHeight está definido.',
    ),
    DocumentationParameter(
      name: 'semanticsLabel',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulo semântico opcional descrevendo o grupo.',
    ),
  ];

  @override
  String get styleName => 'TrTileGroupStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'backgroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.surface',
      description: 'Cor de fundo do contêiner agrupado.',
    ),
    DocumentationParameter(
      name: 'borderColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.outlineVariant',
      description: 'Cor da borda em estado normal.',
    ),
    DocumentationParameter(
      name: 'errorBorderColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.error',
      description: 'Cor da borda quando error é fornecido.',
    ),
    DocumentationParameter(
      name: 'borderRadius',
      type: 'BorderRadiusGeometry',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'borderRadius.md',
      description: 'Raio externo dos cantos do grupo.',
    ),
    DocumentationParameter(
      name: 'padding',
      type: 'EdgeInsetsGeometry',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'EdgeInsets.zero',
      description: 'Preenchimento interno ao redor da lista de tiles.',
    ),
    DocumentationParameter(
      name: 'dividerStyle',
      type: 'TrDividerStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'TrDividerStyle.inherit(theme).copyWith(padding: zero)',
      description: 'Estilo dos divisores inseridos entre os tiles.',
    ),
    DocumentationParameter(
      name: 'labelTextStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'typography.labelMedium (w600)',
      description: 'Estilo de texto aplicado a label.',
    ),
    DocumentationParameter(
      name: 'descriptionTextStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'typography.bodySmall',
      description: 'Estilo de texto aplicado a description.',
    ),
    DocumentationParameter(
      name: 'errorTextStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'typography.bodySmall (error)',
      description: 'Estilo de texto aplicado a error.',
    ),
    DocumentationParameter(
      name: 'borderWidth',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'theme.borderWidth (1.0)',
      description: 'Espessura da borda externa.',
    ),
    DocumentationParameter(
      name: 'headerSpacing',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '6.0',
      description: 'Espaçamento entre label e o contêiner.',
    ),
    DocumentationParameter(
      name: 'footerSpacing',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '6.0',
      description: 'Espaçamento entre o contêiner e description/error.',
    ),
  ];
}
