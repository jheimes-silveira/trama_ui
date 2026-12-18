import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _skeletonBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrSkeleton`.
final class SkeletonStorybook extends ComponentStorybookTab<TrSkeleton> {
  /// Cria uma [SkeletonStorybook].
  const SkeletonStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrSkeleton>> get contexts => [
    DocumentationStorybookContext<TrSkeleton>(
      id: 'orders',
      label: 'Lista de Pedidos',
      caption: 'Card de pedido em carregamento dentro da listagem.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
    DocumentationStorybookContext<TrSkeleton>(
      id: 'dashboard',
      label: 'Painel de Métricas',
      caption: 'Cartão de indicador aguardando resposta da API.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
    DocumentationStorybookContext<TrSkeleton>(
      id: 'profile',
      label: 'Cabeçalho de Cliente',
      caption: 'Resumo de dados cadastrais em carregamento.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Carregando (padrão)',
      description: 'enabled: true com duração de 1400ms.',
    ),
    DocumentationStorybookScenario(
      name: 'Carregado (off)',
      description: 'enabled: false exibindo o conteúdo real.',
    ),
    DocumentationStorybookScenario(
      name: 'Shimmer rápido',
      description: 'enabled: true com duração de 900ms.',
    ),
    DocumentationStorybookScenario(
      name: 'Shimmer lento',
      description: 'enabled: true com duração de 2200ms.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrSkeleton> spec,
  ) {
    return _SkeletonStorybookView(spec: spec);
  }
}

class _SkeletonStorybookView extends StatefulWidget {
  const _SkeletonStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrSkeleton> spec;

  @override
  Storybook<_SkeletonStorybookView> createState() =>
      _SkeletonStorybookViewState();
}

class _SkeletonStorybookViewState extends Storybook<_SkeletonStorybookView>
    with TrStorybookThemeMixin<_SkeletonStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrSkeleton>>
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
      name: 'enabled',
      type: 'bool',
      description: 'Ativa ou desativa o efeito shimmer.',
      selectedValue: VariableOption(value: true),
      builders: _skeletonBuildersAll,
    ),
    AttributeModel(
      name: 'durationMs',
      type: 'int',
      description: 'Duração do ciclo shimmer em milissegundos.',
      selectedValue: VariableOption(value: 1400),
      builders: _skeletonBuildersAll,
    ),
  ];

  @override
  String get title => 'TrSkeleton';

  @override
  String get description =>
      'Efeito nativo de skeleton/shimmer para estados de carregamento.';

  @override
  String get nameObjectInDisplay => 'TrSkeleton';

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
        _setAttribute('enabled', true);
        _setAttribute('durationMs', 1400);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('enabled', false);
        _setAttribute('durationMs', 1400);
        _presentationContext.value = widget.spec.contexts[2];
      case 2:
        _setAttribute('enabled', true);
        _setAttribute('durationMs', 900);
        _presentationContext.value = widget.spec.contexts[1];
      default:
        _setAttribute('enabled', true);
        _setAttribute('durationMs', 2200);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrSkeleton.',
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
    final enabled = _knob<bool>('enabled') ?? true;
    final durationMs = (_knob<int>('durationMs') ?? 1400).clamp(400, 4000);

    return StorybookPreviewScaffold<DocumentationStorybookContext<TrSkeleton>>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final ds = TrTheme.of(context);
        final component = TrSkeleton(
          enabled: enabled,
          duration: Duration(milliseconds: durationMs),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: ds.colors.surfaceContainerHighest,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: ds.spacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Pedido #4821 — Ana Paula Silva',
                      style: ds.typography.titleSmall.copyWith(
                        color: ds.colors.onSurface,
                      ),
                    ),
                    SizedBox(height: ds.spacing.xxs),
                    Text(
                      'R\$ 1.240,00 • Em processamento',
                      style: ds.typography.bodySmall.copyWith(
                        color: ds.colors.onSurfaceVariant,
                      ),
                    ),
                  ],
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
