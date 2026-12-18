import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _sidebarBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrSidebar`.
final class SidebarStorybook extends ComponentStorybookTab<TrSidebar> {
  /// Cria uma [SidebarStorybook].
  const SidebarStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrSidebar>> get contexts => [
    DocumentationStorybookContext<TrSidebar>(
      id: 'desktop_shell',
      label: 'Shell Desktop',
      caption: 'Barra lateral ao lado da área principal.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Container(
            height: 340,
            decoration: BoxDecoration(
              border: Border.all(color: ds.colors.outlineVariant),
              borderRadius: ds.borderRadius.md,
            ),
            clipBehavior: Clip.antiAlias,
            child: Row(
              children: [
                component,
                Expanded(
                  child: Container(
                    color: ds.colors.surfaceVariant,
                    alignment: Alignment.center,
                    child: Text(
                      'Área de conteúdo',
                      style: ds.typography.bodySmall.copyWith(
                        color: ds.colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ),
    DocumentationStorybookContext<TrSidebar>(
      id: 'admin_panel',
      label: 'Painel Admin',
      caption: 'Altura maior para múltiplos grupos.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Container(
            height: 380,
            decoration: BoxDecoration(
              border: Border.all(color: ds.colors.outlineVariant),
              borderRadius: ds.borderRadius.md,
            ),
            clipBehavior: Clip.antiAlias,
            child: Row(
              children: [
                component,
                Expanded(
                  child: Container(
                    color: ds.colors.surface,
                    alignment: Alignment.center,
                    child: Text(
                      'Painel administrativo',
                      style: ds.typography.bodySmall.copyWith(
                        color: ds.colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ),
    DocumentationStorybookContext<TrSidebar>(
      id: 'compact_card',
      label: 'Contêiner Compacto',
      caption: 'Sidebar em altura reduzida com rolagem interna.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Container(
            height: 260,
            decoration: BoxDecoration(
              border: Border.all(color: ds.colors.outlineVariant),
              borderRadius: ds.borderRadius.md,
            ),
            clipBehavior: Clip.antiAlias,
            child: component,
          ),
        );
      },
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Padrão expandida',
      description: 'Grupos abertos com botão de recolher.',
    ),
    DocumentationStorybookScenario(
      name: 'Com perfil e CTA',
      description: 'Inclui ação principal e perfil no rodapé.',
    ),
    DocumentationStorybookScenario(
      name: 'Sem busca',
      description: 'Versão enxuta apenas com grupos.',
    ),
    DocumentationStorybookScenario(
      name: 'Isolado',
      description: 'Inspeção direta do componente.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrSidebar> spec,
  ) {
    return _SidebarStorybookView(spec: spec);
  }
}

class _SidebarStorybookView extends StatefulWidget {
  const _SidebarStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrSidebar> spec;

  @override
  Storybook<_SidebarStorybookView> createState() =>
      _SidebarStorybookViewState();
}

class _SidebarStorybookViewState extends Storybook<_SidebarStorybookView>
    with TrStorybookThemeMixin<_SidebarStorybookView> {
  ThemeData? _previewTheme;
  String _activeId = 'dashboard';

  late final ValueNotifier<DocumentationStorybookContext<TrSidebar>>
  _presentationContext = ValueNotifier(widget.spec.contexts.first);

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
  late final List<AttributeModel> attributes = <AttributeModel>[
    AttributeModel(
      name: 'showCollapseButton',
      type: 'bool',
      description: 'Exibe o botão de recolher/expandir no topo.',
      selectedValue: VariableOption(value: true),
      builders: _sidebarBuildersAll,
    ),
    AttributeModel(
      name: 'showProfile',
      type: 'bool',
      description: 'Exibe o perfil do usuário no rodapé.',
      selectedValue: VariableOption(value: true),
      builders: _sidebarBuildersAll,
    ),
    AttributeModel(
      name: 'showCta',
      type: 'bool',
      description: 'Exibe ação principal destacada (primaryAction).',
      selectedValue: VariableOption(value: false),
      builders: _sidebarBuildersAll,
    ),
  ];

  @override
  String get title => 'TrSidebar';

  @override
  String get description =>
      'Barra lateral de navegação responsiva com grupos recolhíveis e perfil.';

  @override
  String get nameObjectInDisplay => 'TrSidebar';

  @override
  OnBuildExtraAttributesConfigCustom? get extraAttributesConfigCustom =>
      _buildExtraConfig;

  @override
  void onUpdateTheme(MultipleThemeSettings multipleThemeSettings) {
    setState(() => _previewTheme = null);
  }

  void _setAttribute(String name, dynamic value) {
    final attr = attributes.firstWhere((item) => item.name == name);
    attr.selectedValue = VariableOption(value: value);
  }

  void _applyScenario(int index) {
    switch (index) {
      case 0:
        _setAttribute('showCollapseButton', true);
        _setAttribute('showProfile', false);
        _setAttribute('showCta', false);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('showCollapseButton', true);
        _setAttribute('showProfile', true);
        _setAttribute('showCta', true);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('showCollapseButton', false);
        _setAttribute('showProfile', false);
        _setAttribute('showCta', false);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('showCollapseButton', true);
        _setAttribute('showProfile', true);
        _setAttribute('showCta', false);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrSidebar.',
      presets: <StorybookQuickPreset>[
        for (var i = 0; i < widget.spec.scenarios.length; i++)
          StorybookQuickPreset(
            label: widget.spec.scenarios[i].name,
            onTap: () => _applyScenario(i),
          ),
      ],
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    final showCollapseButton = _knob<bool>('showCollapseButton') ?? true;
    final showProfile = _knob<bool>('showProfile') ?? true;
    final showCta = _knob<bool>('showCta') ?? false;

    return StorybookPreviewScaffold<DocumentationStorybookContext<TrSidebar>>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = TrSidebar(
          groups: const [
            TrSidebarGroup(
              id: 'principal',
              label: 'Principal',
              children: [
                TrSidebarItem(
                  id: 'dashboard',
                  label: 'Dashboard',
                  icon: TrIcons.home,
                ),
                TrSidebarItem(
                  id: 'orders',
                  label: 'Pedidos',
                  icon: TrIcons.fileText,
                  badgeText: '12',
                ),
                TrSidebarItem(
                  id: 'clients',
                  label: 'Clientes',
                  icon: TrIcons.user,
                ),
              ],
            ),
          ],
          currentDestinationId: _activeId,
          onDestinationSelected: (id) => setState(() => _activeId = id),
          showCollapseButton: showCollapseButton,
          mobilePresentationEnabled: false,
          searchEnabled: false,
          primaryAction: showCta
              ? TrSidebarAction(
                  label: 'Novo Pedido',
                  icon: TrIcons.plus,
                  onPressed: () {},
                )
              : null,
          profile: showProfile
              ? const TrSidebarUserProfile(
                  name: 'Ana Silva',
                  subtitle: 'Operações',
                )
              : null,
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
