import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _gridBuildersAll = <String>[''];

/// Número de colunas disponíveis para a grade.
enum PagedGridColumnCount {
  two(label: '2 colunas', count: 2),
  three(label: '3 colunas', count: 3),
  four(label: '4 colunas', count: 4);

  const PagedGridColumnCount({required this.label, required this.count});

  final String label;
  final int count;
}

/// Contextos reais de apresentação do [TrPagedGridView] no preview.
enum PagedGridViewPresentationContext {
  catalog(
    label: 'Catálogo',
    caption: 'Grade de produtos com paginação incremental.',
  ),
  search(
    label: 'Busca',
    caption: 'Resultados de busca em grade compacta.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Grade sobre superfície neutra para inspeção.',
  );

  const PagedGridViewPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _PagedGridViewQuickPreset {
  const _PagedGridViewQuickPreset({
    required this.title,
    required this.columns,
    required this.hasMore,
    required this.showLoadingOverlay,
    required this.context,
  });

  final String title;
  final PagedGridColumnCount columns;
  final bool hasMore;
  final bool showLoadingOverlay;
  final PagedGridViewPresentationContext context;
}

const _quickPresets = <_PagedGridViewQuickPreset>[
  _PagedGridViewQuickPreset(
    title: 'Catálogo 2 col.',
    columns: PagedGridColumnCount.two,
    hasMore: true,
    showLoadingOverlay: true,
    context: PagedGridViewPresentationContext.catalog,
  ),
  _PagedGridViewQuickPreset(
    title: 'Busca 3 col.',
    columns: PagedGridColumnCount.three,
    hasMore: false,
    showLoadingOverlay: true,
    context: PagedGridViewPresentationContext.search,
  ),
  _PagedGridViewQuickPreset(
    title: 'Compacta 4 col.',
    columns: PagedGridColumnCount.four,
    hasMore: false,
    showLoadingOverlay: false,
    context: PagedGridViewPresentationContext.standalone,
  ),
];

List<AttributeModel> _buildPagedGridViewAttributes() {
  return <AttributeModel>[
    AttributeModel.enumType(
      name: 'columns',
      description: 'Número de colunas da grade.',
      selectedValue: PagedGridColumnCount.two,
      values: PagedGridColumnCount.values,
      builders: _gridBuildersAll,
    ),
    AttributeModel(
      name: 'hasMore',
      type: 'bool',
      description: 'Habilita o carregamento incremental.',
      selectedValue: VariableOption(value: true),
      builders: _gridBuildersAll,
    ),
    AttributeModel(
      name: 'showLoadingOverlay',
      type: 'bool',
      description: 'Exibe esqueletos durante o carregamento.',
      selectedValue: VariableOption(value: true),
      builders: _gridBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrPagedGridView].
class PagedGridViewStorybookPage extends StatefulWidget {
  /// Cria uma [PagedGridViewStorybookPage].
  const PagedGridViewStorybookPage({super.key});

  @override
  Storybook<PagedGridViewStorybookPage> createState() =>
      _PagedGridViewStorybookPageState();
}

class _PagedGridViewStorybookPageState
    extends Storybook<PagedGridViewStorybookPage>
    with TrStorybookThemeMixin<PagedGridViewStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<PagedGridViewPresentationContext> _presentationContext =
      ValueNotifier<PagedGridViewPresentationContext>(
        PagedGridViewPresentationContext.catalog,
      );

  static const List<String> _products = <String>[
    'Fone X2',
    'Camiseta',
    'Tênis Pro',
    'Mochila',
    'Relógio',
    'Óculos',
    'Boné',
    'Cinto',
  ];

  @override
  void initState() {
    super.initState();
    multipleThemeSettings = MultipleThemeSettings(
      selectableThemes: <ThemeSettings>[
        ThemeSettings(
          title: 'Trama UI (claro / escuro)',
          light: TrTheme.light(),
          dark: TrTheme.dark(),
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
  late final List<AttributeModel> attributes = _buildPagedGridViewAttributes();

  @override
  String get title => 'TrPagedGridView';

  @override
  String get description =>
      'Grade alinhada com carregamento incremental. Ajuste as colunas e o '
      'comportamento de carregamento.';

  @override
  String get nameObjectInDisplay => 'TrPagedGridView';

  @override
  OnBuildExtraAttributesConfigCustom? get extraAttributesConfigCustom =>
      _buildExtraConfig;

  @override
  void onUpdateTheme(MultipleThemeSettings multipleThemeSettings) {
    setState(() {
      _previewTheme = multipleThemeSettings.selectedThemes.currentTheme();
    });
  }

  void _setAttribute(String name, dynamic value) {
    final attr = attributes.firstWhere((item) => item.name == name);
    if (value is Enum) {
      attr.selectedValue = VariableOption(
        value: value,
        textInDisplay: '$value',
        textInSelectedOptions: value.name,
      );
    } else {
      attr.selectedValue = VariableOption(value: value);
    }
  }

  void _applyQuickPreset(_PagedGridViewQuickPreset preset) {
    _setAttribute('columns', preset.columns);
    _setAttribute('hasMore', preset.hasMore);
    _setAttribute('showLoadingOverlay', preset.showLoadingOverlay);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica densidades e comportamentos reais de grade.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  Future<void> _loadMore(TrPaginationLoadRequest request) async {}

  Widget _tile(BuildContext context, int index) {
    final ds = TrTheme.of(context);
    return Container(
      padding: EdgeInsets.all(ds.spacing.sm),
      decoration: BoxDecoration(
        color: ds.colors.surface,
        borderRadius: ds.borderRadius.sm,
        border: Border.all(color: ds.colors.outlineVariant),
      ),
      alignment: Alignment.center,
      child: Text(
        _products[index % _products.length],
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: ds.typography.bodySmall.copyWith(color: ds.colors.onSurface),
      ),
    );
  }

  Widget _buildStage(TrTheme ds, PagedGridViewPresentationContext context) {
    final columns =
        _knob<PagedGridColumnCount>('columns') ?? PagedGridColumnCount.two;
    final hasMore = _knob<bool>('hasMore') ?? true;
    final showLoadingOverlay = _knob<bool>('showLoadingOverlay') ?? true;

    return StorybookSurfaceCard(
      child: SizedBox(
        height: 360,
        child: TrPagedGridView(
          itemCount: 8,
          perPage: 8,
          hasMore: hasMore,
          crossAxisCount: columns.count,
          showLoadingOverlay: showLoadingOverlay,
          mainAxisSpacing: ds.spacing.sm,
          crossAxisSpacing: ds.spacing.sm,
          onLoadMore: _loadMore,
          itemBuilder: _tile,
        ),
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<PagedGridViewPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: PagedGridViewPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      maxWidth: 520,
      builder: (context, scenario) => _buildStage(TrTheme.of(context), scenario),
    );
  }
}
