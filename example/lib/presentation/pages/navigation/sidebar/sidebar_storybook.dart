import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _sidebarBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrSidebar] no preview.
enum SidebarPresentationContext {
  docs(
    label: 'Documentação',
    caption: 'Navegação de docs com grupos recolhíveis e item ativo.',
  ),
  admin(
    label: 'Admin',
    caption: 'Painel administrativo com cabeçalho e rodapé.',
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

class _SidebarQuickPreset {
  const _SidebarQuickPreset({
    required this.title,
    required this.expanded,
    required this.context,
  });

  final String title;
  final bool expanded;
  final SidebarPresentationContext context;
}

const _quickPresets = <_SidebarQuickPreset>[
  _SidebarQuickPreset(
    title: 'Expandida',
    expanded: true,
    context: SidebarPresentationContext.docs,
  ),
  _SidebarQuickPreset(
    title: 'Recolhida',
    expanded: false,
    context: SidebarPresentationContext.docs,
  ),
  _SidebarQuickPreset(
    title: 'Admin',
    expanded: true,
    context: SidebarPresentationContext.admin,
  ),
];

List<AttributeModel> _buildSidebarAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'expanded',
      type: 'bool',
      description: 'Inicia a barra expandida ou recolhida (ícones).',
      selectedValue: VariableOption(value: true),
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

  @override
  late final List<AttributeModel> attributes = _buildSidebarAttributes();

  @override
  String get title => 'TrSidebar';

  @override
  String get description =>
      'Barra lateral responsiva com grupos recolhíveis via TrCollapsible, '
      'cabeçalho/rodapé e TrSidebarController. Alterne contextos.';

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
    attr.selectedValue = VariableOption(value: value);
  }

  void _applyQuickPreset(_SidebarQuickPreset preset) {
    _setAttribute('expanded', preset.expanded);
    setState(() {});
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica estados expandido/recolhido e contextos reais.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  TrSidebarController _controllerFor(bool expanded) {
    return TrSidebarController(initiallyExpanded: expanded);
  }

  List<TrSidebarGroup> _groupsFor(SidebarPresentationContext context) {
    if (context == SidebarPresentationContext.admin) {
      return const <TrSidebarGroup>[
        TrSidebarGroup(
          id: 'visao',
          label: 'Visão geral',
          children: <TrSidebarItem>[
            TrSidebarItem(
              label: 'Dashboard',
              icon: TrIcons.chartBar,
              selected: true,
            ),
            TrSidebarItem(label: 'Relatórios', icon: TrIcons.chartLine),
          ],
        ),
        TrSidebarGroup(
          id: 'gestao',
          label: 'Gestão',
          children: <TrSidebarItem>[
            TrSidebarItem(label: 'Clientes', icon: TrIcons.users),
            TrSidebarItem(
              label: 'Faturamento',
              icon: TrIcons.currencyCircleDollar,
            ),
          ],
        ),
      ];
    }
    return const <TrSidebarGroup>[
      TrSidebarGroup(
        id: 'fundamentos',
        label: 'Fundamentos',
        children: <TrSidebarItem>[
          TrSidebarItem(label: 'Cores', icon: TrIcons.palette, selected: true),
          TrSidebarItem(label: 'Tipografia', icon: TrIcons.typography),
          TrSidebarItem(label: 'Espaçamento', icon: TrIcons.ruler),
        ],
      ),
      TrSidebarGroup(
        id: 'componentes',
        label: 'Componentes',
        children: <TrSidebarItem>[
          TrSidebarItem(label: 'Botões', icon: TrIcons.button),
          TrSidebarItem(label: 'Campos', icon: TrIcons.textField),
        ],
      ),
    ];
  }

  Widget _buildStage(TrTheme ds, SidebarPresentationContext context) {
    final expanded = _knob<bool>('expanded') ?? true;
    final showChrome = context == SidebarPresentationContext.admin;

    return StorybookSurfaceCard(
      child: SizedBox(
        height: 380,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            TrSidebar(
              key: ValueKey<String>('sidebar-${context.name}-$expanded'),
              controller: _controllerFor(expanded),
              header: showChrome
                  ? Text('Trama Admin', style: ds.typography.titleSmall)
                  : null,
              footer: showChrome
                  ? Row(
                      children: <Widget>[
                        const TrIcon(TrIcons.account, size: 18),
                        SizedBox(width: ds.spacing.sm),
                        Expanded(
                          child: Text(
                            'Ana Costa',
                            style: ds.typography.bodySmall,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    )
                  : null,
              groups: _groupsFor(context),
            ),
            Expanded(
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(color: ds.colors.background),
                child: Text(
                  'Área de conteúdo',
                  style: ds.typography.bodyMedium.copyWith(
                    color: ds.colors.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          ],
        ),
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
