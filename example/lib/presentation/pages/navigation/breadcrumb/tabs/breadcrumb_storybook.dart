import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _breadcrumbBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrBreadcrumb`.
final class BreadcrumbStorybook extends ComponentStorybookTab<TrBreadcrumb> {
  /// Cria uma [BreadcrumbStorybook].
  const BreadcrumbStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrBreadcrumb>> get contexts => [
    DocumentationStorybookContext<TrBreadcrumb>(
      id: 'page_header',
      label: 'Topo de Página',
      caption: 'Trilha acima do título principal da tela.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              component,
              SizedBox(height: ds.spacing.xs),
              Text(
                'Fatura #4821',
                style: ds.typography.titleMedium.copyWith(
                  color: ds.colors.onSurface,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        );
      },
    ),
    DocumentationStorybookContext<TrBreadcrumb>(
      id: 'toolbar',
      label: 'Barra de Ferramentas',
      caption: 'Navegação compacta em barra superior.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Container(
            padding: EdgeInsets.all(ds.spacing.sm),
            decoration: BoxDecoration(
              color: ds.colors.surfaceVariant,
              borderRadius: ds.borderRadius.sm,
            ),
            child: component,
          ),
        );
      },
    ),
    DocumentationStorybookContext<TrBreadcrumb>(
      id: 'compact_width',
      label: 'Largura Compacta',
      caption: 'Verifica quebra de linha via Wrap em telas estreitas.',
      contextBuilder: (context, component) {
        return StorybookSurfaceCard(
          child: SizedBox(width: 240, child: component),
        );
      },
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Trilha padrão',
      description: '3 níveis com separador chevron.',
    ),
    DocumentationStorybookScenario(
      name: 'Com popover recolhido',
      description: 'Níveis intermediários agrupados em "...".',
    ),
    DocumentationStorybookScenario(
      name: 'Separador "/"',
      description: 'Separador textual customizado.',
    ),
    DocumentationStorybookScenario(
      name: 'Isolado',
      description: 'Inspeção direta do componente.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrBreadcrumb> spec,
  ) {
    return _BreadcrumbStorybookView(spec: spec);
  }
}

class _BreadcrumbStorybookView extends StatefulWidget {
  const _BreadcrumbStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrBreadcrumb> spec;

  @override
  Storybook<_BreadcrumbStorybookView> createState() =>
      _BreadcrumbStorybookViewState();
}

class _BreadcrumbStorybookViewState extends Storybook<_BreadcrumbStorybookView>
    with TrStorybookThemeMixin<_BreadcrumbStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrBreadcrumb>>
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
      name: 'collapsed',
      type: 'bool',
      description: 'Agrupa itens intermediários em TrBreadcrumbItem.collapsed.',
      selectedValue: VariableOption(value: false),
      builders: _breadcrumbBuildersAll,
    ),
    AttributeModel(
      name: 'slashDivider',
      type: 'bool',
      description: 'Usa "/" como separador em vez do chevron padrão.',
      selectedValue: VariableOption(value: false),
      builders: _breadcrumbBuildersAll,
    ),
  ];

  @override
  String get title => 'TrBreadcrumb';

  @override
  String get description =>
      'Trilha hierárquica de navegação com separador customizável e popover.';

  @override
  String get nameObjectInDisplay => 'TrBreadcrumb';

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
        _setAttribute('collapsed', false);
        _setAttribute('slashDivider', false);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('collapsed', true);
        _setAttribute('slashDivider', false);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('collapsed', false);
        _setAttribute('slashDivider', true);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('collapsed', false);
        _setAttribute('slashDivider', false);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrBreadcrumb.',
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
    final collapsed = _knob<bool>('collapsed') ?? false;
    final slashDivider = _knob<bool>('slashDivider') ?? false;

    return StorybookPreviewScaffold<
      DocumentationStorybookContext<TrBreadcrumb>
    >(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final items = collapsed
            ? <TrBreadcrumbItem>[
                TrBreadcrumbItem(child: const Text('Início'), onPress: () {}),
                TrBreadcrumbItem.collapsed(
                  items: [
                    TrBreadcrumbItem(
                      child: const Text('Financeiro'),
                      onPress: () {},
                    ),
                    TrBreadcrumbItem(
                      child: const Text('Faturas'),
                      onPress: () {},
                    ),
                  ],
                ),
                const TrBreadcrumbItem(
                  child: Text('Fatura #4821'),
                  current: true,
                ),
              ]
            : <TrBreadcrumbItem>[
                TrBreadcrumbItem(child: const Text('Início'), onPress: () {}),
                TrBreadcrumbItem(
                  child: const Text('Financeiro'),
                  onPress: () {},
                ),
                const TrBreadcrumbItem(
                  child: Text('Fatura #4821'),
                  current: true,
                ),
              ];

        final component = TrBreadcrumb(
          divider: slashDivider ? const Text('/') : null,
          children: items,
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
