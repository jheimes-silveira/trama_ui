import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrBreadcrumb`.
final class BreadcrumbCode extends ComponentCodeTab<TrBreadcrumb> {
  /// Cria uma [BreadcrumbCode].
  const BreadcrumbCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrBreadcrumb(
  children: [
    TrBreadcrumbItem(child: const Text('Início'), onPress: _goHome),
    TrBreadcrumbItem(child: const Text('Clientes'), onPress: _goClients),
    const TrBreadcrumbItem(child: Text('Acme Ltda'), current: true),
  ],
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Hierarquia profunda com itens recolhidos',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
TrBreadcrumb(
  children: [
    TrBreadcrumbItem(child: const Text('Início'), onPress: _goHome),
    TrBreadcrumbItem.collapsed(
      semanticsLabel: 'Níveis intermediários',
      items: [
        TrBreadcrumbItem(child: const Text('Financeiro'), onPress: _goFinance),
        TrBreadcrumbItem(child: const Text('Faturas'), onPress: _goInvoices),
      ],
    ),
    const TrBreadcrumbItem(child: Text('Fatura #4821'), current: true),
  ],
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrBreadcrumb({required children, divider, style})',
      whenToUse: 'Trilha hierárquica de navegação com separadores e popover.',
      requiredParameters: ['children'],
      differencesFromDefault: 'Construtor padrão.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'children',
      type: 'List<TrBreadcrumbItem>',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description: 'Itens ordenados da raiz até a localização atual.',
    ),
    DocumentationParameter(
      name: 'divider',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrIcon(TrIcons.chevronRight)',
      description: 'Widget separador opcional exibido entre os itens.',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrBreadcrumbStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrBreadcrumbStyle.inherit(theme)',
      description: 'Sobrescrita opcional de tipografia, cores e espaçamentos.',
    ),
  ];

  @override
  String get styleName => 'TrBreadcrumbStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'itemTextStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'typography.bodySmall (onSurfaceVariant)',
      description: 'Estilo textual dos itens navegáveis.',
    ),
    DocumentationParameter(
      name: 'currentItemTextStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'typography.bodySmall (onSurface, w600)',
      description: 'Estilo textual do item atual.',
    ),
    DocumentationParameter(
      name: 'separatorColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.onSurfaceVariant (alpha 0.7)',
      description: 'Cor padrão do ícone separador.',
    ),
    DocumentationParameter(
      name: 'hoverBackgroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.surfaceVariant',
      description: 'Cor de fundo de destaque sob hover.',
    ),
    DocumentationParameter(
      name: 'itemPadding',
      type: 'EdgeInsetsGeometry',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'horizontal: xs, vertical: xxs',
      description: 'Espaçamento interno de cada item.',
    ),
    DocumentationParameter(
      name: 'separatorSpacing',
      type: 'double',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'spacing.xxs',
      description: 'Espaçamento ao redor dos separadores.',
    ),
    DocumentationParameter(
      name: 'separatorSize',
      type: 'double',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '14',
      description: 'Tamanho do ícone separador padrão.',
    ),
    DocumentationParameter(
      name: 'borderRadius',
      type: 'BorderRadiusGeometry',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'borderRadius.sm',
      description: 'Raio dos cantos dos itens.',
    ),
  ];
}
