import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _refreshIndicatorBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrRefreshIndicator`.
final class RefreshIndicatorStorybook
    extends ComponentStorybookTab<TrRefreshIndicator> {
  /// Cria uma [RefreshIndicatorStorybook].
  const RefreshIndicatorStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrRefreshIndicator>> get contexts => [
    DocumentationStorybookContext<TrRefreshIndicator>(
      id: 'orders_feed',
      label: 'Lista de Pedidos',
      caption: 'Atualização de status em lista vertical.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Container(
            height: 180,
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
    DocumentationStorybookContext<TrRefreshIndicator>(
      id: 'notifications',
      label: 'Notificações',
      caption: 'Caixa de avisos com pull-to-refresh.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Container(
            height: 180,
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
    DocumentationStorybookContext<TrRefreshIndicator>(
      id: 'statement',
      label: 'Extrato',
      caption: 'Movimentações recentes com edgeOffset.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Container(
            height: 180,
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
      name: 'Padrão (onEdge)',
      description: 'displacement 40, edgeOffset 0 e triggerMode.onEdge.',
    ),
    DocumentationStorybookScenario(
      name: 'Qualquer posição',
      description: 'triggerMode.anywhere para disparo imediato.',
    ),
    DocumentationStorybookScenario(
      name: 'Com edgeOffset 24',
      description: 'Deslocamento superior para conviver com barra fixa.',
    ),
    DocumentationStorybookScenario(
      name: 'Displacement compacto',
      description: 'displacement 24 para resposta visual mais curta.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrRefreshIndicator> spec,
  ) {
    return _RefreshIndicatorStorybookView(spec: spec);
  }
}

class _RefreshIndicatorStorybookView extends StatefulWidget {
  const _RefreshIndicatorStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrRefreshIndicator> spec;

  @override
  Storybook<_RefreshIndicatorStorybookView> createState() =>
      _RefreshIndicatorStorybookViewState();
}

class _RefreshIndicatorStorybookViewState
    extends Storybook<_RefreshIndicatorStorybookView>
    with TrStorybookThemeMixin<_RefreshIndicatorStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrRefreshIndicator>>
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
      name: 'anywhere',
      type: 'bool',
      description:
          'Alterna entre RefreshIndicatorTriggerMode.onEdge e .anywhere.',
      selectedValue: VariableOption(value: false),
      builders: _refreshIndicatorBuildersAll,
    ),
    AttributeModel(
      name: 'displacement',
      type: 'double',
      description: 'Distância vertical percorrida pelo indicador.',
      selectedValue: VariableOption(value: 40.0),
      builders: _refreshIndicatorBuildersAll,
    ),
    AttributeModel(
      name: 'edgeOffset',
      type: 'double',
      description: 'Deslocamento inicial a partir do topo.',
      selectedValue: VariableOption(value: 0.0),
      builders: _refreshIndicatorBuildersAll,
    ),
  ];

  @override
  String get title => 'TrRefreshIndicator';

  @override
  String get description =>
      'Indicador nativo de pull-to-refresh estilizado com tokens do TrTheme.';

  @override
  String get nameObjectInDisplay => 'TrRefreshIndicator';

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
        _setAttribute('anywhere', false);
        _setAttribute('displacement', 40.0);
        _setAttribute('edgeOffset', 0.0);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('anywhere', true);
        _setAttribute('displacement', 40.0);
        _setAttribute('edgeOffset', 0.0);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('anywhere', false);
        _setAttribute('displacement', 40.0);
        _setAttribute('edgeOffset', 24.0);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('anywhere', false);
        _setAttribute('displacement', 24.0);
        _setAttribute('edgeOffset', 0.0);
        _presentationContext.value = widget.spec.contexts[0];
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrRefreshIndicator.',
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
    final anywhere = _knob<bool>('anywhere') ?? false;
    final displacement = _knob<double>('displacement') ?? 40.0;
    final edgeOffset = _knob<double>('edgeOffset') ?? 0.0;

    return StorybookPreviewScaffold<
      DocumentationStorybookContext<TrRefreshIndicator>
    >(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final ds = TrTheme.of(context);
        final component = TrRefreshIndicator(
          triggerMode: anywhere
              ? RefreshIndicatorTriggerMode.anywhere
              : RefreshIndicatorTriggerMode.onEdge,
          displacement: displacement,
          edgeOffset: edgeOffset,
          onRefresh: () async =>
              Future<void>.delayed(const Duration(milliseconds: 600)),
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.all(ds.spacing.sm),
            children: [
              TrCard(
                padding: EdgeInsets.all(ds.spacing.sm),
                child: Text(
                  'Puxe para baixo para atualizar os itens',
                  style: ds.typography.bodyMedium.copyWith(
                    color: ds.colors.onSurface,
                  ),
                ),
              ),
              SizedBox(height: ds.spacing.xs),
              TrCard(
                padding: EdgeInsets.all(ds.spacing.sm),
                child: Text(
                  'Item sincronizado com o servidor',
                  style: ds.typography.bodyMedium.copyWith(
                    color: ds.colors.onSurface,
                  ),
                ),
              ),
            ],
          ),
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
