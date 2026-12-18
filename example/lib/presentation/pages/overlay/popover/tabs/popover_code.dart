import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrPopover`.
final class PopoverCode extends ComponentCodeTab<TrPopover> {
  /// Cria uma [PopoverCode].
  const PopoverCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrPopover(
  popoverBuilder: (context, controller) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      const Text('Detalhes rápidos'),
      TrButton(variant: TrButtonVariant.outline, onPressed: controller.hide, child: const Text('Fechar')),
    ],
  ),
  builder: (context, controller, _) => TrButton(variant: TrButtonVariant.primary, 
    onPressed: controller.toggle,
    child: const Text('Abrir popover'),
  ),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Controlador externo e alinhamento à direita',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
final controller = TrPopoverController();

TrPopover(
  controller: controller,
  targetAnchor: AlignmentDirectional.bottomEnd,
  followerAnchor: AlignmentDirectional.topEnd,
  semanticsLabel: 'Opções de compartilhamento',
  popoverBuilder: (context, ctrl) => ShareLinkPanel(onDone: ctrl.hide),
  child: TrButton(variant: TrButtonVariant.outline, 
    onPressed: controller.toggle,
    child: const Text('Compartilhar'),
  ),
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrPopover({required popoverBuilder, builder, child, ...})',
      whenToUse: 'Exibir uma superfície flutuante ancorada a um gatilho com controle de foco e fechamento.',
      requiredParameters: ['popoverBuilder'],
      differencesFromDefault: 'Construtor padrão (exige builder ou child).',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'popoverBuilder',
      type: 'TrPopoverBuilder',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description:
          'Constrói o conteúdo exibido dentro da superfície do popover.',
    ),
    DocumentationParameter(
      name: 'builder',
      type: 'TrPopoverTargetBuilder?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description:
          'Construtor do alvo de ancoragem que recebe o TrPopoverController.',
    ),
    DocumentationParameter(
      name: 'child',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Widget alvo estático (usado quando builder é omitido ou passado a ele).',
    ),
    DocumentationParameter(
      name: 'controller',
      type: 'TrPopoverController?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (interno)',
      description:
          'Controlador externo opcional para abrir/fechar programaticamente.',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrPopoverStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrPopoverStyle.inherit(theme)',
      description: 'Tokens visuais da superfície do popover.',
    ),
    DocumentationParameter(
      name: 'targetAnchor',
      type: 'AlignmentGeometry',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'AlignmentDirectional.bottomStart',
      description: 'Ponto de ancoragem no widget alvo.',
    ),
    DocumentationParameter(
      name: 'followerAnchor',
      type: 'AlignmentGeometry',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'AlignmentDirectional.topStart',
      description: 'Ponto de ancoragem na superfície do popover.',
    ),
    DocumentationParameter(
      name: 'offset',
      type: 'Offset?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → style.offset (Offset(0, 6))',
      description: 'Deslocamento adicional entre alvo e popover.',
    ),
    DocumentationParameter(
      name: 'overflow',
      type: 'TrPortalOverflowStrategy',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'TrPortalOverflowStrategy.flipThenShift',
      description:
          'Estratégia de reposicionamento ao tocar bordas da viewport.',
    ),
    DocumentationParameter(
      name: 'viewportPadding',
      type: 'EdgeInsets',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'EdgeInsets.all(8)',
      description: 'Margem segura em relação às bordas da viewport.',
    ),
    DocumentationParameter(
      name: 'dismissOnTapOutside',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Fecha o popover ao tocar fora do alvo e da superfície.',
    ),
    DocumentationParameter(
      name: 'dismissOnEscape',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Fecha o popover ao pressionar a tecla Escape.',
    ),
    DocumentationParameter(
      name: 'autofocus',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Move o foco para o FocusScope do popover ao abrir.',
    ),
    DocumentationParameter(
      name: 'groupId',
      type: 'Object?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (interno)',
      description:
          'Identificador TapRegion compartilhado entre alvo e popover.',
    ),
    DocumentationParameter(
      name: 'semanticsLabel',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulo acessível opcional da superfície do popover.',
    ),
  ];

  @override
  String get styleName => 'TrPopoverStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'backgroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.surface',
      description: 'Cor de fundo da superfície do popover.',
    ),
    DocumentationParameter(
      name: 'borderColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.outlineVariant',
      description: 'Cor da borda externa do popover.',
    ),
    DocumentationParameter(
      name: 'borderWidth',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '1.0',
      description: 'Espessura da borda.',
    ),
    DocumentationParameter(
      name: 'borderRadius',
      type: 'BorderRadiusGeometry',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'borderRadius.md',
      description: 'Raio dos cantos da superfície.',
    ),
    DocumentationParameter(
      name: 'padding',
      type: 'EdgeInsetsGeometry',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'EdgeInsets.all(spacing.md)',
      description: 'Preenchimento interno do conteúdo.',
    ),
    DocumentationParameter(
      name: 'minWidth',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '0.0',
      description: 'Largura mínima da superfície.',
    ),
    DocumentationParameter(
      name: 'maxWidth',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '320.0',
      description: 'Largura máxima da superfície.',
    ),
    DocumentationParameter(
      name: 'offset',
      type: 'Offset',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'Offset(0, 6)',
      description: 'Deslocamento padrão entre alvo e popover.',
    ),
  ];
}
