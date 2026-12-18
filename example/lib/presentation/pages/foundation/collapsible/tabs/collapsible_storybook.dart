import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _collapsibleBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrCollapsible`.
final class CollapsibleStorybook extends ComponentStorybookTab<TrCollapsible> {
  /// Cria uma [CollapsibleStorybook].
  const CollapsibleStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrCollapsible>> get contexts => [
    DocumentationStorybookContext<TrCollapsible>(
      id: 'invoice',
      label: 'Resumo de Fatura',
      caption: 'Seção de detalhamento de cobrança em um card financeiro.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
    DocumentationStorybookContext<TrCollapsible>(
      id: 'sidebar',
      label: 'Painel de Filtros',
      caption: 'Área de filtros que expande ao lado de uma listagem.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
    DocumentationStorybookContext<TrCollapsible>(
      id: 'faq',
      label: 'Central de Ajuda',
      caption: 'Resposta expansível sob uma pergunta frequente.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Expandido vertical',
      description: 'Estado padrão totalmente aberto no eixo vertical.',
    ),
    DocumentationStorybookScenario(
      name: 'Recolhido vertical',
      description: 'Estado totalmente recolhido (value: 0.0).',
    ),
    DocumentationStorybookScenario(
      name: 'Expandido horizontal',
      description: 'Painel aberto no eixo horizontal.',
    ),
    DocumentationStorybookScenario(
      name: 'Isolado',
      description: 'Inspeção direta do componente.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrCollapsible> spec,
  ) {
    return _CollapsibleStorybookView(spec: spec);
  }
}

class _CollapsibleStorybookView extends StatefulWidget {
  const _CollapsibleStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrCollapsible> spec;

  @override
  Storybook<_CollapsibleStorybookView> createState() =>
      _CollapsibleStorybookViewState();
}

class _CollapsibleStorybookViewState
    extends Storybook<_CollapsibleStorybookView>
    with TrStorybookThemeMixin<_CollapsibleStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrCollapsible>>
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
      name: 'expanded',
      type: 'bool',
      description: 'Alterna value entre 1.0 (expandido) e 0.0 (recolhido).',
      selectedValue: VariableOption(value: true),
      builders: _collapsibleBuildersAll,
    ),
    AttributeModel(
      name: 'horizontal',
      type: 'bool',
      description:
          'Alterna entre Axis.vertical (false) e Axis.horizontal (true).',
      selectedValue: VariableOption(value: false),
      builders: _collapsibleBuildersAll,
    ),
  ];

  @override
  String get title => 'TrCollapsible';

  @override
  String get description =>
      'Primitiva de animação para expandir e recolher conteúdo entre 0.0 e 1.0.';

  @override
  String get nameObjectInDisplay => 'TrCollapsible';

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
        _setAttribute('expanded', true);
        _setAttribute('horizontal', false);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('expanded', false);
        _setAttribute('horizontal', false);
        _presentationContext.value = widget.spec.contexts[2];
      case 2:
        _setAttribute('expanded', true);
        _setAttribute('horizontal', true);
        _presentationContext.value = widget.spec.contexts[1];
      default:
        _setAttribute('expanded', true);
        _setAttribute('horizontal', false);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrCollapsible.',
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
    final expanded = _knob<bool>('expanded') ?? true;
    final horizontal = _knob<bool>('horizontal') ?? false;
    final axis = horizontal ? Axis.horizontal : Axis.vertical;

    return StorybookPreviewScaffold<
      DocumentationStorybookContext<TrCollapsible>
    >(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final ds = TrTheme.of(context);
        final component = TrCollapsible(
          value: expanded ? 1.0 : 0.0,
          axis: axis,
          child: Container(
            width: horizontal ? 200 : double.infinity,
            padding: EdgeInsets.all(ds.spacing.sm),
            decoration: BoxDecoration(
              color: ds.colors.surface,
              borderRadius: ds.borderRadius.sm,
              border: Border.all(color: ds.colors.outlineVariant),
            ),
            child: Text(
              'Conteúdo animado pelo TrCollapsible',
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
