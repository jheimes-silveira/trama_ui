import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrTabs`.
final class TabsCode extends ComponentCodeTab<TrTabs> {
  /// Cria uma [TabsCode].
  const TabsCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrTabs(
  children: const [
    TrTabEntry(label: Text('Resumo'), child: SummaryTab()),
    TrTabEntry(label: Text('Histórico'), child: HistoryTab()),
  ],
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Controlador externo e aba desabilitada',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
final controller = TrTabsController(length: 3, initialIndex: 0);

TrTabs(
  controller: controller,
  onChange: (index) => _onTabChanged(index),
  children: const [
    TrTabEntry(label: Text('Perfil'), child: ProfileTab()),
    TrTabEntry(label: Text('Segurança'), child: SecurityTab()),
    TrTabEntry(
      label: Text('Faturamento'),
      enabled: false,
      child: BillingTab(),
    ),
  ],
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrTabs({required children, controller, initialIndex, ...})',
      whenToUse: 'Contêiner de navegação por abas com indicador animado.',
      requiredParameters: ['children'],
      differencesFromDefault: 'Construtor padrão.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'children',
      type: 'List<TrTabEntry>',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description: 'Lista ordenada de entradas de aba (mínimo 1 item).',
    ),
    DocumentationParameter(
      name: 'controller',
      type: 'TrTabsController?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (interno)',
      description: 'Controlador externo opcional para a aba ativa.',
    ),
    DocumentationParameter(
      name: 'initialIndex',
      type: 'int',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '0',
      description: 'Índice inicial da aba ativa quando controller é omitido.',
    ),
    DocumentationParameter(
      name: 'onChange',
      type: 'ValueChanged<int>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Callback invocado quando o índice da aba ativa muda.',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrTabsStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrTabsStyle.inherit(theme)',
      description: 'Sobrescrita opcional de tokens visuais.',
    ),
  ];

  @override
  String get styleName => 'TrTabsStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'tabBarBackgroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.surfaceVariant',
      description: 'Cor de fundo da barra de abas.',
    ),
    DocumentationParameter(
      name: 'indicatorColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.surface',
      description: 'Cor do indicador da aba selecionada.',
    ),
    DocumentationParameter(
      name: 'selectedLabelStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'typography.labelMedium (onSurface, w600)',
      description: 'Estilo textual da aba selecionada.',
    ),
    DocumentationParameter(
      name: 'unselectedLabelStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'typography.labelMedium (onSurfaceVariant)',
      description: 'Estilo textual das abas não selecionadas.',
    ),
    DocumentationParameter(
      name: 'disabledLabelStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'typography.labelMedium (disabled)',
      description: 'Estilo textual das abas desabilitadas.',
    ),
    DocumentationParameter(
      name: 'tabPadding',
      type: 'EdgeInsetsGeometry',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'horizontal: md, vertical: xs',
      description: 'Espaçamento interno de cada aba.',
    ),
    DocumentationParameter(
      name: 'tabBarPadding',
      type: 'EdgeInsetsGeometry',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'all: spacing.xxs',
      description: 'Espaçamento interno da barra de abas.',
    ),
    DocumentationParameter(
      name: 'contentSpacing',
      type: 'double',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'spacing.md',
      description: 'Espaço vertical entre a barra de abas e o painel ativo.',
    ),
    DocumentationParameter(
      name: 'borderRadius',
      type: 'BorderRadiusGeometry',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'borderRadius.md',
      description: 'Raio dos cantos da barra de abas.',
    ),
    DocumentationParameter(
      name: 'indicatorBorderRadius',
      type: 'BorderRadiusGeometry',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'borderRadius.sm',
      description: 'Raio dos cantos do indicador ativo.',
    ),
    DocumentationParameter(
      name: 'indicatorDuration',
      type: 'Duration',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'Duration(milliseconds: 180)',
      description: 'Duração da animação do indicador ativo.',
    ),
  ];
}
