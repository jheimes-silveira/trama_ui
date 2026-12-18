import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _tabsBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrTabs`.
final class TabsStorybook extends ComponentStorybookTab<TrTabs> {
  /// Cria uma [TabsStorybook].
  const TabsStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrTabs>> get contexts => [
    DocumentationStorybookContext<TrTabs>(
      id: 'detail_card',
      label: 'Cartão de Detalhe',
      caption: 'Abas organizando seções de um cadastro.',
      contextBuilder: (context, component) {
        return StorybookSurfaceCard(child: component);
      },
    ),
    DocumentationStorybookContext<TrTabs>(
      id: 'modal_width',
      label: 'Largura de Modal',
      caption: 'Visualização em largura média (440px).',
      contextBuilder: (context, component) {
        return StorybookSurfaceCard(
          child: Center(child: SizedBox(width: 440, child: component)),
        );
      },
    ),
    DocumentationStorybookContext<TrTabs>(
      id: 'compact_mobile',
      label: 'Largura Mobile',
      caption: 'Visualização compacta (320px).',
      contextBuilder: (context, component) {
        return StorybookSurfaceCard(
          child: Center(child: SizedBox(width: 320, child: component)),
        );
      },
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Padrão (Aba 1)',
      description: '3 abas habilitadas iniciando na primeira.',
    ),
    DocumentationStorybookScenario(
      name: 'Segunda aba ativa',
      description: 'Inicia com a aba Métricas selecionada.',
    ),
    DocumentationStorybookScenario(
      name: 'Com aba desabilitada',
      description: 'Terceira aba bloqueada para interação.',
    ),
    DocumentationStorybookScenario(
      name: 'Isolado',
      description: 'Inspeção direta do componente.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrTabs> spec,
  ) {
    return _TabsStorybookView(spec: spec);
  }
}

class _TabsStorybookView extends StatefulWidget {
  const _TabsStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrTabs> spec;

  @override
  Storybook<_TabsStorybookView> createState() => _TabsStorybookViewState();
}

class _TabsStorybookViewState extends Storybook<_TabsStorybookView>
    with TrStorybookThemeMixin<_TabsStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrTabs>>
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
      name: 'initialIndex',
      type: 'int',
      description: 'Índice da aba ativa (0 a 2).',
      selectedValue: VariableOption(value: 0),
      builders: _tabsBuildersAll,
    ),
    AttributeModel(
      name: 'disableThird',
      type: 'bool',
      description: 'Desabilita a terceira aba.',
      selectedValue: VariableOption(value: false),
      builders: _tabsBuildersAll,
    ),
  ];

  @override
  String get title => 'TrTabs';

  @override
  String get description =>
      'Contêiner de navegação por abas com indicador animado e teclado.';

  @override
  String get nameObjectInDisplay => 'TrTabs';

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
        _setAttribute('initialIndex', 0);
        _setAttribute('disableThird', false);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('initialIndex', 1);
        _setAttribute('disableThird', false);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('initialIndex', 0);
        _setAttribute('disableThird', true);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('initialIndex', 0);
        _setAttribute('disableThird', false);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrTabs.',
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
    final disableThird = _knob<bool>('disableThird') ?? false;
    final rawIndex = _knob<int>('initialIndex') ?? 0;
    final activeIndex = rawIndex.clamp(0, disableThird ? 1 : 2);

    return StorybookPreviewScaffold<DocumentationStorybookContext<TrTabs>>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final ds = TrTheme.of(context);
        Widget panel(String text) => Container(
          width: double.infinity,
          padding: EdgeInsets.all(ds.spacing.md),
          decoration: BoxDecoration(
            color: ds.colors.surface,
            borderRadius: ds.borderRadius.sm,
            border: Border.all(color: ds.colors.outlineVariant),
          ),
          child: Text(
            text,
            style: ds.typography.bodySmall.copyWith(color: ds.colors.onSurface),
          ),
        );

        final component = TrTabs(
          key: ValueKey<String>('$activeIndex-$disableThird'),
          initialIndex: activeIndex,
          onChange: (i) {
            _setAttribute('initialIndex', i);
            onUpdateAttributes(attributes);
            setState(() {});
          },
          children: [
            TrTabEntry(
              label: const Text('Resumo'),
              child: panel('Indicadores principais da conta.'),
            ),
            TrTabEntry(
              label: const Text('Métricas'),
              child: panel('Evolução mensal de conversões.'),
            ),
            TrTabEntry(
              label: const Text('Avançado'),
              enabled: !disableThird,
              child: panel('Chaves de API e webhooks.'),
            ),
          ],
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
