import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _scaffoldBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrScaffold`.
final class ScaffoldStorybook extends ComponentStorybookTab<TrScaffold> {
  /// Cria uma [ScaffoldStorybook].
  const ScaffoldStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrScaffold>> get contexts => [
    DocumentationStorybookContext<TrScaffold>(
      id: 'dashboard',
      label: 'Dashboard',
      caption: 'Painel administrativo com navegação e cabeçalho.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Container(
            height: 220,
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
    DocumentationStorybookContext<TrScaffold>(
      id: 'checkout',
      label: 'Checkout',
      caption: 'Tela de finalização com cabeçalho e rodapé de resumo.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Container(
            height: 220,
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
    DocumentationStorybookContext<TrScaffold>(
      id: 'mobile',
      label: 'App Mobile',
      caption: 'Layout compacto de tela móvel.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Container(
            height: 220,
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
      name: 'Completo',
      description: 'Header, sidebar e footer ativos.',
    ),
    DocumentationStorybookScenario(
      name: 'Header + Footer',
      description: 'Fluxo focado sem sidebar.',
    ),
    DocumentationStorybookScenario(
      name: 'Com childPad',
      description: 'Conteúdo com margens horizontais do tema.',
    ),
    DocumentationStorybookScenario(
      name: 'Mínimo',
      description: 'Apenas área principal.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrScaffold> spec,
  ) {
    return _ScaffoldStorybookView(spec: spec);
  }
}

class _ScaffoldStorybookView extends StatefulWidget {
  const _ScaffoldStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrScaffold> spec;

  @override
  Storybook<_ScaffoldStorybookView> createState() =>
      _ScaffoldStorybookViewState();
}

class _ScaffoldStorybookViewState extends Storybook<_ScaffoldStorybookView>
    with TrStorybookThemeMixin<_ScaffoldStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrScaffold>>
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
      name: 'showHeader',
      type: 'bool',
      description: 'Exibe o slot header acima do conteúdo.',
      selectedValue: VariableOption(value: true),
      builders: _scaffoldBuildersAll,
    ),
    AttributeModel(
      name: 'showSidebar',
      type: 'bool',
      description: 'Exibe o slot sidebar à esquerda.',
      selectedValue: VariableOption(value: false),
      builders: _scaffoldBuildersAll,
    ),
    AttributeModel(
      name: 'showFooter',
      type: 'bool',
      description: 'Exibe o slot footer abaixo do conteúdo.',
      selectedValue: VariableOption(value: true),
      builders: _scaffoldBuildersAll,
    ),
    AttributeModel(
      name: 'childPad',
      type: 'bool',
      description: 'Aplica TrScaffoldStyle.childPadding ao conteúdo.',
      selectedValue: VariableOption(value: true),
      builders: _scaffoldBuildersAll,
    ),
  ];

  @override
  String get title => 'TrScaffold';

  @override
  String get description =>
      'Scaffold estrutural com slots header, sidebar, footer e childPad.';

  @override
  String get nameObjectInDisplay => 'TrScaffold';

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
        _setAttribute('showHeader', true);
        _setAttribute('showSidebar', true);
        _setAttribute('showFooter', true);
        _setAttribute('childPad', true);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('showHeader', true);
        _setAttribute('showSidebar', false);
        _setAttribute('showFooter', true);
        _setAttribute('childPad', true);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('showHeader', true);
        _setAttribute('showSidebar', false);
        _setAttribute('showFooter', false);
        _setAttribute('childPad', true);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('showHeader', false);
        _setAttribute('showSidebar', false);
        _setAttribute('showFooter', false);
        _setAttribute('childPad', false);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrScaffold.',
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
    final showHeader = _knob<bool>('showHeader') ?? true;
    final showSidebar = _knob<bool>('showSidebar') ?? false;
    final showFooter = _knob<bool>('showFooter') ?? true;
    final childPad = _knob<bool>('childPad') ?? true;

    return StorybookPreviewScaffold<DocumentationStorybookContext<TrScaffold>>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final ds = TrTheme.of(context);
        final component = TrScaffold(
          header: showHeader
              ? Container(
                  padding: EdgeInsets.all(ds.spacing.sm),
                  color: ds.colors.surface,
                  child: Text(
                    'Cabeçalho',
                    style: ds.typography.labelLarge.copyWith(
                      color: ds.colors.onSurface,
                    ),
                  ),
                )
              : null,
          sidebar: showSidebar
              ? SizedBox(
                  width: 80,
                  child: Center(
                    child: Text(
                      'Menu',
                      style: ds.typography.labelMedium.copyWith(
                        color: ds.colors.onSurface,
                      ),
                    ),
                  ),
                )
              : null,
          footer: showFooter
              ? Container(
                  padding: EdgeInsets.all(ds.spacing.sm),
                  color: ds.colors.surface,
                  child: Text(
                    'Rodapé',
                    style: ds.typography.labelMedium.copyWith(
                      color: ds.colors.onSurfaceVariant,
                    ),
                  ),
                )
              : null,
          childPad: childPad,
          child: Center(
            child: Text(
              'Conteúdo principal',
              style: ds.typography.bodySmall.copyWith(
                color: ds.colors.onSurface,
              ),
            ),
          ),
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
