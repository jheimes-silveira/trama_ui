import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrSidebar].
class SidebarOverviewPage extends StatefulWidget {
  /// Creates a [SidebarOverviewPage].
  const SidebarOverviewPage({super.key});

  @override
  State<SidebarOverviewPage> createState() => _SidebarOverviewPageState();
}

class _SidebarOverviewPageState extends State<SidebarOverviewPage> {
  late final TrSidebarController _controller;
  bool _expanded = true;
  String _currentDestinationId = 'home';
  bool _assistantIsOpen = false;
  bool _focusUtilityActive = false;
  String _lastEvent = 'Nenhuma interação ainda.';
  bool _simulateMobile = false;
  TrSidebarSubMenuMode _subMenuMode = TrSidebarSubMenuMode.panel;

  @override
  void initState() {
    super.initState();
    _controller = TrSidebarController(
      initiallyExpanded: true,
      expandedGroups: {'main'},
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<TrSidebarGroup> get _groups => const <TrSidebarGroup>[
    TrSidebarGroup(
      id: 'principal',
      label: '',
      children: <TrSidebarItem>[
        TrSidebarItem(id: 'home', label: 'Início', icon: TrIcons.home),
        TrSidebarItem(
          id: 'conversas',
          label: 'Conversas',
          icon: TrIcons.chat,
        ),
        TrSidebarItem(
          id: 'crm',
          label: 'CRM',
          icon: TrIcons.chartBar,
          subGroups: <TrSidebarGroup>[
            TrSidebarGroup(
              id: 'crm-principal',
              label: '',
              children: <TrSidebarItem>[
                TrSidebarItem(
                  id: 'crm-funil',
                  label: 'Funil de Vendas',
                  icon: TrIcons.chartBar,
                ),
                TrSidebarItem(
                  id: 'crm-contatos',
                  label: 'Contatos',
                  icon: TrIcons.user,
                ),
                TrSidebarItem(
                  id: 'crm-empresas',
                  label: 'Empresas',
                  icon: TrIcons.buildings,
                ),
                TrSidebarItem(
                  id: 'crm-propostas',
                  label: 'Propostas',
                  icon: TrIcons.fileText,
                ),
                TrSidebarItem(
                  id: 'crm-tarefas',
                  label: 'Tarefas',
                  icon: TrIcons.checkCircle,
                ),
                TrSidebarItem(
                  id: 'crm-agendamentos',
                  label: 'Agendamentos',
                  icon: TrIcons.calendar,
                ),
                TrSidebarItem(
                  id: 'crm-tags',
                  label: 'Tags',
                  icon: TrIcons.tag,
                ),
                TrSidebarItem(
                  id: 'crm-grupos-contatos',
                  label: 'Grupos de Contatos',
                  icon: TrIcons.users,
                ),
                TrSidebarItem(
                  id: 'crm-produtos',
                  label: 'Produtos',
                  icon: TrIcons.folder,
                ),
              ],
            ),
            TrSidebarGroup(
              id: 'crm-comissoes',
              label: 'Comissões',
              children: <TrSidebarItem>[
                TrSidebarItem(
                  id: 'crm-minhas-comissoes',
                  label: 'Minhas Comissões',
                  icon: TrIcons.currencyCircleDollar,
                ),
                TrSidebarItem(
                  id: 'crm-aprovacoes',
                  label: 'Aprovações',
                  icon: TrIcons.checkCircle,
                ),
                TrSidebarItem(
                  id: 'crm-relatorio-comissoes',
                  label: 'Relatório de Comissões',
                  icon: TrIcons.chartBar,
                ),
              ],
            ),
          ],
        ),
        TrSidebarItem(
          id: 'recursos',
          label: 'Recursos',
          icon: TrIcons.folder,
        ),
        TrSidebarItem(
          id: 'agente-ia',
          label: 'Agente de IA',
          icon: TrIcons.magicWand,
        ),
        TrSidebarItem(
          id: 'automacoes',
          label: 'Automações',
          icon: TrIcons.schedule,
        ),
        TrSidebarItem(
          id: 'marketing',
          label: 'Marketing',
          icon: TrIcons.tag,
        ),
        TrSidebarItem(
          id: 'relatorios',
          label: 'Relatórios',
          icon: TrIcons.chartLine,
        ),
        TrSidebarItem(
          id: 'configuracoes',
          label: 'Configurações',
          icon: TrIcons.gear,
          subGroups: <TrSidebarGroup>[
            TrSidebarGroup(
              id: 'config-geral',
              label: '',
              children: <TrSidebarItem>[
                TrSidebarItem(
                  id: 'config-gerais',
                  label: 'Geral',
                  icon: TrIcons.gear,
                ),
                TrSidebarItem(
                  id: 'config-telefonia',
                  label: 'Telefonia',
                  icon: TrIcons.deviceMobile,
                ),
                TrSidebarItem(
                  id: 'config-permissoes',
                  label: 'Permissões',
                  icon: TrIcons.checkCircle,
                ),
              ],
            ),
            TrSidebarGroup(
              id: 'config-canais',
              label: 'Canais',
              children: <TrSidebarItem>[
                TrSidebarItem(
                  id: 'config-filas',
                  label: 'Filas',
                  icon: TrIcons.list,
                ),
                TrSidebarItem(
                  id: 'config-canais-atendimento',
                  label: 'Canais de Atendimento',
                  icon: TrIcons.deviceMobile,
                ),
              ],
            ),
            TrSidebarGroup(
              id: 'config-admin',
              label: 'Administração',
              children: <TrSidebarItem>[
                TrSidebarItem(
                  id: 'config-usuarios',
                  label: 'Usuários',
                  icon: TrIcons.users,
                ),
                TrSidebarItem(
                  id: 'config-cargos',
                  label: 'Cargos',
                  icon: TrIcons.userCircle,
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  ];

  Widget _buildSidebar() {
    final sidebar = TrSidebar(
      controller: _controller,
      showCollapseButton: true,
      compactUtilities: true,
      subMenuMode: _subMenuMode,
      header: Text(
        _expanded ? 'Trama UI' : 'T',
        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
      ),
      groups: _groups,
      currentDestinationId: _currentDestinationId,
      onDestinationSelected: (id) {
        setState(() {
          _currentDestinationId = id;
          _lastEvent = 'Destino selecionado: $id';
        });
      },
      onExpandedChanged: (expanded) {
        setState(() => _expanded = expanded);
      },
      searchEnabled: true,
      primaryAction: TrSidebarAction(
        label: 'Falar com a IA',
        icon: TrIcons.magicWand,
        shortcutLabel: 'Ctrl+J',
        active: _assistantIsOpen,
        onPressed: () {
          setState(() {
            _assistantIsOpen = !_assistantIsOpen;
            _lastEvent = _assistantIsOpen
                ? 'Ação principal: aberta (intenção confirmada pelo app)'
                : 'Ação principal: fechada (intenção confirmada pelo app)';
          });
        },
      ),
      utilities: <TrSidebarUtility>[
        const TrSidebarUtility(
          id: 'notificacoes',
          icon: TrIcons.bell,
          label: 'Notificações',
        ),
        TrSidebarUtility(
          id: 'focus',
          icon: TrIcons.schedule,
          label: 'Pausar IA',
          activeLabel: 'IA pausada',
          active: _focusUtilityActive,
          visibleWhenCollapsed: false,
        ),
        const TrSidebarUtility(
          id: 'discador',
          icon: TrIcons.deviceMobile,
          label: 'Discador',
          visibleWhenCollapsed: false,
        ),
        const TrSidebarUtility(
          id: 'ajuda',
          icon: TrIcons.help,
          label: 'Central de Ajuda',
          visibleWhenCollapsed: false,
        ),
      ],
      onUtilityPressed: (id) {
        setState(() {
          if (id == 'focus') {
            _focusUtilityActive = !_focusUtilityActive;
          }
          _lastEvent = 'Utilitário acionado: $id';
        });
      },
      profile: const TrSidebarUserProfile(
        name: 'Jheime Silveira',
        subtitle: 'Jheime Silveira',
        initials: 'JS',
      ),
      profileMenuItems: const <TrSidebarProfileMenuItem>[
        TrSidebarProfileMenuItem(
          id: 'perfil',
          label: 'Perfil',
          icon: TrIcons.user,
        ),
        TrSidebarProfileMenuItem(
          id: 'darkTheme',
          label: 'Escuro',
          icon: TrIcons.moon,
        ),
        TrSidebarProfileMenuItem(
          id: 'preferences',
          label: 'Preferências',
          icon: TrIcons.gear,
        ),
        TrSidebarProfileMenuItem(
          id: 'signOut',
          label: 'Sair',
          icon: TrIcons.signOut,
        ),
      ],
      onProfileItemPressed: (id) {
        setState(() => _lastEvent = 'Item do perfil acionado: $id');
      },
      primaryDestinationIds: const <String>['home', 'conversas', 'crm'],
      mobileBreakpoint: 600,
      mobilePresentationEnabled: true,
    );

    if (!_simulateMobile) {
      return sidebar;
    }
    // Simulação fiel do modo mobile: a largura injetada via MediaQuery é a
    // que o TrSidebar lê para o salto binário desktop × mobile.
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(size: const Size(390, 844)),
      child: sidebar,
    );
  }

  Widget _buildModeRow(
    TrTheme ds, {
    required String title,
    required String description,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: ds.spacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          TrIcon(TrIcons.checkCircle, size: 18, color: ds.colors.success),
          SizedBox(width: ds.spacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  title,
                  style: ds.typography.labelLarge.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: ds.spacing.xxs),
                Text(description, style: ds.typography.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrSidebar',
      description:
          'Apresentação autônoma de navegação lateral: o próprio componente '
          'detecta a largura da tela e troca de apresentação — faixa desktop '
          'expandida ou recolhida, barra inferior flutuante e gaveta de tela '
          'cheia no mobile — sem fiação do shell anfitrião (sem '
          'Scaffold.drawer, sem bottomNavigationBar). O app apenas declara '
          'grupos/itens com id: obrigatório e confirma o estado (destino '
          'atual, assistente aberto, utilitários ativos); a sidebar emite '
          'intenções por callbacks.',
      componentPath: 'lib/src/components/sidebar/tr_sidebar.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Alterne largura, assistente e a simulação mobile. A '
                'paleta abre pelo campo de busca (ou Ctrl+K, via '
                'TrSidebarShortcuts envolvendo este preview); no mobile '
                'simulado, a barra inferior é apresentada via portal na '
                'base da janela e o botão de menu abre a gaveta.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: <Widget>[
                      TrButton(
                        label: _expanded ? 'Recolher barra' : 'Expandir barra',
                        onPressed: _controller.toggle,
                      ),
                      TrButton(
                        label: _assistantIsOpen
                            ? 'Assistente: aberto'
                            : 'Assistente: fechado',
                        variant: TrButtonVariant.outline,
                        onPressed: () {
                          setState(() => _assistantIsOpen = !_assistantIsOpen);
                        },
                      ),
                      TrButton(
                        label: _subMenuMode == TrSidebarSubMenuMode.panel
                            ? 'Submenu: painel externo'
                            : 'Submenu: sublista interna',
                        variant: TrButtonVariant.outline,
                        onPressed: () {
                          setState(() {
                            _subMenuMode =
                                _subMenuMode == TrSidebarSubMenuMode.panel
                                ? TrSidebarSubMenuMode.inline
                                : TrSidebarSubMenuMode.panel;
                            _lastEvent = _subMenuMode == TrSidebarSubMenuMode.panel
                                ? 'Modo de submenu: painel externo'
                                : 'Modo de submenu: sublista interna';
                          });
                        },
                      ),
                      TrButton(
                        label: _simulateMobile
                            ? 'Parar simulação mobile (390px)'
                            : 'Simular mobile (390px)',
                        variant: TrButtonVariant.outline,
                        onPressed: () {
                          setState(() => _simulateMobile = !_simulateMobile);
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.sm),
                  Text(
                    'Destino atual: $_currentDestinationId • $_lastEvent',
                    style: ds.typography.bodySmall.copyWith(
                      color: ds.colors.onSurfaceVariant,
                    ),
                  ),
                  SizedBox(height: ds.spacing.md),
                  TrSidebarShortcuts(
                    controller: _controller,
                    onAssistantToggle: () {
                      setState(() => _assistantIsOpen = !_assistantIsOpen);
                    },
                    child: SizedBox(
                      height: 580,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          _buildSidebar(),
                          Expanded(
                            child: Container(
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: ds.colors.surfaceVariant,
                                borderRadius: ds.borderRadius.sm,
                              ),
                              child: Text(
                                _simulateMobile
                                    ? 'Conteúdo do app — a barra inferior '
                                          'e a gaveta são camadas via portal.'
                                    : 'Área de conteúdo do app',
                                textAlign: TextAlign.center,
                                style: ds.typography.bodyMedium.copyWith(
                                  color: ds.colors.onSurfaceVariant,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Modos de Apresentação',
            description:
                'Quatro apresentações, um único widget. A troca é binária '
                'pela largura da tela (mobileBreakpoint, padrão 600), sem '
                'faixa tablet intermediária.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  _buildModeRow(
                    ds,
                    title: 'Desktop expandido',
                    description:
                        'Faixa lateral na largura de '
                        'TrSidebarStyle.expandedWidth, com campo-gatilho de '
                        'busca (“Buscar...”), grupos, utilitários, '
                        'assistente, perfil e footer declarativos.',
                  ),
                  _buildModeRow(
                    ds,
                    title: 'Desktop recolhido',
                    description:
                        'Faixa na largura de collapsedWidth: só ícones, '
                        'com Tooltip apenas neste modo, botão de lupa para '
                        'a busca, badgeText oculto e cabeçalhos de grupo '
                        'suprimidos.',
                  ),
                  _buildModeRow(
                    ds,
                    title: 'Mobile — barra inferior flutuante',
                    description:
                        'Abaixo do breakpoint, a faixa desktop some e o '
                        'componente apresenta, via portal, a barra '
                        'inferior com os destinos de '
                        'primaryDestinationIds (na ordem declarada), o '
                        'botão “Abrir menu” e o assistente elevado. '
                        'Utilitários declarativos vão para botões no topo '
                        'do slot.',
                  ),
                  _buildModeRow(
                    ds,
                    title: 'Mobile — gaveta de tela cheia',
                    description:
                        'O botão de menu (ou o gesto de arrastar a partir '
                        'da borda esquerda) abre a gaveta via portal: '
                        'busca no topo, seções nomeadas com drill-down '
                        '(grupo nunca navega direto no mobile) e a conta '
                        'ao fim. Cruzar de volta ao desktop fecha gaveta '
                        'e paleta.',
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Onde usar e onde não usar',
            description:
                'Diretrizes práticas para a apresentação autônoma, '
                'incluindo a coexistência com shells que já apresentam '
                'navegação.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use a apresentação autônoma quando nenhum shell apresenta navegação',
                  description:
                      'Sem TrScaffold/TrAdminShell montando drawer ou '
                      'barra inferior, deixe mobilePresentationEnabled '
                      'ligado (padrão): a sidebar detecta a largura, '
                      'apresenta barra + gaveta + gesto de borda e '
                      'troca de modo sozinha.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Com TrAdminShell, passe mobilePresentationEnabled: false (obrigatório)',
                  description:
                      'O TrAdminShell já apresenta um Drawer próprio no '
                      'mobile em torno do sidebarBuilder. Manter a '
                      'apresentação autônoma ligada duplicaria a '
                      'apresentação (duas gavetas/barras). Com false, '
                      'abaixo do breakpoint o TrSidebar não apresenta '
                      'nenhuma camada — nem faixa, nem barra — e quem '
                      'apresenta é o shell. Um único apresentador por '
                      'camada, sempre.',
                  code: "TrAdminShell(\n  sidebarBuilder: (context, result) => TrSidebar(\n    mobilePresentationEnabled: false, // obrigatório com o shell\n    groups: groups,\n  ),\n  headerBuilder: (_) => MyHeader(),\n  content: MyPage(),\n)",
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Declare ids estáveis em grupos, itens e utilitários',
                  description:
                      'id: é obrigatório em TrSidebarGroup, TrSidebarItem '
                      'e TrSidebarUtility. Eles sustentam a expansão por '
                      'grupo (TrSidebarController), os '
                      'primaryDestinationIds da barra mobile e o '
                      'currentDestinationId — ids inexistentes em '
                      'primaryDestinationIds são ignorados, sem destino '
                      'substituto inventado.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title:
                      'Confirme o estado pelo app; a sidebar só emite intenção',
                  description:
                      'currentDestinationId, assistantIsOpen e '
                      'TrSidebarUtility.active são estado confirmado '
                      'pelo app. A sidebar emite onDestinationSelected, '
                      'onAssistantToggle e onUtilityPressed; até o app '
                      'atualizar as props, nada muda visualmente — por '
                      'design.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não combine as duas apresentações mobile',
                  description:
                      'Não monte TrSidebar autônomo dentro de um shell '
                      'que já apresenta drawer/navigation bar sem '
                      'mobilePresentationEnabled: false. O resultado são '
                      'duas gavetas ou barra+drawer simultâneos.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não dependa de item.selected quando usa currentDestinationId',
                  description:
                      'Quando currentDestinationId não é nulo, ele '
                      'prevalece sobre item.selected para o destaque '
                      'visual e semântico. Manter os dois pode esconder '
                      'qual é o destino realmente confirmado.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não crie grupo navigable sem destinationId',
                  description:
                      'Grupo em modo navigable sem destinationId é '
                      'inerte (sem handler) e dispara assert quando o '
                      'handler é acionado diretamente. Use expandable '
                      '(padrão) para agrupar e recolher, ou informe o '
                      'destinationId para navegar pelo cabeçalho.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não espere que a sidebar abra o painel do assistente',
                  description:
                      'O botão Assistente (e o Ctrl+J) apenas emite a '
                      'intenção onAssistantToggle. O painel pertence ao '
                      'app; o destaque “aberto” só aparece quando '
                      'assistantIsOpen é true.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Exemplos em Situações Reais',
            description:
                'Dois cenários típicos de integração, com o contrato de '
                'cada um.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                TrCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'App autônomo, sem shell de navegação',
                        style: ds.typography.titleSmall.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: ds.spacing.xs),
                      Text(
                        'O TrSidebar é colocado direto no slot lateral '
                        'do layout. No desktop ele é a faixa recolhível; '
                        'abaixo de mobileBreakpoint (600), ele mesmo '
                        'apresenta a barra inferior, a gaveta e o gesto '
                        'de borda. Nenhuma fiação de Scaffold.drawer ou '
                        'bottomNavigationBar é necessária — basta '
                        'primaryDestinationIds apontar para ids '
                        'existentes na árvore de grupos.',
                        style: ds.typography.bodyMedium,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                TrCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Dentro do TrAdminShell (coexistência)',
                        style: ds.typography.titleSmall.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: ds.spacing.xs),
                      Text(
                        'O shell mantém a apresentação mobile (Drawer '
                        'próprio) e o TrSidebar contribui apenas com o '
                        'conteúdo desktop. A regra é obrigatória: '
                        'mobilePresentationEnabled: false — sem ela, '
                        'autônomo e shell apresentam camadas duplicadas.',
                        style: ds.typography.bodyMedium,
                      ),
                      SizedBox(height: ds.spacing.sm),
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(ds.spacing.md),
                        decoration: BoxDecoration(
                          color: ds.colors.surfaceContainerHighest,
                          borderRadius: ds.borderRadius.sm,
                        ),
                        child: SelectableText(
                          "TrSidebar(\n  mobilePresentationEnabled: false,\n  groups: groups,\n  // ...props desktop (busca, perfil, utilitários)\n)",
                          style: ds.typography.bodySmall.copyWith(
                            fontFamily: 'monospace',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
