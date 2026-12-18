import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrContextMenu`.
final class ContextMenuCode extends ComponentCodeTab<TrContextMenu> {
  /// Cria uma [ContextMenuCode].
  const ContextMenuCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrContextMenu(
  menu: [
    TrItemGroup(
      children: [
        TrItem(title: const Text('Duplicar'), onPress: _onDuplicate),
        TrItem(title: const Text('Renomear'), onPress: _onRename),
      ],
    ),
  ],
  child: const FileTile(name: 'Relatorio.pdf'),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Controlador externo e grupos de ações',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
final controller = TrPopoverController();

TrContextMenu(
  controller: controller,
  semanticsLabel: 'Ações do documento',
  menu: [
    TrItemGroup(
      children: [
        TrItem(
          prefix: const TrIcon(TrIcons.copy, size: 16),
          title: const Text('Copiar link'),
          onPress: _copyLink,
        ),
      ],
    ),
    TrItemGroup(
      children: [
        TrItem(
          prefix: const TrIcon(TrIcons.error, size: 16),
          title: const Text('Excluir'),
          onPress: _deleteFile,
        ),
      ],
    ),
  ],
  child: DocumentRow(document: doc),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Customização de estilo via TrContextMenuStyle',
      kind: DocumentationSnippetKind.styling,
      code: '''
final ds = TrTheme.of(context);

TrContextMenu(
  style: TrContextMenuStyle.inherit(ds).copyWith(
    minWidth: 220,
    maxWidth: 300,
    maxHeight: 280,
  ),
  menu: menuGroups,
  child: targetWidget,
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrContextMenu({required menu, required child, ...})',
      whenToUse: 'Exibir ações contextuais na posição do ponteiro por clique secundário ou toque longo.',
      requiredParameters: ['menu', 'child'],
      differencesFromDefault: 'Construtor padrão.',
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
      name: 'child',
      type: 'Widget',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description:
          'Widget alvo que escuta os acionamentos do menu de contexto.',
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
      type: 'TrContextMenuStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrContextMenuStyle.inherit(theme)',
      description: 'Sobrescrita opcional de estilo do menu e dos grupos.',
    ),
    DocumentationParameter(
      name: 'overflow',
      type: 'TrPortalOverflowStrategy',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'TrPortalOverflowStrategy.flipThenShift',
      description: 'Estratégia de reposicionamento quando o menu toca as bordas da viewport.',
    ),
    DocumentationParameter(
      name: 'viewportPadding',
      type: 'EdgeInsets',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'EdgeInsets.all(8)',
      description: 'Margem mínima mantida em relação às bordas da viewport.',
    ),
    DocumentationParameter(
      name: 'dismissOnTapOutside',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Fecha o menu quando o usuário toca fora da superfície.',
    ),
    DocumentationParameter(
      name: 'dismissOnEscape',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Fecha o menu ao pressionar a tecla Escape.',
    ),
    DocumentationParameter(
      name: 'closeOnSelect',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Fecha o menu automaticamente após acionar um item.',
    ),
    DocumentationParameter(
      name: 'enableSecondaryTap',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Habilita abertura por clique secundário do mouse.',
    ),
    DocumentationParameter(
      name: 'enableLongPress',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Habilita abertura por toque longo em dispositivos touch.',
    ),
    DocumentationParameter(
      name: 'semanticsLabel',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description:
          'Rótulo semântico opcional anunciado para a superfície do menu.',
    ),
  ];

  @override
  String get styleName => 'TrContextMenuStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'popoverStyle',
      type: 'TrPopoverStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'TrPopoverStyle.inherit(theme)',
      description: 'Estilo de superfície aplicado ao contêiner flutuante.',
    ),
    DocumentationParameter(
      name: 'itemGroupStyle',
      type: 'TrItemGroupStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'TrItemGroupStyle.inherit(theme)',
      description: 'Estilo padrão herdado pelos TrItemGroup internos.',
    ),
    DocumentationParameter(
      name: 'minWidth',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '200.0',
      description: 'Largura mínima do contêiner do menu (>= 0.0).',
    ),
    DocumentationParameter(
      name: 'maxWidth',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '320.0',
      description: 'Largura máxima do contêiner do menu (>= minWidth).',
    ),
    DocumentationParameter(
      name: 'maxHeight',
      type: 'double?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description:
          'Altura máxima opcional que habilita rolagem vertical interna.',
    ),
    DocumentationParameter(
      name: 'groupSpacing',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'theme.spacing.xs (8.0)',
      description: 'Espaçamento vertical entre múltiplos grupos de menu.',
    ),
  ];
}
