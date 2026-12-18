import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _focusedOutlineBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrFocusedOutline`.
final class FocusedOutlineStorybook
    extends ComponentStorybookTab<TrFocusedOutline> {
  /// Cria uma [FocusedOutlineStorybook].
  const FocusedOutlineStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrFocusedOutline>> get contexts => [
    DocumentationStorybookContext<TrFocusedOutline>(
      id: 'toolbar',
      label: 'Barra de Ações',
      caption: 'Botão de ação focado via teclado em uma barra superior.',
      contextBuilder: (context, component) => StorybookSurfaceCard(
        child: Center(
          child: Padding(padding: const EdgeInsets.all(8), child: component),
        ),
      ),
    ),
    DocumentationStorybookContext<TrFocusedOutline>(
      id: 'card',
      label: 'Card Selecionável',
      caption: 'Foco aplicado a um card de seleção de plano.',
      contextBuilder: (context, component) => StorybookSurfaceCard(
        child: Center(
          child: Padding(padding: const EdgeInsets.all(8), child: component),
        ),
      ),
    ),
    DocumentationStorybookContext<TrFocusedOutline>(
      id: 'filter',
      label: 'Chip de Filtro',
      caption: 'Foco visível em um filtro interativo de listagem.',
      contextBuilder: (context, component) => StorybookSurfaceCard(
        child: Center(
          child: Padding(padding: const EdgeInsets.all(8), child: component),
        ),
      ),
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Focado padrão',
      description: 'Anel ativo com largura 2px e spacing 2px.',
    ),
    DocumentationStorybookScenario(
      name: 'Sem foco',
      description: 'Estado de repouso sem anel visível.',
    ),
    DocumentationStorybookScenario(
      name: 'Spacing amplo',
      description: 'Anel afastado 4px do controle.',
    ),
    DocumentationStorybookScenario(
      name: 'Isolado',
      description: 'Inspeção direta do componente.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrFocusedOutline> spec,
  ) {
    return _FocusedOutlineStorybookView(spec: spec);
  }
}

class _FocusedOutlineStorybookView extends StatefulWidget {
  const _FocusedOutlineStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrFocusedOutline> spec;

  @override
  Storybook<_FocusedOutlineStorybookView> createState() =>
      _FocusedOutlineStorybookViewState();
}

class _FocusedOutlineStorybookViewState
    extends Storybook<_FocusedOutlineStorybookView>
    with TrStorybookThemeMixin<_FocusedOutlineStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrFocusedOutline>>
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
      name: 'focused',
      type: 'bool',
      description: 'Define se o anel de foco está visível.',
      selectedValue: VariableOption(value: true),
      builders: _focusedOutlineBuildersAll,
    ),
    AttributeModel(
      name: 'spacing',
      type: 'double',
      description: 'Espaçamento externo entre o filho e o anel.',
      selectedValue: VariableOption(value: 2.0),
      builders: _focusedOutlineBuildersAll,
    ),
  ];

  @override
  String get title => 'TrFocusedOutline';

  @override
  String get description =>
      'Anel de contorno de foco acessível sem deslocamento de layout.';

  @override
  String get nameObjectInDisplay => 'TrFocusedOutline';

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
        _setAttribute('focused', true);
        _setAttribute('spacing', 2.0);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('focused', false);
        _setAttribute('spacing', 2.0);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('focused', true);
        _setAttribute('spacing', 4.0);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('focused', true);
        _setAttribute('spacing', 2.0);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrFocusedOutline.',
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
    final focused = _knob<bool>('focused') ?? true;
    final spacing = _knob<double>('spacing') ?? 2.0;

    return StorybookPreviewScaffold<
      DocumentationStorybookContext<TrFocusedOutline>
    >(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final ds = TrTheme.of(context);
        final component = TrFocusedOutline(
          focused: focused,
          style: TrFocusedOutlineStyle.inherit(ds).copyWith(spacing: spacing),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: ds.spacing.md,
              vertical: ds.spacing.xs,
            ),
            decoration: BoxDecoration(
              color: ds.colors.surface,
              borderRadius: ds.borderRadius.sm,
              border: Border.all(color: ds.colors.outlineVariant),
            ),
            child: Text(
              'Controle focado',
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
