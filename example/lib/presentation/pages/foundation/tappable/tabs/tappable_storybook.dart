import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _tappableBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrTappable`.
final class TappableStorybook extends ComponentStorybookTab<TrTappable> {
  /// Cria uma [TappableStorybook].
  const TappableStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrTappable>> get contexts => [
    DocumentationStorybookContext<TrTappable>(
      id: 'workspace',
      label: 'Lista de Workspaces',
      caption: 'Item clicável para alternar entre organizações.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
    DocumentationStorybookContext<TrTappable>(
      id: 'shortcut',
      label: 'Atalho de Dashboard',
      caption: 'Card interativo com feedback de toque.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
    DocumentationStorybookContext<TrTappable>(
      id: 'settings',
      label: 'Item de Configuração',
      caption: 'Linha interativa em painel de preferências.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Padrão',
      description: 'Superfície habilitada sem bounce.',
    ),
    DocumentationStorybookScenario(
      name: 'Animado (bounce)',
      description: 'Feedback tátil de escala ao pressionar.',
    ),
    DocumentationStorybookScenario(
      name: 'Selecionado',
      description: 'Estado selected: true ativo.',
    ),
    DocumentationStorybookScenario(
      name: 'Desabilitado',
      description: 'Interação bloqueada (enabled: false).',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrTappable> spec,
  ) {
    return _TappableStorybookView(spec: spec);
  }
}

class _TappableStorybookView extends StatefulWidget {
  const _TappableStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrTappable> spec;

  @override
  Storybook<_TappableStorybookView> createState() =>
      _TappableStorybookViewState();
}

class _TappableStorybookViewState extends Storybook<_TappableStorybookView>
    with TrStorybookThemeMixin<_TappableStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrTappable>>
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
      name: 'bounce',
      type: 'bool',
      description: 'Ativa animação de escala ao pressionar.',
      selectedValue: VariableOption(value: false),
      builders: _tappableBuildersAll,
    ),
    AttributeModel(
      name: 'selected',
      type: 'bool',
      description: 'Marca o controle como selecionado.',
      selectedValue: VariableOption(value: false),
      builders: _tappableBuildersAll,
    ),
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Controla se o TrTappable aceita interações.',
      selectedValue: VariableOption(value: true),
      builders: _tappableBuildersAll,
    ),
  ];

  @override
  String get title => 'TrTappable';

  @override
  String get description =>
      'Superfície interativa primitiva com foco, semântica e bounce opcional.';

  @override
  String get nameObjectInDisplay => 'TrTappable';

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
        _setAttribute('bounce', false);
        _setAttribute('selected', false);
        _setAttribute('enabled', true);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('bounce', true);
        _setAttribute('selected', false);
        _setAttribute('enabled', true);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('bounce', false);
        _setAttribute('selected', true);
        _setAttribute('enabled', true);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('bounce', false);
        _setAttribute('selected', false);
        _setAttribute('enabled', false);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrTappable.',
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
    final bounce = _knob<bool>('bounce') ?? false;
    final selected = _knob<bool>('selected') ?? false;
    final enabled = _knob<bool>('enabled') ?? true;

    return StorybookPreviewScaffold<DocumentationStorybookContext<TrTappable>>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final ds = TrTheme.of(context);
        final component = TrTappable(
          bounce: bounce,
          selected: selected,
          enabled: enabled,
          onPress: () {},
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(ds.spacing.sm),
            decoration: BoxDecoration(
              borderRadius: ds.borderRadius.sm,
              border: Border.all(
                color: selected ? ds.colors.primary : ds.colors.outlineVariant,
              ),
            ),
            child: Text(
              selected
                  ? 'Item selecionado'
                  : (enabled ? 'Item interativo' : 'Item desabilitado'),
              style: ds.typography.labelMedium.copyWith(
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
