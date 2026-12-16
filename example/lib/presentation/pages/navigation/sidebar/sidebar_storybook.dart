import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _sidebarBuildersAll = <String>[''];

// ── Contextos reais de apresentação ────────────────────────────────────

/// Contextos reais de apresentação do [TrSidebar] no preview.
enum SidebarPresentationContext {
  docs(
    label: 'Documentação',
    caption: 'Navegação de docs com grupos recolhíveis e item ativo.',
  ),
  admin(
    label: 'Admin',
    caption: 'Painel administrativo com cabeçalho, utilitários e perfil.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada da barra sobre superfície neutra.',
  );

  const SidebarPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

// ── Presets rápidos (knobs reais da API final) ─────────────────────────

class _SidebarQuickPreset {
  const _SidebarQuickPreset({
    required this.title,
    required this.expanded,
    required this.groupMode,
    required this.showProfile,
    required this.showUtilities,
    required this.utilityActive,
    required this.assistantIsOpen,
    required this.searchEnabled,
    required this.mobilePresentationEnabled,
    required this.mobileBreakpoint,
    required this.viewportWidth,
    required this.context,
  });

  final String title;
  final bool expanded;
  final TrSidebarGroupMode groupMode;
  final bool showProfile;
  final bool showUtilities;
  final bool utilityActive;
  final bool assistantIsOpen;
  final bool searchEnabled;
  final bool mobilePresentationEnabled;
  final double mobileBreakpoint;
  final double viewportWidth;
  final SidebarPresentationContext context;
}

const _quickPresets = <_SidebarQuickPreset>[
  _SidebarQuickPreset(
    title: 'Expandida',
    expanded: true,
    groupMode: TrSidebarGroupMode.expandable,
    showProfile: true,
    showUtilities: true,
    utilityActive: false,
    assistantIsOpen: false,
    searchEnabled: true,
    mobilePresentationEnabled: true,
    mobileBreakpoint: 600,
    viewportWidth: 1024,
    context: SidebarPresentationContext.docs,
  ),
  _SidebarQuickPreset(
    title: 'Recolhida',
    expanded: false,
    groupMode: TrSidebarGroupMode.expandable,
    showProfile: true,
    showUtilities: true,
    utilityActive: false,
    assistantIsOpen: false,
    searchEnabled: true,
    mobilePresentationEnabled: true,
    mobileBreakpoint: 600,
    viewportWidth: 1024,
    context: SidebarPresentationContext.docs,
  ),
  _SidebarQuickPreset(
    title: 'Grupo navegável',
    expanded: true,
    groupMode: TrSidebarGroupMode.navigable,
    showProfile: true,
    showUtilities: true,
    utilityActive: false,
    assistantIsOpen: false,
    searchEnabled: true,
    mobilePresentationEnabled: true,
    mobileBreakpoint: 600,
    viewportWidth: 1024,
    context: SidebarPresentationContext.admin,
  ),
  _SidebarQuickPreset(
    title: 'Admin completo',
    expanded: true,
    groupMode: TrSidebarGroupMode.expandable,
    showProfile: true,
    showUtilities: true,
    utilityActive: true,
    assistantIsOpen: true,
    searchEnabled: true,
    mobilePresentationEnabled: true,
    mobileBreakpoint: 600,
    viewportWidth: 1024,
    context: SidebarPresentationContext.admin,
  ),
  _SidebarQuickPreset(
    title: 'Mobile autônomo',
    expanded: true,
    groupMode: TrSidebarGroupMode.expandable,
    showProfile: true,
    showUtilities: true,
    utilityActive: false,
    assistantIsOpen: false,
    searchEnabled: true,
    mobilePresentationEnabled: true,
    mobileBreakpoint: 600,
    viewportWidth: 390,
    context: SidebarPresentationContext.docs,
  ),
  _SidebarQuickPreset(
    title: 'Coexistência c/ TrAdminShell',
    expanded: true,
    groupMode: TrSidebarGroupMode.expandable,
    showProfile: true,
    showUtilities: true,
    utilityActive: false,
    assistantIsOpen: false,
    searchEnabled: true,
    mobilePresentationEnabled: false,
    mobileBreakpoint: 600,
    viewportWidth: 390,
    context: SidebarPresentationContext.admin,
  ),
];

// ── Atributos (somente props/modelos reais) ────────────────────────────

List<AttributeModel> _buildSidebarAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'expanded',
      type: 'bool',
      description:
          'TrSidebarController.initiallyExpanded: barra expandida '
          '(rótulos) ou recolhida (ícones + tooltip).',
      selectedValue: VariableOption(value: true),
      builders: _sidebarBuildersAll,
    ),
    AttributeModel.enumType(
      name: 'groupMode',
      description:
          'TrSidebarGroup.mode do primeiro grupo: expandable recolhe '
          'filhos; navigable navega para destinationId.',
      selectedValue: TrSidebarGroupMode.expandable,
      values: TrSidebarGroupMode.values,
      builders: _sidebarBuildersAll,
    ),
    AttributeModel(
      name: 'showProfile',
      type: 'bool',
      description:
          'profile != null: linha da conta com popup (lista padrão de '
          'itens quando profileMenuItems é null).',
      selectedValue: VariableOption(value: true),
      builders: _sidebarBuildersAll,
    ),
    AttributeModel(
      name: 'showUtilities',
      type: 'bool',
      description:
          'utilities não-vazia: “Pausar foco” e “Alertas” no rodapé '
          'desktop / topo mobile.',
      selectedValue: VariableOption(value: true),
      builders: _sidebarBuildersAll,
    ),
    AttributeModel(
      name: 'utilityActive',
      type: 'bool',
      description:
          'TrSidebarUtility.active de “Pausar foco” (exibe activeLabel '
          '“Pausa ativa”). Toque no utilitário para alternar.',
      selectedValue: VariableOption(value: false),
      builders: _sidebarBuildersAll,
    ),
    AttributeModel(
      name: 'assistantIsOpen',
      type: 'bool',
      description:
          'Estado confirmado pelo app: destaque do assistente só quando '
          'true.',
      selectedValue: VariableOption(value: false),
      builders: _sidebarBuildersAll,
    ),
    AttributeModel(
      name: 'searchEnabled',
      type: 'bool',
      description:
          'Exibe o gatilho de busca e permite a paleta (portal); false '
          'suprime ambos.',
      selectedValue: VariableOption(value: true),
      builders: _sidebarBuildersAll,
    ),
    AttributeModel(
      name: 'mobilePresentationEnabled',
      type: 'bool',
      description:
          'false = coexistência com TrAdminShell: nenhuma camada '
          'mobile é apresentada abaixo do breakpoint.',
      selectedValue: VariableOption(value: true),
      builders: _sidebarBuildersAll,
    ),
    AttributeModel.rangeDoubleInterval(
      name: 'mobileBreakpoint',
      description:
          'TrSidebar.mobileBreakpoint: largura abaixo da qual entra '
          'a apresentação mobile (padrão 600).',
      begin: 400,
      end: 1000,
      canBeNull: false,
      selectedValue: 600.0,
      builders: _sidebarBuildersAll,
    ),
    AttributeModel.rangeDoubleInterval(
      name: 'viewportWidth',
      description:
          'Largura simulada do preview via MediaQuery (moldura do '
          'storybook, não é prop): 390 exercita o mobile.',
      begin: 320,
      end: 1200,
      canBeNull: false,
      selectedValue: 1024.0,
      builders: _sidebarBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrSidebar].
