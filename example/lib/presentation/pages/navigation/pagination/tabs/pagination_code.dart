import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrPagination`.
final class PaginationCode extends ComponentCodeTab<TrPagination> {
  /// Cria uma [PaginationCode].
  const PaginationCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrPagination(
  totalPages: 10,
  initialPage: 1,
  onPageChanged: (page) => _loadPage(page),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Controlador externo sincronizado com filtros',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
final controller = TrPaginationController(totalPages: 15, initialPage: 1);

TrPagination(
  controller: controller,
  onPageChanged: (page) => _fetchOrders(page: page),
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrPagination({controller, totalPages, initialPage, ...})',
      whenToUse:
          'Barra de paginação numérica com suporte a controller externo.',
      requiredParameters: [],
      differencesFromDefault: 'Construtor padrão.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'controller',
      type: 'TrPaginationController?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (interno)',
      description: 'Controlador externo opcional para manipular a página.',
    ),
    DocumentationParameter(
      name: 'totalPages',
      type: 'int',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '1',
      description: 'Total de páginas (>= 1) quando controller é omitido.',
    ),
    DocumentationParameter(
      name: 'initialPage',
      type: 'int',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '1',
      description: 'Página inicial base-1 quando controller é omitido.',
    ),
    DocumentationParameter(
      name: 'onPageChanged',
      type: 'ValueChanged<int>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Callback invocado quando a página ativa muda.',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrPaginationStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrPaginationStyle.inherit(theme)',
      description: 'Sobrescrita opcional de tokens visuais.',
    ),
    DocumentationParameter(
      name: 'showEdges',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Exibe ou oculta os botões Anterior e Próxima.',
    ),
  ];

  @override
  String get styleName => 'TrPaginationStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'activeBackgroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.primary',
      description: 'Cor de fundo da página selecionada.',
    ),
    DocumentationParameter(
      name: 'inactiveBackgroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.surface',
      description: 'Cor de fundo dos demais botões.',
    ),
    DocumentationParameter(
      name: 'borderColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.outline',
      description: 'Cor da borda dos botões inativos.',
    ),
    DocumentationParameter(
      name: 'activeBorderColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.primary',
      description: 'Cor da borda da página ativa.',
    ),
    DocumentationParameter(
      name: 'activeTextStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'typography.labelMedium (onPrimary, w600)',
      description: 'Estilo textual da página ativa.',
    ),
    DocumentationParameter(
      name: 'inactiveTextStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'typography.labelMedium (onSurface)',
      description: 'Estilo textual dos botões inativos.',
    ),
    DocumentationParameter(
      name: 'disabledTextStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'typography.labelMedium (disabled)',
      description: 'Estilo textual dos botões desabilitados.',
    ),
    DocumentationParameter(
      name: 'itemPadding',
      type: 'EdgeInsetsGeometry',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'horizontal: sm, vertical: xs',
      description: 'Espaçamento interno de cada botão.',
    ),
    DocumentationParameter(
      name: 'itemSpacing',
      type: 'double',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'spacing.xs',
      description: 'Espaçamento entre os botões.',
    ),
    DocumentationParameter(
      name: 'minItemSize',
      type: 'double',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '36',
      description: 'Tamanho mínimo (largura/altura) de cada item.',
    ),
    DocumentationParameter(
      name: 'borderRadius',
      type: 'BorderRadiusGeometry',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'borderRadius.sm',
      description: 'Raio dos cantos dos botões.',
    ),
  ];
}
