import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrSidebar] — todos os modos entregues (T3–T6)
/// com exemplos vivos sobre a API final.
class SidebarVariantsPage extends StatefulWidget {
  /// Creates a [SidebarVariantsPage].
  const SidebarVariantsPage({super.key});

  @override
  State<SidebarVariantsPage> createState() => _SidebarVariantsPageState();
}

class _SidebarVariantsPageState extends State<SidebarVariantsPage> {
  late final TrSidebarController _groupsController;
  late final TrSidebarController _collapsedController;
  late final TrSidebarController _searchController;
  late final TrSidebarController _utilitiesController;
  late final TrSidebarController _assistantController;
  late final TrSidebarController _profileController;
  late final TrSidebarController _mobileController;

  bool _collapsedExpanded = false;
  bool _searchExpanded = true;
  bool _searchEnabled = true;
  bool _focusActive = false;
  bool _alertsActive = false;
  bool _utilitiesExpanded = true;
  bool _assistantIsOpen = false;
  bool _simulateMobile = false;
  bool _mobileCoexistence = false;
  bool _mobileAssistantIsOpen = false;

  String _groupDestination = 'docs';
  String _groupStatus = 'Nenhum destino selecionado nesta seção.';
  String _utilityStatus = 'Nenhum utilitário acionado ainda.';
  String _profileStatus = 'Nenhum item do perfil acionado ainda.';
  String _mobileDestination = 'home';

  @override
  void initState() {
    super.initState();
    _groupsController = TrSidebarController(expandedGroups: {'conteudos'});
    _collapsedController = TrSidebarController(initiallyExpanded: false);
    _searchController = TrSidebarController();
    _utilitiesController = TrSidebarController();
    _assistantController = TrSidebarController();
    _profileController = TrSidebarController();
    _mobileController = TrSidebarController(expandedGroups: {'principal'});
  }

  @override
  void dispose() {
    _groupsController.dispose();
    _collapsedController.dispose();
    _searchController.dispose();
    _utilitiesController.dispose();
    _assistantController.dispose();
    _profileController.dispose();
    _mobileController.dispose();
    super.dispose();
  }