class SidebarStorybookPage extends StatefulWidget {
  /// Cria uma [SidebarStorybookPage].
  const SidebarStorybookPage({super.key});

  @override
  Storybook<SidebarStorybookPage> createState() => _SidebarStorybookPageState();
}

class _SidebarStorybookPageState extends Storybook<SidebarStorybookPage>
    with TrStorybookThemeMixin<SidebarStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<SidebarPresentationContext> _presentationContext =
      ValueNotifier<SidebarPresentationContext>(
        SidebarPresentationContext.docs,
      );

  String _currentDestinationId = 'colors';
  bool _assistantIsOpen = false;
  bool _focusActive = false;
  bool _alertsActive = false;
  bool _lastUtilityKnob = false;
  bool _lastAssistantKnob = false;

  @override
  void initState() {
    super.initState();
    multipleThemeSettings = MultipleThemeSettings(
      selectableThemes: <ThemeSettings>[
        ThemeSettings(
          title: 'Trama UI (claro / escuro)',
          light: trStorybookFmTheme(TrTheme.light()),
          dark: trStorybookFmTheme(TrTheme.dark()),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _presentationContext.dispose();
    super.dispose();
  }

  T? _knob<T>(String name) => getWhereAttribut(name) as T?;

  bool _boolKnob(String name, bool fallback) => _knob<bool>(name) ?? fallback;

  double _numKnob(String name, double fallback) =>
      (_knob<num>(name) ?? fallback).toDouble();

  @override
  late final List<AttributeModel> attributes = _buildSidebarAttributes();

  @override
  String get title => 'TrSidebar';

  @override
  String get description =>
      'Apresentação autônoma: detecta a largura simulada e troca entre '
      'faixa desktop, barra inferior e gaveta mobile. Knobs reais: '
      'controller expandido, modo do grupo, perfil, utilitários, '
      'assistente, busca e breakpoint.';

  @override
  String get nameObjectInDisplay => 'TrSidebar';

  @override
  OnBuildExtraAttributesConfigCustom? get extraAttributesConfigCustom =>
      _buildExtraConfig;

  @override
  void onUpdateTheme(MultipleThemeSettings multipleThemeSettings) {
    setState(() {
      _previewTheme = null;
    });
  }

  void _setAttribute(String name, dynamic value) {
    final attr = attributes.firstWhere((item) => item.name == name);
    if (value is Enum) {
      attr.selectedValue = VariableOption(
        value: value,
        textInDisplay: '$value',
        textInSelectedOptions: value.name,
      );
    } else {
      attr.selectedValue = VariableOption(value: value);
    }
  }

  void _applyQuickPreset(_SidebarQuickPreset preset) {
    _setAttribute('expanded', preset.expanded);
    _setAttribute('groupMode', preset.groupMode);
    _setAttribute('showProfile', preset.showProfile);
    _setAttribute('showUtilities', preset.showUtilities);
    _setAttribute('utilityActive', preset.utilityActive);
    _setAttribute('assistantIsOpen', preset.assistantIsOpen);
    _setAttribute('searchEnabled', preset.searchEnabled);
    _setAttribute(
      'mobilePresentationEnabled',
      preset.mobilePresentationEnabled,
    );
    _setAttribute('mobileBreakpoint', preset.mobileBreakpoint);
    _setAttribute('viewportWidth', preset.viewportWidth);
    _assistantIsOpen = preset.assistantIsOpen;
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description:
          'Aplica combinações reais: recolhido, grupo navegável, admin '
          'completo, mobile autônomo e coexistência com TrAdminShell.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  /// Grupos do contexto; o knob de modo vale para o primeiro grupo
  /// (o segundo permanece expandable como contraste).
  List<TrSidebarGroup> _groupsFor(
    SidebarPresentationContext context,
    TrSidebarGroupMode groupMode,
  ) {
    if (context == SidebarPresentationContext.admin) {
      return <TrSidebarGroup>[
        TrSidebarGroup(
          id: 'visao',
          label: 'Visão geral',
          mode: groupMode,
          destinationId: groupMode == TrSidebarGroupMode.navigable
              ? 'dashboard'
              : null,
          children: const <TrSidebarItem>[
            TrSidebarItem(
              id: 'dashboard',
              label: 'Dashboard',
              icon: TrIcons.chartBar,
            ),
            TrSidebarItem(
              id: 'reports',
              label: 'Relatórios',
              icon: TrIcons.chartLine,
              badgeText: '3',
            ),
          ],
        ),
        const TrSidebarGroup(
          id: 'gestao',
          label: 'Gestão',
          children: <TrSidebarItem>[
            TrSidebarItem(
              id: 'customers',
              label: 'Clientes',
              icon: TrIcons.users,
            ),
            TrSidebarItem(
              id: 'billing',
              label: 'Faturamento',
              icon: TrIcons.currencyCircleDollar,
            ),
          ],
        ),
      ];
    }
    return <TrSidebarGroup>[
      TrSidebarGroup(
        id: 'fundamentos',
        label: 'Fundamentos',
        mode: groupMode,
        destinationId: groupMode == TrSidebarGroupMode.navigable
            ? 'colors'
            : null,
        children: const <TrSidebarItem>[
          TrSidebarItem(id: 'colors', label: 'Cores', icon: TrIcons.palette),
          TrSidebarItem(
            id: 'typography',
            label: 'Tipografia',
            icon: TrIcons.typography,
          ),
          TrSidebarItem(
            id: 'spacing',
            label: 'Espaçamento',
            icon: TrIcons.ruler,
          ),
        ],
      ),
      const TrSidebarGroup(
        id: 'componentes',
        label: 'Componentes',
        children: <TrSidebarItem>[
          TrSidebarItem(id: 'buttons', label: 'Botões', icon: TrIcons.button),
          TrSidebarItem(id: 'fields', label: 'Campos', icon: TrIcons.textField),
        ],
      ),
    ];
  }

  List<String> _primaryIdsFor(SidebarPresentationContext context) {
    return switch (context) {
      SidebarPresentationContext.admin => const <String>[
        'dashboard',
        'customers',
      ],
      _ => const <String>['colors', 'buttons'],
    };
  }

  Widget _buildStage(TrTheme ds, SidebarPresentationContext context) {
    final expanded = _boolKnob('expanded', true);
    final groupMode =
        _knob<TrSidebarGroupMode>('groupMode') ?? TrSidebarGroupMode.expandable;
    final showProfile = _boolKnob('showProfile', true);
    final showUtilities = _boolKnob('showUtilities', true);
    final utilityKnob = _boolKnob('utilityActive', false);
    final assistantKnob = _boolKnob('assistantIsOpen', false);
    final searchEnabled = _boolKnob('searchEnabled', true);
    final presentationEnabled = _boolKnob('mobilePresentationEnabled', true);
    final breakpoint = _numKnob('mobileBreakpoint', 600);
    final viewportWidth = _numKnob('viewportWidth', 1024);

    // O knob inicializa o utilitário; depois, tocar nele alterna o estado.
    if (utilityKnob != _lastUtilityKnob) {
      _lastUtilityKnob = utilityKnob;
      _focusActive = utilityKnob;
    }
    if (assistantKnob != _lastAssistantKnob) {
      _lastAssistantKnob = assistantKnob;
      _assistantIsOpen = assistantKnob;
    }

    final groups = _groupsFor(context, groupMode);
    final allIds = <String>{
      for (final group in groups)
        for (final item in group.children) item.id,
    };
    final effectiveDestination = allIds.contains(_currentDestinationId)
        ? _currentDestinationId
        : groups.first.children.first.id;
    final isAdmin = context == SidebarPresentationContext.admin;
    final belowBreakpoint = viewportWidth < breakpoint;
    final statusText = !belowBreakpoint
        ? 'Destino: $effectiveDestination'
        : presentationEnabled
        ? 'Mobile autônomo — barra inferior via portal na base da janela; '
              '“Abrir menu” abre a gaveta.'
        : 'Coexistência: mobilePresentationEnabled=false — nenhuma '
              'camada mobile (quem apresenta é o TrAdminShell).';

    return StorybookSurfaceCard(
      child: _SidebarPreview(
        expandedKnob: expanded,
        viewportWidth: viewportWidth,
        viewportHeight: 844,
        header: isAdmin
            ? Text('Trama Admin', style: ds.typography.titleSmall)
            : null,
        groups: groups,
        currentDestinationId: effectiveDestination,
        onDestinationSelected: (id) {
          setState(() => _currentDestinationId = id);
        },
        searchEnabled: searchEnabled,
        assistantIsOpen: _assistantIsOpen,
        onAssistantToggle: () =>
            setState(() => _assistantIsOpen = !_assistantIsOpen),
        utilities: showUtilities
            ? <TrSidebarUtility>[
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
              ]
            : const <TrSidebarUtility>[],
        onUtilityPressed: (id) {
          setState(() {
            if (id == 'focus') {
              _focusActive = !_focusActive;
            }
            if (id == 'alerts') {
              _alertsActive = !_alertsActive;
            }
          });
        },
        profile: showProfile
            ? TrSidebarUserProfile(
                name: 'Ana Costa',
                subtitle: isAdmin ? 'admin@trama.dev' : null,
                badgeText: isAdmin ? 'Admin' : null,
              )
            : null,
        primaryDestinationIds: _primaryIdsFor(context),
        mobileBreakpoint: breakpoint,
        mobilePresentationEnabled: presentationEnabled,
        statusText: statusText,
        statusStyle: ds.typography.bodyMedium.copyWith(
          color: ds.colors.onSurfaceVariant,
        ),
        contentColor: ds.colors.background,
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<SidebarPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: SidebarPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      maxWidth: 640,
      builder: (context, scenario) =>
          _buildStage(TrTheme.of(context), scenario),
    );
  }
}

/// Preview que possui o [TrSidebarController]: o knob `expanded` vira
/// `initiallyExpanded` na criação e `setExpanded` nas trocas, sem
/// recriar a sidebar a cada interação (paleta, seleção, utilitários).
class _SidebarPreview extends StatefulWidget {
  const _SidebarPreview({
    required this.expandedKnob,
    required this.viewportWidth,
    required this.viewportHeight,
    required this.header,
    required this.groups,
    required this.currentDestinationId,
    required this.onDestinationSelected,
    required this.searchEnabled,
    required this.assistantIsOpen,
    required this.onAssistantToggle,
    required this.utilities,
    required this.onUtilityPressed,
    required this.profile,
    required this.primaryDestinationIds,
    required this.mobileBreakpoint,
    required this.mobilePresentationEnabled,
    required this.statusText,
    required this.statusStyle,
    required this.contentColor,
  });

  final bool expandedKnob;
  final double viewportWidth;
  final double viewportHeight;
  final Widget? header;
  final List<TrSidebarGroup> groups;
  final String currentDestinationId;
  final ValueChanged<String> onDestinationSelected;
  final bool searchEnabled;
  final bool assistantIsOpen;
  final VoidCallback? onAssistantToggle;
  final List<TrSidebarUtility> utilities;
  final ValueChanged<String> onUtilityPressed;
  final TrSidebarUserProfile? profile;
  final List<String> primaryDestinationIds;
  final double mobileBreakpoint;
  final bool mobilePresentationEnabled;
  final String statusText;
  final TextStyle statusStyle;
  final Color contentColor;

  @override
  State<_SidebarPreview> createState() => _SidebarPreviewState();
}

class _SidebarPreviewState extends State<_SidebarPreview> {
  late final TrSidebarController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TrSidebarController(
      initiallyExpanded: widget.expandedKnob,
      expandedGroups: <String>{
        for (final group in widget.groups)
          if (group.initiallyExpanded) group.id,
      },
    );
  }

  static String _groupsSignature(List<TrSidebarGroup> groups) =>
      groups.map((g) => '${g.id}:${g.mode.name}:${g.destinationId}').join('|');

  @override
  void didUpdateWidget(covariant _SidebarPreview oldWidget) {
    super.didUpdateWidget(oldWidget);
    final expandedChanged = widget.expandedKnob != oldWidget.expandedKnob;
    // Assinatura, não identidade: o pai recria a lista a cada build e
    // comparar listas re-expandiria grupos que o usuário recolheu.
    final groupsChanged =
        _groupsSignature(widget.groups) != _groupsSignature(oldWidget.groups);
    if (!expandedChanged && !groupsChanged) {
      return;
    }
    // Notificar o controller fora do build: quem ouve é o TrSidebar.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      if (expandedChanged) {
        _controller.setExpanded(widget.expandedKnob);
      }
      for (final group in widget.groups) {
        if (group.initiallyExpanded && !_controller.isGroupExpanded(group.id)) {
          _controller.setGroupExpanded(group.id, true);
        }
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context)
          .copyWith(size: Size(widget.viewportWidth, widget.viewportHeight)),
      child: TrSidebarShortcuts(
        controller: _controller,
        onAssistantToggle: widget.onAssistantToggle,
        child: SizedBox(
          height: 380,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              TrSidebar(
                controller: _controller,
                header: widget.header,
                groups: widget.groups,
                currentDestinationId: widget.currentDestinationId,
                onDestinationSelected: widget.onDestinationSelected,
                searchEnabled: widget.searchEnabled,
                assistantIsOpen: widget.assistantIsOpen,
                onAssistantToggle: widget.onAssistantToggle,
                utilities: widget.utilities,
                onUtilityPressed: widget.onUtilityPressed,
                profile: widget.profile,
                primaryDestinationIds: widget.primaryDestinationIds,
                mobileBreakpoint: widget.mobileBreakpoint,
                mobilePresentationEnabled: widget.mobilePresentationEnabled,
              ),
              Expanded(
                child: Container(
                  alignment: Alignment.center,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: widget.contentColor),
                  child: Text(
                    widget.statusText,
                    textAlign: TextAlign.center,
                    style: widget.statusStyle,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
