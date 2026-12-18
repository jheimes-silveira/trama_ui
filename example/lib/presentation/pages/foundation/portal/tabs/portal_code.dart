import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrPortal`.
final class PortalCode extends ComponentCodeTab<TrPortal> {
  /// Cria uma [PortalCode].
  const PortalCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      kind: DocumentationSnippetKind.basicUsage,
      title: 'Uso básico',
      code: '''
final controller = TrPortalController();

TrPortal(
  controller: controller,
  offset: const Offset(0, 6),
  portalBuilder: (context, controller) => Container(
    padding: const EdgeInsets.all(12),
    child: const Text('Conteúdo do overlay'),
  ),
  child: TrButton(
    onPressed: controller.toggle,
    child: const Text('Abrir portal'),
  ),
)''',
    ),
    DocumentationCodeSnippet(
      kind: DocumentationSnippetKind.realScenario,
      title: 'Popover com âncora customizada e fechamento interno',
      code: '''
TrPortal(
  controller: _portalController,
  targetAnchor: AlignmentDirectional.topCenter,
  followerAnchor: AlignmentDirectional.bottomCenter,
  offset: const Offset(0, -8),
  overflow: TrPortalOverflowStrategy.flipThenShift,
  viewportPadding: const EdgeInsets.all(12),
  portalBuilder: (context, controller) => TrCard(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text('Filtro salvo com sucesso.'),
        TrButton(
          onPressed: controller.hide,
          child: const Text('Fechar'),
        ),
      ],
    ),
  ),
  child: TrButton(
    onPressed: _portalController.toggle,
    child: const Text('Ver status'),
  ),
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrPortal({required portalBuilder, required child, ...})',
      whenToUse: 'Renderiza um overlay ancorado a child usando OverlayPortal e posicionamento sensível à viewport.',
      requiredParameters: ['portalBuilder', 'child'],
      differencesFromDefault: 'Construtor padrão.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'portalBuilder',
      type: 'TrPortalBuilder',
      description:
          'Constrói o conteúdo do overlay posicionado em relação a child.',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
    ),
    DocumentationParameter(
      name: 'child',
      type: 'Widget',
      description: 'Widget alvo de ancoragem renderizado inline na árvore.',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
    ),
    DocumentationParameter(
      name: 'controller',
      type: 'TrPortalController?',
      description: 'Controlador externo opcional; se omitido, um controlador interno é criado.',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
    ),
    DocumentationParameter(
      name: 'targetAnchor',
      type: 'AlignmentGeometry',
      description:
          'Ponto de ancoragem em child ao qual followerAnchor se alinha.',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'AlignmentDirectional.bottomStart',
    ),
    DocumentationParameter(
      name: 'followerAnchor',
      type: 'AlignmentGeometry',
      description: 'Ponto de ancoragem no overlay alinhado a targetAnchor.',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'AlignmentDirectional.topStart',
    ),
    DocumentationParameter(
      name: 'offset',
      type: 'Offset',
      description: 'Deslocamento adicional aplicado após o alinhamento.',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'Offset.zero',
    ),
    DocumentationParameter(
      name: 'overflow',
      type: 'TrPortalOverflowStrategy',
      description:
          'Estratégia de reposicionamento quando o overlay excede a viewport.',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'TrPortalOverflowStrategy.flipThenShift',
    ),
    DocumentationParameter(
      name: 'viewportPadding',
      type: 'EdgeInsets',
      description:
          'Margem segura mantida nas bordas da viewport durante flip/shift.',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'EdgeInsets.all(8)',
    ),
    DocumentationParameter(
      name: 'viewInsets',
      type: 'EdgeInsets?',
      description: 'Sobrescrita opcional dos view insets; por padrão usa MediaQuery.viewInsetsOf(context).',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'MediaQuery.viewInsetsOf(context)',
    ),
    DocumentationParameter(
      name: 'showWhenUnlinked',
      type: 'bool',
      description: 'Define se o seguidor permanece visível quando o alvo não está vinculado.',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
    ),
  ];

  @override
  List<DocumentationEnumReference> get enums => [
    DocumentationEnumReference(
      name: 'TrPortalOverflowStrategy',
      values: const [
        DocumentationEnumValue(
          name: 'flip',
          description: 'Inverte os eixos de ancoragem para o lado oposto.',
        ),
        DocumentationEnumValue(
          name: 'shift',
          description: 'Desliza o overlay para dentro dos limites seguros.',
        ),
        DocumentationEnumValue(
          name: 'flipThenShift',
          description:
              'Tenta flip primeiro e aplica shift ao excesso restante.',
        ),
        DocumentationEnumValue(
          name: 'none',
          description: 'Mantém a posição ancorada original sem ajustes.',
        ),
      ],
    ),
  ];
}
