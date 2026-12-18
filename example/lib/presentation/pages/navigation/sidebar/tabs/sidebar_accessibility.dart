import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrSidebar`.
final class SidebarAccessibility extends ComponentAccessibilityTab<TrSidebar> {
  /// Cria uma [SidebarAccessibility].
  const SidebarAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '2.1.1',
      title: 'Teclado',
      description:
          'Suporta navegação por teclado na paleta de busca e nos itens '
          'clicáveis via TrTappable e atalhos configuráveis.',
    ),
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'Expõe rótulos semânticos configuráveis via TrSidebarLabels '
          '(recolher, expandir, abrir menu, busca) e semanticsLabel por item.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrSidebar>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrSidebar>(
      type: DoAndDontType.do_,
      title: 'Localize TrSidebarLabels para o idioma da aplicação',
      description:
          'Permite traduzir todos os textos internos e rótulos de leitor de '
          'tela (ex.: collapseSidebar, expandSidebar, searchSemanticsLabel).',
      code: '''
TrSidebar(
  groups: groups,
  labels: const TrSidebarLabels(
    collapseSidebar: 'Recolher menu lateral',
    expandSidebar: 'Expandir menu lateral',
  ),
)''',
    ),
    DocumentationDoAndDont<TrSidebar>(
      type: DoAndDontType.do_,
      title: 'Forneça ícones distintos em cada TrSidebarItem para o modo recolhido',
      description:
          'Quando a sidebar está recolhida (56px), apenas o ícone fica visível '
          'junto ao rótulo semântico.',
      example: DocumentationExample<TrSidebar>(
        title: 'Itens com ícones claros',
        description: 'Cada destino possui ícone e rótulo semântico.',
        componentBuilder: (_) => TrSidebar(
          groups: const [
            TrSidebarGroup(
              id: 'nav',
              label: 'Menu',
              children: [
                TrSidebarItem(id: 'home', label: 'Início', icon: TrIcons.home),
                TrSidebarItem(
                  id: 'settings',
                  label: 'Ajustes',
                  icon: TrIcons.moreVertical,
                ),
              ],
            ),
          ],
          currentDestinationId: 'home',
          onDestinationSelected: (_) {},
          mobilePresentationEnabled: false,
          searchEnabled: false,
        ),
        contextBuilder: (_, component) => component,
      ),
    ),
    DocumentationDoAndDont<TrSidebar>(
      type: DoAndDontType.dont_,
      title: 'Não omita ícones quando showCollapseButton estiver ativo',
      description:
          'Sem ícone, o item recolhido perde sua referência visual no rail '
          'compacto.',
      code: '''
// Sempre defina icon em TrSidebarItem quando a barra puder recolher.''',
    ),
    DocumentationDoAndDont<TrSidebar>(
      type: DoAndDontType.dont_,
      title: 'Não use rótulos ambíguos em TrSidebarUtility',
      description:
          'O campo label é usado como rótulo acessível no modo compacto; '
          'descreva claramente a ação.',
      code: '''
TrSidebarUtility(id: 'help', icon: TrIcons.info, label: 'Central de Ajuda')''',
    ),
  ];
}
