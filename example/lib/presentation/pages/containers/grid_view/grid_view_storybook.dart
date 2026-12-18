import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';

const _gridViewBuildersAll = <String>[''];

/// Presets de padding interno para o [TrGridView].
enum GridViewPaddingPreset { none, compact, comfortable, spacious }

/// Modo de layout da grade no Storybook.
enum GridViewLayoutPreset { rows, masonry }

/// Contextos reais de apresentação do [TrGridView] no preview interativo.
enum GridViewPresentationContext {
  productCatalog(
    label: 'Catálogo',
    caption: 'Vitrine de produtos com cards de altura alinhada automaticamente por linha.',
  ),
  categoryShortcuts(
    label: 'Atalhos',
    caption:
        'Grade de categorias e ações rápidas com ícones em telas iniciais.',
  ),
  kpiDashboard(
    label: 'KPIs',
    caption: 'Painel de indicadores financeiros e métricas operacionais lado a lado.',
  ),
  standalone(
    label: 'Isolado',
    caption:
        'Visualização focada da grade sobre superfície neutra para inspeção.',
  );

  const GridViewPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _GridViewQuickPreset {
  const _GridViewQuickPreset({
    required this.title,
    required this.crossAxisCount,
    required this.itemCount,
    required this.crossAxisSpacing,
    required this.mainAxisSpacing,
    required this.paddingPreset,
    required this.reverse,
    this.layoutPreset = GridViewLayoutPreset.rows,
    this.rowFit = TrGridRowFit.stretch,
    this.spanFeatured = false,
    required this.context,
  });

  final String title;
  final int crossAxisCount;
  final int itemCount;
  final double crossAxisSpacing;
  final double mainAxisSpacing;
  final GridViewPaddingPreset paddingPreset;
  final bool reverse;
  final GridViewLayoutPreset layoutPreset;
  final TrGridRowFit rowFit;
  final bool spanFeatured;
  final GridViewPresentationContext context;
}

const _quickPresets = <_GridViewQuickPreset>[
  _GridViewQuickPreset(
    title: 'Catálogo 2 col',
    crossAxisCount: 2,
    itemCount: 4,
    crossAxisSpacing: 12,
    mainAxisSpacing: 12,
    paddingPreset: GridViewPaddingPreset.none,
    reverse: false,
    context: GridViewPresentationContext.productCatalog,
  ),
  _GridViewQuickPreset(
    title: 'Atalhos 3 col',
    crossAxisCount: 3,
    itemCount: 6,
    crossAxisSpacing: 8,
    mainAxisSpacing: 8,
    paddingPreset: GridViewPaddingPreset.compact,
    reverse: false,
    context: GridViewPresentationContext.categoryShortcuts,
  ),
  _GridViewQuickPreset(
    title: 'KPIs amplos',
    crossAxisCount: 2,
    itemCount: 4,
    crossAxisSpacing: 16,
    mainAxisSpacing: 16,
    paddingPreset: GridViewPaddingPreset.comfortable,
    reverse: false,
    context: GridViewPresentationContext.kpiDashboard,
  ),
  _GridViewQuickPreset(
    title: 'Compacta 4 col',
    crossAxisCount: 4,
    itemCount: 8,
    crossAxisSpacing: 4,
    mainAxisSpacing: 4,
    paddingPreset: GridViewPaddingPreset.none,
    reverse: false,
    context: GridViewPresentationContext.standalone,
  ),
  _GridViewQuickPreset(
    title: 'Masonry 2 col',
    crossAxisCount: 2,
    itemCount: 6,
    crossAxisSpacing: 12,
    mainAxisSpacing: 12,
    paddingPreset: GridViewPaddingPreset.none,
    reverse: false,
    layoutPreset: GridViewLayoutPreset.masonry,
    context: GridViewPresentationContext.productCatalog,
  ),
  _GridViewQuickPreset(
    title: 'Destaque span 2',
    crossAxisCount: 2,
    itemCount: 5,
    crossAxisSpacing: 12,
    mainAxisSpacing: 12,
    paddingPreset: GridViewPaddingPreset.none,
    reverse: false,
    rowFit: TrGridRowFit.stretch,
    spanFeatured: true,
    context: GridViewPresentationContext.productCatalog,
  ),
  _GridViewQuickPreset(
    title: 'Ordem reversa',
    crossAxisCount: 3,
    itemCount: 6,
    crossAxisSpacing: 12,
    mainAxisSpacing: 12,
    paddingPreset: GridViewPaddingPreset.compact,
    reverse: true,
    context: GridViewPresentationContext.standalone,
  ),
];

List<AttributeModel> _buildGridViewAttributes() {
  return <AttributeModel>[
    AttributeModel.rangeIntInterval(
      name: 'crossAxisCount',
      description: 'Número de colunas da grade.',
      begin: 1,
      end: 4,
      selectedValue: 2,
      builders: _gridViewBuildersAll,
    ),
    AttributeModel.rangeIntInterval(
      name: 'itemCount',
      description: 'Quantidade total de itens renderizados.',
      begin: 2,
      end: 12,
      selectedValue: 6,
      builders: _gridViewBuildersAll,
    ),
    AttributeModel.rangeDoubleInterval(
      name: 'crossAxisSpacing',
      description: 'Espaçamento horizontal entre colunas (px).',
      begin: 0,
      end: 24,
      selectedValue: 12.0,
      builders: _gridViewBuildersAll,
    ),
    AttributeModel.rangeDoubleInterval(
      name: 'mainAxisSpacing',
      description: 'Espaçamento vertical entre linhas (px).',
      begin: 0,
      end: 24,
      selectedValue: 12.0,
      builders: _gridViewBuildersAll,
    ),
    AttributeModel.enumType(
      name: 'paddingPreset',
      description: 'Preenchimento interno aplicado ao redor da grade.',
      selectedValue: GridViewPaddingPreset.none,
      values: GridViewPaddingPreset.values,
      builders: _gridViewBuildersAll,
    ),
    AttributeModel.enumType(
      name: 'layout',
      description: 'Layout da grade: linhas alinhadas (rows) ou masonry.',
      selectedValue: GridViewLayoutPreset.rows,
      values: GridViewLayoutPreset.values,
      builders: _gridViewBuildersAll,
    ),
    AttributeModel.enumType(
      name: 'rowFit',
      description: 'Encaixe de tiles menores no modo rows (TrGridRowFit).',
      selectedValue: TrGridRowFit.stretch,
      values: TrGridRowFit.values,
      builders: _gridViewBuildersAll,
    ),
    AttributeModel(
      name: 'spanFeatured',
      type: 'bool',
      description: 'Primeiro item ocupa 2 colunas via columnSpan.',
      selectedValue: VariableOption(value: false),
      variableOptions: <VariableOption>[
        VariableOption(value: false),
        VariableOption(value: true),
      ],
      builders: _gridViewBuildersAll,
    ),
    AttributeModel(
      name: 'reverse',
      type: 'bool',
      description: 'Inverte a ordem das linhas no eixo principal.',
      selectedValue: VariableOption(value: false),
      variableOptions: <VariableOption>[
        VariableOption(value: false),
        VariableOption(value: true),
      ],
      builders: _gridViewBuildersAll,
    ),
  ];
}

@immutable
class _GridViewStorybookPayload {
  const _GridViewStorybookPayload({
    required this.lightTheme,
    required this.darkTheme,
    required this.attributes,
  });

