import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

List<TrSidebarGroup> _sampleGroups() => const [
  TrSidebarGroup(
    id: 'principal',
    label: 'Principal',
    children: [
      TrSidebarItem(id: 'dashboard', label: 'Dashboard', icon: TrIcons.home),
      TrSidebarItem(
        id: 'orders',
        label: 'Pedidos',
        icon: TrIcons.fileText,
        badgeText: '12',
      ),
      TrSidebarItem(id: 'clients', label: 'Clientes', icon: TrIcons.user),
    ],
  ),
  TrSidebarGroup(
    id: 'sistema',
    label: 'Sistema',
    children: [
      TrSidebarItem(
        id: 'settings',
        label: 'Configurações',
        icon: TrIcons.moreVertical,
      ),
    ],
  ),
];

Widget _sidebarShellFrame(
  BuildContext context,
  TrSidebar sidebar, {
  double height = 300,
}) {
  final ds = TrTheme.of(context);
  return Container(
    height: height,
    decoration: BoxDecoration(
      border: Border.all(color: ds.colors.outlineVariant),
      borderRadius: ds.borderRadius.md,
    ),
    clipBehavior: Clip.antiAlias,
    child: Row(
      children: [
        sidebar,
        Expanded(
          child: Container(
            color: ds.colors.surfaceVariant,
            alignment: Alignment.center,
            padding: EdgeInsets.all(ds.spacing.md),
            child: Text(
              'Área principal da aplicação',
              style: ds.typography.bodySmall.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

/// Aba Visão Geral da documentação de `TrSidebar`.
final class SidebarOverview extends ComponentOverviewTab<TrSidebar> {
  /// Cria uma [SidebarOverview].
  const SidebarOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _SidebarPlayground();

  @override
  List<DocumentationDoAndDont<TrSidebar>> get usageDoAndDont => [
    DocumentationDoAndDont<TrSidebar>(
      type: DoAndDontType.do_,
      title: 'Use currentDestinationId e onDestinationSelected para controlar a seleção',
      description:
          'Centralizar o destino ativo em currentDestinationId mantém a '
          'sidebar sincronizada com o roteador da aplicação.',
      example: DocumentationExample<TrSidebar>(
        title: 'Seleção controlada por ID',
        description: 'Destaca o item "orders" com badge.',
        componentBuilder: (_) => TrSidebar(
          groups: _sampleGroups(),
          currentDestinationId: 'orders',
          onDestinationSelected: (_) {},
          mobilePresentationEnabled: false,
          searchEnabled: false,
        ),
        contextBuilder: (context, component) =>
            _sidebarShellFrame(context, component, height: 260),
      ),
    ),
    DocumentationDoAndDont<TrSidebar>(
      type: DoAndDontType.do_,
      title: 'Defina mobilePresentationEnabled: false quando o shell gerenciar o Drawer',
      description:
          'Evita camadas mobile duplicadas quando o aplicativo já possui um '
          'Scaffold com Drawer próprio.',
      code: '''
TrSidebar(
  groups: groups,
  currentDestinationId: activeRouteId,
  onDestinationSelected: _navigateTo,
  mobilePresentationEnabled: false,
)''',
    ),
    DocumentationDoAndDont<TrSidebar>(
      type: DoAndDontType.do_,
      title: 'Ative showCollapseButton para permitir recolhimento em telas desktop',
      description:
          'Permite ao usuário alternar entre largura expandida (260px) e '
          'recolhida (56px) ganhando espaço útil no conteúdo.',
      example: DocumentationExample<TrSidebar>(
        title: 'Com botão de recolher',
        description: 'Alterna entre modo expandido e rail compacto.',
        componentBuilder: (_) => TrSidebar(
          groups: _sampleGroups(),
          currentDestinationId: 'dashboard',
          onDestinationSelected: (_) {},
          showCollapseButton: true,
          mobilePresentationEnabled: false,
          searchEnabled: false,
        ),
        contextBuilder: (context, component) =>
            _sidebarShellFrame(context, component, height: 260),
      ),
    ),
    DocumentationDoAndDont<TrSidebar>(
      type: DoAndDontType.dont_,
      title: 'Não duplique IDs entre TrSidebarItem ou TrSidebarGroup',
      description:
          'IDs únicos são necessários para rastrear seleção, expansão de '
          'grupos e busca interna.',
      code: '''
// Cada grupo e item deve possuir um id único e estável.''',
    ),
    DocumentationDoAndDont<TrSidebar>(
      type: DoAndDontType.dont_,
      title: 'Não passe mobileBreakpoint <= 0',
      description:
          'O construtor dispara assert para valores menores ou iguais a zero.',
      code: '''
// Correto: mobileBreakpoint > 0 (padrão 600.0)
TrSidebar(groups: groups, mobileBreakpoint: 600.0)''',
    ),
    DocumentationDoAndDont<TrSidebar>(
      type: DoAndDontType.dont_,
      title:
          'Não use TrSidebar sem restrição de altura em Column ou ScrollView',
      description:
          'A sidebar possui lista interna rolável; forneça altura definida '
          '(ex.: Expanded ou SizedBox).',
      code: '''
Row(
  children: [
    TrSidebar(groups: groups, mobilePresentationEnabled: false),
    const Expanded(child: MainContent()),
  ],
)''',
    ),
  ];

  @override
  List<DocumentationExample<TrSidebar>> get realExamples => [
    DocumentationExample<TrSidebar>(
      title: 'Shell Corporativo — Grupos + Perfil',
      description: 'Navegação principal com perfil do usuário no rodapé.',
      componentBuilder: (_) => TrSidebar(
        groups: _sampleGroups(),
        currentDestinationId: 'dashboard',
        onDestinationSelected: (_) {},
        mobilePresentationEnabled: false,
        searchEnabled: false,
        profile: const TrSidebarUserProfile(
          name: 'Ana Silva',
          subtitle: 'Operações',
        ),
      ),
      contextBuilder: (context, component) =>
          _sidebarShellFrame(context, component, height: 320),
    ),
    DocumentationExample<TrSidebar>(
      title: 'Com Ação Primária (CTA) no Rodapé',
      description: 'Destaca ação frequente via primaryAction.',
      componentBuilder: (_) => TrSidebar(
        groups: _sampleGroups(),
        currentDestinationId: 'orders',
        onDestinationSelected: (_) {},
        mobilePresentationEnabled: false,
        searchEnabled: false,
        primaryAction: TrSidebarAction(
          label: 'Novo Pedido',
          icon: TrIcons.plus,
          onPressed: () {},
        ),
      ),
      contextBuilder: (context, component) =>
          _sidebarShellFrame(context, component, height: 320),
    ),
    DocumentationExample<TrSidebar>(
      title: 'Subníveis Inline (TrSidebarSubMenuMode.inline)',
      description: 'Expande subitens indentados dentro da própria barra.',
      componentBuilder: (_) => TrSidebar(
        groups: const [
          TrSidebarGroup(
            id: 'modulos',
            label: 'Módulos',
            children: [
              TrSidebarItem(
                id: 'financeiro',
                label: 'Financeiro',
                icon: TrIcons.fileText,
                subGroups: [
                  TrSidebarGroup(
                    id: 'fin_sub',
                    label: 'Contas',
                    children: [
                      TrSidebarItem(id: 'pagar', label: 'A Pagar'),
                      TrSidebarItem(id: 'receber', label: 'A Receber'),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
        currentDestinationId: 'pagar',
        subMenuMode: TrSidebarSubMenuMode.inline,
        onDestinationSelected: (_) {},
        mobilePresentationEnabled: false,
        searchEnabled: false,
      ),
      contextBuilder: (context, component) =>
          _sidebarShellFrame(context, component, height: 280),
    ),
  ];
}

class _SidebarPlayground extends StatefulWidget {
  const _SidebarPlayground();

  @override
  State<_SidebarPlayground> createState() => _SidebarPlaygroundState();
}

class _SidebarPlaygroundState extends State<_SidebarPlayground> {
  String _selectedId = 'dashboard';
  bool _showCollapseButton = true;
  bool _showProfile = true;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: ds.spacing.xs,
          runSpacing: ds.spacing.xs,
          children: [
            FilterChip(
              label: const Text('Botão recolher'),
              selected: _showCollapseButton,
              onSelected: (v) => setState(() => _showCollapseButton = v),
            ),
            FilterChip(
              label: const Text('Perfil no rodapé'),
              selected: _showProfile,
              onSelected: (v) => setState(() => _showProfile = v),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.md),
        _sidebarShellFrame(
          context,
          TrSidebar(
            groups: _sampleGroups(),
            currentDestinationId: _selectedId,
            onDestinationSelected: (id) => setState(() => _selectedId = id),
            showCollapseButton: _showCollapseButton,
            mobilePresentationEnabled: false,
            searchEnabled: false,
            profile: _showProfile
                ? const TrSidebarUserProfile(
                    name: 'Ana Silva',
                    subtitle: 'Operações',
                  )
                : null,
          ),
          height: 320,
        ),
      ],
    );
  }
}
