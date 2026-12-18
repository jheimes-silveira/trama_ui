import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrPopoverMenu`.
final class PopoverMenuCode extends ComponentCodeTab<TrPopoverMenu> {
  /// Cria uma [PopoverMenuCode].
  const PopoverMenuCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrPopoverMenu(
  menu: [
    TrItemGroup(
      children: [
        TrItem(title: const Text('Editar'), onPress: _onEdit),
        TrItem(title: const Text('Duplicar'), onPress: _onDuplicate),
      ],
    ),
  ],
  builder: (context, controller, _) => TrButton(variant: TrButtonVariant.outline, 
    onPressed: controller.toggle,
    child: const Text('Ações'),
  ),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Menu de conta com grupos e maxHeight',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
final ds = TrTheme.of(context);

TrPopoverMenu(
  targetAnchor: AlignmentDirectional.bottomEnd,
  followerAnchor: AlignmentDirectional.topEnd,
  semanticsLabel: 'Menu da conta',
  style: TrPopoverMenuStyle.inherit(ds).copyWith(maxHeight: 280),
  menu: [
    TrItemGroup(
      children: [
        TrItem(prefix: const TrIcon(TrIcons.user, size: 16), title: const Text('Perfil'), onPress: _openProfile),
        TrItem(prefix: const TrIcon(TrIcons.fileText, size: 16), title: const Text('Configurações'), onPress: _openSettings),
      ],
    ),
    TrItemGroup(
      children: [
        TrItem(prefix: const TrIcon(TrIcons.close, size: 16), title: const Text('Sair'), onPress: _signOut),
      ],
    ),
  ],
  builder: (context, controller, _) => TrButton(variant: TrButtonVariant.ghost, 
    onPressed: controller.toggle,
    child: const Text('Conta'),
  ),
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrPopoverMenu({required menu, builder, child, ...})',
      whenToUse:
          'Exibir um menu de ações agrupadas ancorado a um botão ou gatilho.',
      requiredParameters: ['menu'],
      differencesFromDefault: 'Construtor padrão (exige builder ou child).',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'menu',
      type: 'List<Widget>',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description:
          'Seções ordenadas do menu (normalmente instâncias de TrItemGroup).',
    ),
    DocumentationParameter(
      name: 'builder',
      type: 'TrPopoverTargetBuilder?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description:
          'Construtor do gatilho que recebe o TrPopoverController ativo.',
    ),
    DocumentationParameter(
      name: 'child',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Widget alvo estático opcional.',
    ),
    DocumentationParameter(
      name: 'controller',
      type: 'TrPopoverController?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (interno)',
      description: 'Controlador externo opcional.',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrPopoverMenuStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrPopoverMenuStyle.inherit(theme)',
      description: 'Sobrescrita opcional de estilo do menu e dos grupos.',
    ),
    DocumentationParameter(
      name: 'targetAnchor',
      type: 'AlignmentGeometry',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'AlignmentDirectional.bottomStart',
      description: 'Ponto de ancoragem no gatilho.',
    ),
    DocumentationParameter(
      name: 'followerAnchor',
      type: 'AlignmentGeometry',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'AlignmentDirectional.topStart',
      description: 'Ponto de ancoragem na superfície do menu.',
    ),
    DocumentationParameter(
      name: 'offset',
      type: 'Offset?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → popoverStyle.offset',
      description: 'Deslocamento adicional entre gatilho e menu.',
    ),
    DocumentationParameter(
      name: 'overflow',
      type: 'TrPortalOverflowStrategy',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'TrPortalOverflowStrategy.flipThenShift',
      description: 'Estratégia de reposicionamento na viewport.',
    ),
    DocumentationParameter(
      name: 'viewportPadding',
      type: 'EdgeInsets',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'EdgeInsets.all(8)',
      description: 'Margem mínima em relação às bordas da viewport.',
    ),
    DocumentationParameter(
      name: 'dismissOnTapOutside',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Fecha o menu ao tocar fora.',
    ),
    DocumentationParameter(
      name: 'dismissOnEscape',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Fecha o menu ao pressionar Escape.',
    ),
    DocumentationParameter(
      name: 'closeOnSelect',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Fecha automaticamente após selecionar um item.',
    ),
    DocumentationParameter(
      name: 'semanticsLabel',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulo acessível opcional para a superfície do menu.',
    ),
  ];

  @override
  String get styleName => 'TrPopoverMenuStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'popoverStyle',
      type: 'TrPopoverStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'TrPopoverStyle.inherit(theme)',
      description: 'Estilo de superfície aplicado ao TrPopover subjacente.',
    ),
    DocumentationParameter(
      name: 'itemGroupStyle',
      type: 'TrItemGroupStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'TrItemGroupStyle.inherit(theme)',
      description: 'Estilo padrão dos grupos de itens.',
    ),
    DocumentationParameter(
      name: 'minWidth',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '200.0',
      description: 'Largura mínima do menu.',
    ),
    DocumentationParameter(
      name: 'maxWidth',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '320.0',
      description: 'Largura máxima do menu.',
    ),
    DocumentationParameter(
      name: 'maxHeight',
      type: 'double?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Altura máxima opcional que habilita rolagem vertical.',
    ),
    DocumentationParameter(
      name: 'groupSpacing',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'theme.spacing.xs (8.0)',
      description: 'Espaçamento vertical entre grupos de menu.',
    ),
  ];
}