  /// Moldura comum dos exemplos: sidebar à esquerda e área de conteúdo
  /// que reflete a última interação, como num app real.
  Widget _preview(
    TrTheme ds, {
    required Widget sidebar,
    required String status,
  }) {
    return SizedBox(
      height: 380,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          sidebar,
          Expanded(
            child: Container(
              alignment: Alignment.center,
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceVariant,
                borderRadius: ds.borderRadius.sm,
              ),
              child: Text(
                status,
                textAlign: TextAlign.center,
                style: ds.typography.bodyMedium.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _controls(TrTheme ds, List<Widget> buttons) {
    return Wrap(
      spacing: ds.spacing.sm,
      runSpacing: ds.spacing.sm,
      children: buttons,
    );
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrSidebar — Variantes',
      description:
          'Modo duplo de grupo (expansível × navegável), recolhido com '
          'tooltip, busca com paleta, utilitários do rodapé, assistente '
          'como intenção, perfil com popup configurável e a apresentação '
          'mobile (barra inferior + gaveta).',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          // ── Grupo expansível × navegável ──────────────────────────────
          ComponentSection(
            title: 'Grupo expansível vs. navegável',
            description:
                'TrSidebarGroup.mode decide o gesto do cabeçalho: '
                'expandable (padrão) recolhe/mostra os filhos via '
                'TrSidebarController; navigable navega para '
                'destinationId e mantém os filhos sempre visíveis, sem '
                'caret. Toque nos cabeçalhos abaixo.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _preview(
                  ds,
                  status:
                      'Destino confirmado pelo app: $_groupDestination\n'
                      '$_groupStatus',
                  sidebar: TrSidebar(
                    controller: _groupsController,
                    searchEnabled: false,
                    currentDestinationId: _groupDestination,
                    onDestinationSelected: (id) {
                      setState(() {
                        _groupDestination = id;
                        _groupStatus =
                            'onDestinationSelected("$id") — o app confirmou '
                            'o destino atual.';
                      });
                    },
                    groups: const <TrSidebarGroup>[
                      TrSidebarGroup(
                        id: 'conteudos',
                        label: 'Conteúdos',
                        children: <TrSidebarItem>[
                          TrSidebarItem(
                            id: 'docs',
                            label: 'Documentos',
                            icon: TrIcons.fileText,
                          ),
                          TrSidebarItem(
                            id: 'media',
                            label: 'Mídia',
                            icon: TrIcons.folder,
                            badgeText: 'Novo',
                          ),
                        ],
                      ),
                      TrSidebarGroup(
                        id: 'painel',
                        label: 'Painel',
                        mode: TrSidebarGroupMode.navigable,
                        destinationId: 'painel-home',
                        children: <TrSidebarItem>[
                          TrSidebarItem(
                            id: 'painel-home',
                            label: 'Início do painel',
                            icon: TrIcons.home,
                          ),
                          TrSidebarItem(
                            id: 'painel-graph',
                            label: 'Gráficos',
                            icon: TrIcons.chartBar,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ── Recolhido + tooltip ───────────────────────────────────────
          ComponentSection(
            title: 'Recolhido + Tooltip (somente nele)',
            description:
                'Recolhido, só ícones permanecem: o rótulo aparece como '
                'Tooltip ao passar o cursor — apenas neste modo. '
                'badgeText só é exibido expandido; o destino destacado '
                'continua legível por Semantics(selected:).',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _controls(ds, <Widget>[
                  TrButton(
                    label: _collapsedExpanded
                        ? 'Recolher (ver tooltips)'
                        : 'Expandir (ver badge)',
                    onPressed: _collapsedController.toggle,
                  ),
                ]),
                SizedBox(height: ds.spacing.sm),
                _preview(
                  ds,
                  status: _collapsedExpanded
                      ? 'Expandida: rótulos e badgeText visíveis.'
                      : 'Recolhida: passe o cursor sobre um ícone para '
                            'ler o Tooltip. O badge some neste modo.',
                  sidebar: TrSidebar(
                    controller: _collapsedController,
                    searchEnabled: false,
                    onExpandedChanged: (expanded) {
                      setState(() => _collapsedExpanded = expanded);
                    },
                    groups: const <TrSidebarGroup>[
                      TrSidebarGroup(
                        id: 'inbox',
                        label: 'Geral',
                        children: <TrSidebarItem>[
                          TrSidebarItem(
                            id: 'notifications',
                            label: 'Notificações',
                            icon: TrIcons.bell,
                            badgeText: '5',
                          ),
                          TrSidebarItem(
                            id: 'perfil',
                            label: 'Perfil',
                            icon: TrIcons.user,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ── Busca: gatilho, lupa e Ctrl+K ─────────────────────────────
          ComponentSection(
            title: 'Busca — gatilho, botão lupa e Ctrl+K',
            description:
                'Expandida, o topo é um campo-gatilho “Buscar...”; '
                'recolhida, vira o botão de lupa (Semantics “Buscar”). '
                'Ambos abrem a paleta via portal — filtrada, navegável '
                'por setas/Enter e fechável com Escape, que devolve o '
                'foco ao gatilho. O atalho Ctrl+K exige '
                'TrSidebarShortcuts na raiz do app (ver aba Código); '
                'aqui o botão “Abrir paleta” exercita o mesmo caminho.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _controls(ds, <Widget>[
                  TrButton(
                    label: _searchExpanded
                        ? 'Recolher (busca vira lupa)'
                        : 'Expandir (busca vira campo)',
                    onPressed: _searchController.toggle,
                  ),
                  TrButton(
                    label: 'Abrir paleta',
                    variant: TrButtonVariant.outline,
                    onPressed: _searchEnabled
                        ? _searchController.openPalette
                        : null,
                  ),
                  TrButton(
                    label: _searchEnabled
                        ? 'searchEnabled: ligado'
                        : 'searchEnabled: desligado',
                    variant: TrButtonVariant.outline,
                    onPressed: () {
                      setState(() => _searchEnabled = !_searchEnabled);
                    },
                  ),
                ]),
                SizedBox(height: ds.spacing.sm),
                TrSidebarShortcuts(
                  controller: _searchController,
                  child: _preview(
                    ds,
                    status: _searchEnabled
                        ? 'Toque no campo/lupa (ou Ctrl+K / “Abrir paleta”) e '
                              'digite para filtrar destinos.'
                        : 'searchEnabled: false suprime o gatilho e fecha '
                              'a paleta se estiver aberta.',
                    sidebar: TrSidebar(
                      controller: _searchController,
                      searchEnabled: _searchEnabled,
                      onExpandedChanged: (expanded) {
                        setState(() => _searchExpanded = expanded);
                      },
                      groups: const <TrSidebarGroup>[
                        TrSidebarGroup(
                          id: 'busca',
                          label: 'Navegação',
                          children: <TrSidebarItem>[
                            TrSidebarItem(
                              id: 'home',
                              label: 'Início',
                              icon: TrIcons.home,
                            ),
                            TrSidebarItem(
                              id: 'metrics',
                              label: 'Métricas',
                              icon: TrIcons.chartBar,
                            ),
                            TrSidebarItem(
                              id: 'customers',
                              label: 'Clientes',
                              icon: TrIcons.users,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ── Utilitários do rodapé ─────────────────────────────────────
          ComponentSection(
            title: 'Utilitários do rodapé (active / activeLabel)',
            description:
                'TrSidebarUtility é declarativo: ícone, rótulo e estado '
                'ativo confirmado pelo app. Ativo troca o rótulo visível '
                'por activeLabel (ex.: “Pausar foco” → “Pausa ativa”), '
                'destaca ícone/fundo e anuncia selected — toque para '
                'alternar. visibleWhenCollapsed controla quem sobrevive '
                'ao modo recolhido.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _controls(ds, <Widget>[
                  TrButton(
                    label: _utilitiesExpanded
                        ? 'Recolher (testar visibleWhenCollapsed)'
                        : 'Expandir',
                    onPressed: _utilitiesController.toggle,
                  ),
                ]),
                SizedBox(height: ds.spacing.sm),
                _preview(
                  ds,
                  status: _utilityStatus,
                  sidebar: TrSidebar(
                    controller: _utilitiesController,
                    searchEnabled: false,
                    onExpandedChanged: (expanded) {
                      setState(() => _utilitiesExpanded = expanded);
                    },
                    utilities: <TrSidebarUtility>[
                      TrSidebarUtility(
                        id: 'focus',
                        icon: TrIcons.schedule,
                        label: 'Pausar foco',
                        activeLabel: 'Pausa ativa',
                        active: _focusActive,
                      ),
                      TrSidebarUtility(
                        id: 'alerts',
                        icon: TrIcons.bell,
                        label: 'Alertas',
                        active: _alertsActive,
                        visibleWhenCollapsed: false,
                      ),
                    ],
                    onUtilityPressed: (id) {
                      setState(() {
                        if (id == 'focus') {
                          _focusActive = !_focusActive;
                        }
                        if (id == 'alerts') {
                          _alertsActive = !_alertsActive;
                        }
                        _utilityStatus = 'onUtilityPressed("$id")';
                      });
                    },
                    groups: const <TrSidebarGroup>[
                      TrSidebarGroup(
                        id: 'geral',
                        label: 'Geral',
                        children: <TrSidebarItem>[
                          TrSidebarItem(
                            id: 'home',
                            label: 'Início',
                            icon: TrIcons.home,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ── Assistente como intenção ──────────────────────────────────
          ComponentSection(
            title: 'Assistente como intenção',
            description:
                'O botão Assistente não abre painel nenhum: ele emite '
                'onAssistantToggle e cabe ao app confirmar o estado em '
                'assistantIsOpen — só então o item fica destacado '
                '(visual e Semantics selected). No mobile, o mesmo '
                'botão fica elevado sobre a barra inferior.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _controls(ds, <Widget>[
                  TrButton(
                    label: _assistantIsOpen
                        ? 'Assistente aberto — fechar (intenção)'
                        : 'Assistente fechado — abrir (intenção)',
                    onPressed: () {
                      setState(() => _assistantIsOpen = !_assistantIsOpen);
                    },
                  ),
                ]),
                SizedBox(height: ds.spacing.sm),
                _preview(
                  ds,
                  status: _assistantIsOpen
                      ? 'assistantIsOpen: true — o app confirmou o '
                            'painel aberto; o item acende.'
                      : 'assistantIsOpen: false — tocar no Assistente '
                            'apenas emite a intenção.',
                  sidebar: TrSidebar(
                    controller: _assistantController,
                    searchEnabled: false,
                    assistantIsOpen: _assistantIsOpen,
                    onAssistantToggle: () {
                      setState(() => _assistantIsOpen = !_assistantIsOpen);
                    },
                    groups: const <TrSidebarGroup>[
                      TrSidebarGroup(
                        id: 'geral',
                        label: 'Geral',
                        children: <TrSidebarItem>[
                          TrSidebarItem(
                            id: 'home',
                            label: 'Início',
                            icon: TrIcons.home,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ── Perfil + popup configurável ───────────────────────────────
          ComponentSection(
            title: 'Perfil + popup configurável',
            description:
                'TrSidebarUserProfile desenha a linha da conta (avatar '
                'por iniciais quando não há override). Tocar abre o '
                'popup acima da linha: profileMenuItems define os ids '
                'emitidos via onProfileItemPressed; quando null e há '
                'perfil, a sidebar usa a lista padrão '
                'perfil/darkTheme/preferences/signOut. Paleta aberta e '
                'popup são mutuamente exclusivos.',
            child: _preview(
              ds,
              status: _profileStatus,
              sidebar: TrSidebar(
                controller: _profileController,
                searchEnabled: false,
                profile: const TrSidebarUserProfile(
                  name: 'Ana Costa',
                  subtitle: 'admin@trama.dev',
                  badgeText: 'Admin',
                ),
                profileMenuItems: const <TrSidebarProfileMenuItem>[
                  TrSidebarProfileMenuItem(
                    id: 'perfil',
                    label: 'Perfil',
                    icon: TrIcons.user,
                  ),
                  TrSidebarProfileMenuItem(
                    id: 'darkTheme',
                    label: 'Tema escuro',
                    icon: TrIcons.moon,
                  ),
                  TrSidebarProfileMenuItem(
                    id: 'signOut',
                    label: 'Sair',
                    icon: TrIcons.signOut,
                  ),
                ],
                onProfileItemPressed: (id) {
                  setState(() {
                    _profileStatus = 'onProfileItemPressed("$id")';
                  });
                },
                groups: const <TrSidebarGroup>[
                  TrSidebarGroup(
                    id: 'geral',
                    label: 'Geral',
                    children: <TrSidebarItem>[
                      TrSidebarItem(
                        id: 'home',
                        label: 'Início',
                        icon: TrIcons.home,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // ── Mobile: barra inferior + gaveta ───────────────────────────
          ComponentSection(
            title: 'Mobile — barra inferior + gaveta',
            description:
                'Simule 390px: abaixo de mobileBreakpoint (600) a faixa '
                'some e o componente apresenta, via portal, a barra '
                'inferior flutuante (primaryDestinationIds na ordem, '
                '“Abrir menu”, assistente elevado) e a gaveta de tela '
                'cheia — por botão ou arrastando da borda esquerda. Na '
                'gaveta, grupos fazem drill-down e nunca navegam direto; '
                'a conta fica ao fim. Com TrAdminShell, esta apresentação '
                'deve ser desligada (mobilePresentationEnabled: false).',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _controls(ds, <Widget>[
                  TrButton(
                    label: _simulateMobile
                        ? 'Parar simulação (voltar ao desktop)'
                        : 'Simular mobile (390px)',
                    onPressed: () {
                      setState(() {
                        _simulateMobile = !_simulateMobile;
                        if (_simulateMobile) {
                          _mobileCoexistence = false;
                        }
                      });
                    },
                  ),
                  TrButton(
                    label: _mobileCoexistence
                        ? 'Coexistência: desligada'
                        : 'Coexistência c/ shell (390px)',
                    variant: TrButtonVariant.outline,
                    onPressed: () {
                      setState(() {
                        _mobileCoexistence = !_mobileCoexistence;
                        if (_mobileCoexistence) {
                          _simulateMobile = true;
                        }
                      });
                    },
                  ),
                ]),
                SizedBox(height: ds.spacing.sm),
                _preview(
                  ds,
                  status: _simulateMobile
                      ? (_mobileCoexistence
                            ? 'mobilePresentationEnabled=false (coexistência): '
                                  'só a faixa desktop — como no '
                                  'DocumentationShell + TrAdminShell.'
                            : 'Mobile ativo: barra inferior + gaveta na '
                                  'largura simulada — “Abrir menu” ou gesto '
                                  'na borda esquerda.')
                      : 'Destino mobile confirmado: $_mobileDestination\n'
                            'Ative a simulação para ver barra + gaveta.',
                  sidebar: _buildMobileSidebar(),
                ),
              ],
            ),
          ),

          const ComponentSection(
            title: 'Catálogo de Variantes',
            description: 'Superfícies configuráveis de TrSidebar.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'TrSidebarGroupMode.expandable',
                  description: 'Cabeçalho recolhe/mostra filhos (padrão).',
                ),
                VariantItem(
                  name: 'TrSidebarGroupMode.navigable',
                  description:
                      'Cabeçalho navega para destinationId; filhos '
                      'sempre visíveis, sem caret.',
                ),
                VariantItem(
                  name: 'currentDestinationId',
                  description:
                      'Destino confirmado pelo app; prevalece sobre '
                      'item.selected.',
                ),
                VariantItem(
                  name: 'searchEnabled + paleta',
                  description:
                      'Campo-gatilho/lupa abre a paleta; Ctrl+K via '
                      'TrSidebarShortcuts.',
                ),
                VariantItem(
                  name: 'utilities',
                  description:
                      'Rodapé desktop / topo mobile; active + '
                      'activeLabel confirmados pelo app.',
                ),
                VariantItem(
                  name: 'profile + profileMenuItems',
                  description:
                      'Linha da conta com popup configurável por '
                      'id/label/icon.',
                ),
                VariantItem(
                  name: 'primaryDestinationIds',
                  description:
                      'Destinos da barra inferior mobile, na ordem '
                      'declarada.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileSidebar() {
    final sidebar = TrSidebar(
      controller: _mobileController,
      searchEnabled: true,
      currentDestinationId: _mobileDestination,
      onDestinationSelected: (id) {
        setState(() => _mobileDestination = id);
      },
      assistantIsOpen: _mobileAssistantIsOpen,
      onAssistantToggle: () {
        setState(() => _mobileAssistantIsOpen = !_mobileAssistantIsOpen);
      },
      utilities: const <TrSidebarUtility>[
        TrSidebarUtility(
          id: 'focus',
          icon: TrIcons.schedule,
          label: 'Pausar foco',
          activeLabel: 'Pausa ativa',
        ),
      ],
      profile: const TrSidebarUserProfile(
        name: 'Ana Costa',
        subtitle: 'admin@trama.dev',
      ),
      primaryDestinationIds: const <String>['home', 'metrics', 'billing'],
      mobileBreakpoint: 600,
      mobilePresentationEnabled: !_mobileCoexistence,
      groups: const <TrSidebarGroup>[
        TrSidebarGroup(
          id: 'principal',
          label: 'Principal',
          children: <TrSidebarItem>[
            TrSidebarItem(id: 'home', label: 'Início', icon: TrIcons.home),
            TrSidebarItem(
              id: 'metrics',
              label: 'Métricas',
              icon: TrIcons.chartBar,
            ),
            TrSidebarItem(
              id: 'billing',
              label: 'Faturamento',
              icon: TrIcons.currencyCircleDollar,
            ),
          ],
        ),
        TrSidebarGroup(
          id: 'conta',
          label: 'Conta',
          children: <TrSidebarItem>[
            TrSidebarItem(
              id: 'settings',
              label: 'Configurações',
              icon: TrIcons.gear,
            ),
          ],
        ),
      ],
    );

    if (!_simulateMobile) {
      return sidebar;
    }
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(size: const Size(390, 844)),
      child: sidebar,
    );
  }
}
