import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _resizableBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrResizable`.
final class ResizableStorybook extends ComponentStorybookTab<TrResizable> {
  /// Cria uma [ResizableStorybook].
  const ResizableStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrResizable>> get contexts => [
    DocumentationStorybookContext<TrResizable>(
      id: 'inbox',
      label: 'Caixa de Entrada',
      caption: 'Lista de mensagens ao lado da área de leitura.',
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
    DocumentationStorybookContext<TrResizable>(
      id: 'ide',
      label: 'Editor + Console',
      caption: 'Área de código combinada com painel de saída.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Container(
            height: 200,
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
    DocumentationStorybookContext<TrResizable>(
      id: 'analytics',
      label: 'Painel Analítico',
      caption: 'Gráfico principal acompanhado por tabela de detalhes.',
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
      name: 'Horizontal 40/60',
      description: 'Divisão lado a lado padrão.',
    ),
    DocumentationStorybookScenario(
      name: 'Vertical 60/40',
      description: 'Divisão empilhada verticalmente.',
    ),
    DocumentationStorybookScenario(
      name: 'Mínimo 100px',
      description: 'Proteção de largura mínima nos painéis.',
    ),
    DocumentationStorybookScenario(
      name: 'Isolado',
      description: 'Inspeção direta do componente.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrResizable> spec,
  ) {
    return _ResizableStorybookView(spec: spec);
  }
}

class _ResizableStorybookView extends StatefulWidget {
  const _ResizableStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrResizable> spec;

  @override
  Storybook<_ResizableStorybookView> createState() =>
      _ResizableStorybookViewState();
}

class _ResizableStorybookViewState extends Storybook<_ResizableStorybookView>
    with TrStorybookThemeMixin<_ResizableStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrResizable>>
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
      name: 'vertical',
      type: 'bool',
      description:
          'Alterna entre Axis.horizontal (false) e Axis.vertical (true).',
      selectedValue: VariableOption(value: false),
      builders: _resizableBuildersAll,
    ),
    AttributeModel(
      name: 'minExtent',
      type: 'double',
      description: 'Extensão mínima padrão de cada painel em pixels.',
      selectedValue: VariableOption(value: 64.0),
      builders: _resizableBuildersAll,
    ),
  ];

  @override
  String get title => 'TrResizable';

  @override
  String get description =>
      'Contêiner multipainel com alças arrastáveis e redimensionamento por teclado.';

  @override
  String get nameObjectInDisplay => 'TrResizable';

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
        _setAttribute('vertical', false);
        _setAttribute('minExtent', 64.0);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('vertical', true);
        _setAttribute('minExtent', 56.0);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('vertical', false);
        _setAttribute('minExtent', 100.0);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('vertical', false);
        _setAttribute('minExtent', 64.0);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrResizable.',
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
    final vertical = _knob<bool>('vertical') ?? false;
    final minExtent = _knob<double>('minExtent') ?? 64.0;
    final axis = vertical ? Axis.vertical : Axis.horizontal;

    return StorybookPreviewScaffold<DocumentationStorybookContext<TrResizable>>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final ds = TrTheme.of(context);
        final component = TrResizable(
          key: ValueKey<Axis>(axis),
          axis: axis,
          initialRatios: const [0.4, 0.6],
          minExtent: minExtent,
          children: [
            Container(
              color: ds.colors.surface,
              alignment: Alignment.center,
              child: Text(
                'Painel A',
                style: ds.typography.labelMedium.copyWith(
                  color: ds.colors.onSurface,
                ),
              ),
            ),
            Container(
              color: ds.colors.surface,
              alignment: Alignment.center,
              child: Text(
                'Painel B',
                style: ds.typography.labelMedium.copyWith(
                  color: ds.colors.onSurface,
                ),
              ),
            ),
          ],
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
