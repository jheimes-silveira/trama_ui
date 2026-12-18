import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrSidebar`.
final class SidebarCode extends ComponentCodeTab<TrSidebar> {
  /// Cria uma [SidebarCode].
  const SidebarCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrSidebar(
  currentDestinationId: _activeId,
  onDestinationSelected: (id) => setState(() => _activeId = id),
  groups: const [
    TrSidebarGroup(
      id: 'main',
      label: 'Principal',
      children: [
        TrSidebarItem(id: 'home', label: 'Início', icon: TrIcons.home),
        TrSidebarItem(id: 'orders', label: 'Pedidos', icon: TrIcons.fileText),
      ],
    ),
  ],
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Shell completo com perfil, busca e CTA',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
TrSidebar(
  groups: _groups,
  currentDestinationId: _activeId,
  onDestinationSelected: _onNavigate,
  showCollapseButton: true,
  primaryAction: TrSidebarAction(
    label: 'Novo Pedido',
    icon: TrIcons.plus,
    shortcutLabel: 'Ctrl+N',
    onPressed: _createOrder,
  ),
  profile: const TrSidebarUserProfile(
    name: 'Ana Silva',
    subtitle: 'Operações',
  ),
  onProfileItemPressed: _handleProfileAction,
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrSidebar({required groups, controller, ...})',
      whenToUse: 'Barra lateral de navegação responsiva com grupos e slots.',
      requiredParameters: ['groups'],
      differencesFromDefault: 'Construtor padrão.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'groups',
      type: 'List<TrSidebarGroup>',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description: 'Grupos de navegação recolhíveis renderizados na sidebar.',
    ),
    DocumentationParameter(
      name: 'controller',
      type: 'TrSidebarController?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (interno)',
      description: 'Controlador externo para expansão da barra e grupos.',
    ),
    DocumentationParameter(
      name: 'header',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Slot de cabeçalho renderizado acima dos grupos.',
    ),
    DocumentationParameter(
      name: 'footer',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Slot de rodapé renderizado abaixo dos grupos.',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrSidebarStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrSidebarStyle.inherit(theme)',
      description: 'Sobrescrita opcional de tokens visuais.',
    ),
    DocumentationParameter(
      name: 'onExpandedChanged',
      type: 'ValueChanged<bool>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Chamado quando a sidebar expande ou recolhe.',
    ),
    DocumentationParameter(
      name: 'currentDestinationId',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'ID do destino ativo (prevalece sobre item.selected).',
    ),
    DocumentationParameter(
      name: 'onDestinationSelected',
      type: 'ValueChanged<String>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Callback invocado ao selecionar um destino.',
    ),
    DocumentationParameter(
      name: 'searchEnabled',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Habilita o gatilho de busca no topo da barra.',
    ),
    DocumentationParameter(
      name: 'primaryAction',
      type: 'TrSidebarAction?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Ação principal destacada (CTA) no rodapé/FAB mobile.',
    ),
    DocumentationParameter(
      name: 'labels',
      type: 'TrSidebarLabels',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'const TrSidebarLabels()',
      description: 'Rótulos configuráveis de interface e acessibilidade.',
    ),
    DocumentationParameter(
      name: 'utilities',
      type: 'List<TrSidebarUtility>',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'const []',
      description: 'Utilitários declarativos exibidos no rodapé.',
    ),
    DocumentationParameter(
      name: 'onUtilityPressed',
      type: 'ValueChanged<String>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Callback invocado ao acionar um utilitário.',
    ),
    DocumentationParameter(
      name: 'profile',
      type: 'TrSidebarUserProfile?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Perfil do usuário exibido no rodapé.',
    ),
    DocumentationParameter(
      name: 'profileMenuItems',
      type: 'List<TrSidebarProfileMenuItem>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (itens padrão)',
      description: 'Itens do menu popup do perfil.',
    ),
    DocumentationParameter(
      name: 'onProfileItemPressed',
      type: 'ValueChanged<String>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Callback invocado ao selecionar item do menu do perfil.',
    ),
    DocumentationParameter(
      name: 'mobileBreakpoint',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '600.0',
      description: 'Largura abaixo da qual a sidebar entra no modo mobile.',
    ),
    DocumentationParameter(
      name: 'mobilePresentationEnabled',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Habilita barra/gaveta mobile próprias da sidebar.',
    ),
    DocumentationParameter(
      name: 'showCollapseButton',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description: 'Exibe botão de recolher/expandir no topo desktop.',
    ),
    DocumentationParameter(
      name: 'subMenuMode',
      type: 'TrSidebarSubMenuMode',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'TrSidebarSubMenuMode.panel',
      description: 'Modo de exibição de subgrupos: panel ou inline.',
    ),
  ];

  @override
  List<DocumentationEnumReference> get enums => [
    DocumentationEnumReference(
      name: 'TrSidebarGroupMode',
      values: const [
        DocumentationEnumValue(
          name: 'TrSidebarGroupMode.expandable',
          description: 'Grupo recolhível que expande/oculta seus filhos.',
        ),
        DocumentationEnumValue(
          name: 'TrSidebarGroupMode.navigable',
          description: 'Grupo clicável que navega para destinationId.',
        ),
      ],
    ),
    DocumentationEnumReference(
      name: 'TrSidebarSubMenuMode',
      values: const [
        DocumentationEnumValue(
          name: 'TrSidebarSubMenuMode.panel',
          description: 'Abre painel secundário externo ao lado da barra.',
        ),
        DocumentationEnumValue(
          name: 'TrSidebarSubMenuMode.inline',
          description: 'Expande subitens indentados sob o item pai.',
        ),
      ],
    ),
  ];
}