  final ThemeData lightTheme;
  final ThemeData darkTheme;
  final List<AttributeModel> attributes;
}

({ThemeData lightTheme, ThemeData darkTheme})? _cachedThemes;
Future<({ThemeData lightTheme, ThemeData darkTheme})>? _inFlightThemesLoad;

({ThemeData lightTheme, ThemeData darkTheme}) _prepareThemes(void _) {
  return (lightTheme: TrTheme.light(), darkTheme: TrTheme.dark());
}

Future<_GridViewStorybookPayload> _loadPayload() async {
  final cached = _cachedThemes;
  if (cached != null) {
    return _GridViewStorybookPayload(
      lightTheme: cached.lightTheme,
      darkTheme: cached.darkTheme,
      attributes: _buildGridViewAttributes(),
    );
  }

  final pending = _inFlightThemesLoad ??=
      compute<void, ({ThemeData lightTheme, ThemeData darkTheme})>(
        _prepareThemes,
        null,
      );

  try {
    final themes = await pending;
    _cachedThemes = themes;
    return _GridViewStorybookPayload(
      lightTheme: themes.lightTheme,
      darkTheme: themes.darkTheme,
      attributes: _buildGridViewAttributes(),
    );
  } finally {
    if (identical(_inFlightThemesLoad, pending)) {
      _inFlightThemesLoad = null;
    }
  }
}

/// Interactive Storybook page for [TrGridView].
class GridViewStorybookPage extends StatefulWidget {
  /// Creates a [GridViewStorybookPage].
  const GridViewStorybookPage({super.key});

