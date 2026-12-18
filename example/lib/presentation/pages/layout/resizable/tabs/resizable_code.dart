import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrResizable`.
final class ResizableCode extends ComponentCodeTab<TrResizable> {
  /// Cria uma [ResizableCode].
  const ResizableCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

SizedBox(
  height: 240,
  child: TrResizable(
    initialRatios: const [0.35, 0.65],
    minExtent: 100,
    children: const [
      NavigationPanel(),
      ContentPanel(),
    ],
  ),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Editor e console empilhados verticalmente',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
SizedBox(
  height: 360,
  child: TrResizable(
    axis: Axis.vertical,
    initialRatios: const [0.7, 0.3],
    minExtents: const [160, 80],
    children: const [
      CodeEditorPane(),
      ConsoleOutputPane(),
    ],
  ),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Customização de estilo via TrResizableStyle',
      kind: DocumentationSnippetKind.styling,
      code: '''
final ds = TrTheme.of(context);

TrResizable(
  style: TrResizableStyle.inherit(ds).copyWith(
    dividerThickness: 3,
    handleLength: 44,
    keyboardStep: 24,
  ),
  children: const [LeftPane(), RightPane()],
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Acessibilidade — Rótulo semântico por alça',
      kind: DocumentationSnippetKind.accessibility,
      code: '''
TrResizable(
  handleSemanticsLabelBuilder: (index) =>
      'Redimensionar divisor entre painel \${index + 1} e \${index + 2}',
  children: const [LayersPane(), CanvasPane(), InspectorPane()],
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrResizable({required children, ...})',
      whenToUse: 'Contêiner multipainel com divisão horizontal ou vertical e alças arrastáveis.',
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
      description: 'Widgets renderizados em cada painel. Deve conter ao menos 2 itens (assert).',
    ),
    DocumentationParameter(
      name: 'axis',
      type: 'Axis',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'Axis.horizontal',
      description: 'Direção da divisão: Axis.horizontal (lado a lado) ou Axis.vertical (empilhados).',
    ),
    DocumentationParameter(
      name: 'controller',
      type: 'TrResizableController?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (interno)',
      description:
          'Controlador externo opcional com panelCount == children.length. '
          'Quando fornecido, o chamador é responsável pelo dispose.',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrResizableStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrResizableStyle.inherit(theme)',
      description: 'Tokens visuais e de interação da linha divisória e alça.',
    ),
    DocumentationParameter(
      name: 'initialRatios',
      type: 'List<double>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (divisão igual)',
      description: 'Proporções iniciais usadas quando controller é omitido.',
    ),
    DocumentationParameter(
      name: 'minExtents',
      type: 'List<double>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      description: 'Extensão mínima individual em pixels lógicos por painel.',
    ),
    DocumentationParameter(
      name: 'minExtent',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '0.0',
      description: 'Extensão mínima padrão em pixels lógicos (>= 0.0) para painéis sem entrada em minExtents.',
    ),
    DocumentationParameter(
      name: 'handleSemanticsLabelBuilder',
      type: 'String Function(int index)?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      description:
          'Construtor de rótulo semântico acessível para cada alça divisória.',
    ),
  ];

  @override
  String get styleName => 'TrResizableStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'dividerColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.outlineVariant',
      description: 'Cor da linha divisória em repouso.',
    ),
    DocumentationParameter(
      name: 'activeDividerColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.primary',
      description: 'Cor da linha divisória sob hover, foco ou arraste.',
    ),
    DocumentationParameter(
      name: 'handleColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.onSurfaceVariant',
      description: 'Cor da pílula central da alça.',
    ),
    DocumentationParameter(
      name: 'handleBackgroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.surfaceContainerHighest',
      description: 'Cor de fundo atrás da pílula da alça.',
    ),
    DocumentationParameter(
      name: 'borderRadius',
      type: 'BorderRadiusGeometry',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'borderRadius.full',
      description: 'Raio dos cantos da pílula da alça.',
    ),
    DocumentationParameter(
      name: 'focusedOutlineStyle',
      type: 'TrFocusedOutlineStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'TrFocusedOutlineStyle.inherit(theme)',
      description: 'Estilo do contorno de foco exibido na alça focada.',
    ),
    DocumentationParameter(
      name: 'dividerThickness',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '2.0',
      description: 'Espessura visual do traço divisório (>= 0.0).',
    ),
    DocumentationParameter(
      name: 'handleWidth',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '4.0',
      description: 'Espessura da pílula ao longo do eixo de divisão (>= 0.0).',
    ),
    DocumentationParameter(
      name: 'handleLength',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '32.0',
      description:
          'Comprimento da pílula ao longo do eixo transversal (>= 0.0).',
    ),
    DocumentationParameter(
      name: 'handleHitExtent',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '24.0',
      description: 'Área interativa de hit-test da alça (> 0.0).',
    ),
    DocumentationParameter(
      name: 'keyboardStep',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '16.0',
      description: 'Passo em pixels lógicos por tecla de seta (> 0.0).',
    ),
  ];
}