  @override
  State<GridViewStorybookPage> createState() => _GridViewStorybookPageState();
}

class _GridViewStorybookPageState extends State<GridViewStorybookPage>
    with AutomaticKeepAliveClientMixin<GridViewStorybookPage> {
  _GridViewStorybookPayload? _payload;
  Object? _error;
  bool _isLoading = true;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      unawaited(_init());
    });
  }

  Future<void> _init() async {
    try {
      final payload = await _loadPayload();
      if (!mounted) return;
      setState(() {
        _payload = payload;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final ds = TrTheme.of(context);

    if (_isLoading) {
      return ColoredBox(
        color: ds.colors.background,
        child: const Center(child: CircularProgressIndicator()),
      );
    }

    if (_error != null || _payload == null) {
      return ColoredBox(
        color: ds.colors.background,
        child: Center(
          child: Text(
            'Não foi possível carregar o Storybook.',
            style: ds.typography.bodyMedium.copyWith(
              color: ds.colors.onSurface,
            ),
          ),
        ),
      );
    }

    return _GridViewStorybookContent(payload: _payload!);
  }
}

class _GridViewStorybookContent extends StatefulWidget {
  const _GridViewStorybookContent({required this.payload});

  final _GridViewStorybookPayload payload;

  @override
  Storybook<_GridViewStorybookContent> createState() =>
      _GridViewStorybookContentState();
}

class _GridViewStorybookContentState
    extends Storybook<_GridViewStorybookContent>
    with TrStorybookThemeMixin<_GridViewStorybookContent> {
  ThemeData? _previewTheme;

  final ValueNotifier<GridViewPresentationContext> _presentationContext =
      ValueNotifier<GridViewPresentationContext>(
        GridViewPresentationContext.productCatalog,
      );

  @override
  void initState() {
    super.initState();
    multipleThemeSettings = MultipleThemeSettings(
      selectableThemes: <ThemeSettings>[
        ThemeSettings(
          title: 'Trama UI (claro / escuro)',
          light: trStorybookFmTheme(widget.payload.lightTheme),
          dark: trStorybookFmTheme(widget.payload.darkTheme),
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
  late final List<AttributeModel> attributes = widget.payload.attributes;

  @override
  String get title => 'TrGridView';

  @override
  String get description =>
      'Grade dinâmica com linhas alinhadas ou masonry, colunas responsivas, columnSpan, paginação e salto para item.';

  @override
  String get nameObjectInDisplay => 'TrGridView';

  @override
  void onUpdateTheme(MultipleThemeSettings multipleTheme) {
    setState(() {
      _previewTheme = null;
    });
  }

  EdgeInsets? _resolvePadding(GridViewPaddingPreset preset) {
    return switch (preset) {
      GridViewPaddingPreset.none => null,
      GridViewPaddingPreset.compact => const EdgeInsets.all(8),
      GridViewPaddingPreset.comfortable => const EdgeInsets.all(16),
      GridViewPaddingPreset.spacious => const EdgeInsets.all(24),
    };
  }

  void _applyPreset(_GridViewQuickPreset preset) {
    for (final attr in attributes) {
      switch (attr.name) {
        case 'crossAxisCount':
          attr.selectedValue = VariableOption(value: preset.crossAxisCount);
        case 'itemCount':
          attr.selectedValue = VariableOption(value: preset.itemCount);
        case 'crossAxisSpacing':
          attr.selectedValue = VariableOption(value: preset.crossAxisSpacing);
        case 'mainAxisSpacing':
          attr.selectedValue = VariableOption(value: preset.mainAxisSpacing);
        case 'paddingPreset':
          attr.selectedValue = VariableOption(value: preset.paddingPreset);
        case 'layout':
          attr.selectedValue = VariableOption(value: preset.layoutPreset);
        case 'rowFit':
          attr.selectedValue = VariableOption(value: preset.rowFit);
        case 'spanFeatured':
          attr.selectedValue = VariableOption(value: preset.spanFeatured);
        case 'reverse':
          attr.selectedValue = VariableOption(value: preset.reverse);
      }
    }
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  @override
  Widget Function(BuildContext)? get extraAttributesConfigCustom => (context) {
    final ds = TrTheme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            'Cenários prontos',
            style: ds.typography.labelMedium.copyWith(
              color: ds.colors.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: _quickPresets.map((preset) {
              return InkWell(
                onTap: () => _applyPreset(preset),
                borderRadius: BorderRadius.circular(6),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: ds.colors.surface,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: ds.colors.outlineVariant),
                  ),
                  child: Text(
                    preset.title,
                    style: ds.typography.labelSmall.copyWith(
                      color: ds.colors.onSurface,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  };

  @override
  Widget buildComponentWidget(BuildContext context) {
    final effectiveTheme = _previewTheme ?? Theme.of(context);

    return Theme(
      data: effectiveTheme,
      child: Builder(
        builder: (themedContext) {
          final ds = TrTheme.of(themedContext);
          final crossAxisCount = (_knob<int>('crossAxisCount') ?? 2).clamp(
            1,
            4,
          );
          final itemCount = (_knob<int>('itemCount') ?? 6).clamp(1, 12);
          final crossAxisSpacing = _knob<double>('crossAxisSpacing') ?? 12.0;
          final mainAxisSpacing = _knob<double>('mainAxisSpacing') ?? 12.0;
          final paddingPreset =
              _knob<GridViewPaddingPreset>('paddingPreset') ??
              GridViewPaddingPreset.none;
          final layoutPreset =
              _knob<GridViewLayoutPreset>('layout') ??
              GridViewLayoutPreset.rows;
          final rowFit = _knob<TrGridRowFit>('rowFit') ?? TrGridRowFit.stretch;
          final spanFeatured = _knob<bool>('spanFeatured') ?? false;
          final reverse = _knob<bool>('reverse') ?? false;

          final resolvedLayout = layoutPreset == GridViewLayoutPreset.masonry
              ? const TrGridLayout.masonry()
              : TrGridLayout.rows(fit: rowFit);

          return Scaffold(
            backgroundColor: ds.colors.background,
            body: ValueListenableBuilder<GridViewPresentationContext>(
              valueListenable: _presentationContext,
              builder: (context, currentContext, _) {
                final gridWidget = TrGridView(
                  crossAxisCount: crossAxisCount,
                  layout: resolvedLayout,
                  columnSpan: spanFeatured ? (i) => i == 0 ? 2 : 1 : null,
                  itemCount: itemCount,
                  crossAxisSpacing: crossAxisSpacing,
                  mainAxisSpacing: mainAxisSpacing,
                  padding: _resolvePadding(paddingPreset),
                  reverse: reverse,
                  itemBuilder: (ctx, index) => _buildContextTile(
                    ds: ds,
                    presentationContext: currentContext,
                    index: index,
                  ),
                );

                return Center(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(ds.spacing.md),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 480),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          Wrap(
                            spacing: ds.spacing.xs,
                            runSpacing: ds.spacing.xs,
                            children: GridViewPresentationContext.values.map((
                              ctxOption,
                            ) {
                              final selected = ctxOption == currentContext;
                              return ChoiceChip(
                                label: Text(ctxOption.label),
                                selected: selected,
                                onSelected: (_) =>
                                    _presentationContext.value = ctxOption,
                              );
                            }).toList(),
                          ),
                          SizedBox(height: ds.spacing.xs),
                          Text(
                            currentContext.caption,
                            style: ds.typography.bodySmall.copyWith(
                              color: ds.colors.onSurfaceVariant,
                            ),
                          ),
                          SizedBox(height: ds.spacing.md),
                          Container(
                            padding: EdgeInsets.all(ds.spacing.sm),
                            decoration: BoxDecoration(
                              color: ds.colors.surface,
                              borderRadius: ds.borderRadius.md,
                              border: Border.all(
                                color: ds.colors.outlineVariant,
                              ),
                            ),
                            child: gridWidget,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildContextTile({
    required TrTheme ds,
    required GridViewPresentationContext presentationContext,
    required int index,
  }) {
    const productNames = <String>[
      'Cadeira Ergonômica',
      'Luminária LED',
      'Teclado Mecânico',
      'Suporte Notebook',
      'Mouse Sem Fio',
      'Hub USB-C',
    ];
    const productPrices = <String>[
      'R\$ 1.290',
      'R\$ 249',
      'R\$ 480',
      'R\$ 165',
      'R\$ 219',
      'R\$ 189',
    ];
    const shortcutLabels = <String>[
      'Pedidos',
      'Clientes',
      'Relatórios',
      'Financeiro',
      'Estoque',
      'Ajustes',
    ];
    const shortcutIcons = <TrIconData>[
      TrIcons.gridFour,
      TrIcons.users,
      TrIcons.fileText,
      TrIcons.palette,
      TrIcons.bookOpen,
      TrIcons.visibility,
    ];
    const kpiLabels = <String>[
      'Receita',
      'Pedidos',
      'Ticket Médio',
      'Conversão',
      'Retenção',
      'NPS',
    ];
    const kpiValues = <String>[
      'R\$ 84k',
      '1.284',
      'R\$ 65',
      '4,28%',
      '91%',
      '78',
    ];

    return switch (presentationContext) {
      GridViewPresentationContext.productCatalog => Container(
        padding: EdgeInsets.all(ds.spacing.sm),
        decoration: BoxDecoration(
          color: ds.colors.background,
          borderRadius: ds.borderRadius.sm,
          border: Border.all(color: ds.colors.outlineVariant),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              productNames[index % productNames.length],
              style: ds.typography.labelLarge.copyWith(
                color: ds.colors.onSurface,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: ds.spacing.xxs),
            Text(
              productPrices[index % productPrices.length],
              style: ds.typography.titleSmall.copyWith(
                color: ds.colors.primary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
      GridViewPresentationContext.categoryShortcuts => Container(
        padding: EdgeInsets.symmetric(
          horizontal: ds.spacing.xs,
          vertical: ds.spacing.sm,
        ),
        decoration: BoxDecoration(
          color: ds.colors.background,
          borderRadius: ds.borderRadius.sm,
          border: Border.all(color: ds.colors.outlineVariant),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            TrIcon(
              shortcutIcons[index % shortcutIcons.length],
              size: 20,
              color: ds.colors.primary,
            ),
            SizedBox(height: ds.spacing.xs),
            Text(
              shortcutLabels[index % shortcutLabels.length],
              style: ds.typography.labelSmall.copyWith(
                color: ds.colors.onSurface,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
      GridViewPresentationContext.kpiDashboard => Container(
        padding: EdgeInsets.all(ds.spacing.sm),
        decoration: BoxDecoration(
          color: ds.colors.background,
          borderRadius: ds.borderRadius.sm,
          border: Border.all(color: ds.colors.outlineVariant),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              kpiLabels[index % kpiLabels.length],
              style: ds.typography.bodySmall.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: ds.spacing.xxs),
            Text(
              kpiValues[index % kpiValues.length],
              style: ds.typography.titleSmall.copyWith(
                color: ds.colors.onSurface,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
      GridViewPresentationContext.standalone => Container(
        padding: EdgeInsets.all(ds.spacing.sm),
        decoration: BoxDecoration(
          color: ds.colors.background,
          borderRadius: ds.borderRadius.sm,
          border: Border.all(color: ds.colors.outlineVariant),
        ),
        child: Text(
          'Item ${index + 1}',
          style: ds.typography.labelMedium.copyWith(color: ds.colors.onSurface),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
        ),
      ),
    };
  }
}
