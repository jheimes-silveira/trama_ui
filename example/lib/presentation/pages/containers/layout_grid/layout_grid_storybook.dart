import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';

/// Contextos reais de apresentação do [TrLayoutGrid] no preview interativo.
enum LayoutGridPresentationContext {
  kpiDashboard(
    label: 'Dashboard KPIs',
    caption:
        'Organiza cartões de métricas com altura alinhada e reflow responsivo.',
  ),
  pricingPlans(
    label: 'Planos',
    caption:
        'Compara planos lado a lado mantendo os botões de ação alinhados na base.',
  ),
  responsiveForm(
    label: 'Formulário',
    caption:
        'Distribui campos em múltiplas colunas no desktop e empilha no mobile.',
  ),
  standalone(
    label: 'Isolado',
    caption:
        'Visualização focada das células da grade para inspeção de colunas e gaps.',
  );

  const LayoutGridPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _LayoutGridQuickPreset {
  const _LayoutGridQuickPreset({
    required this.title,
    required this.minColumnWidth,
    required this.maxColumns,
    required this.columnGap,
    required this.rowGap,
    required this.itemCount,
    required this.context,
  });

  final String title;
  final double minColumnWidth;
  final int? maxColumns;
  final double? columnGap;
  final double? rowGap;
  final int itemCount;
  final LayoutGridPresentationContext context;
}

const _quickPresets = <_LayoutGridQuickPreset>[
  _LayoutGridQuickPreset(
    title: 'Dashboard KPIs',
    minColumnWidth: 160,
    maxColumns: 4,
    columnGap: 12,
    rowGap: 12,
    itemCount: 4,
    context: LayoutGridPresentationContext.kpiDashboard,
  ),
  _LayoutGridQuickPreset(
    title: 'Planos (3 col)',
    minColumnWidth: 170,
    maxColumns: 3,
    columnGap: 16,
    rowGap: 16,
    itemCount: 3,
    context: LayoutGridPresentationContext.pricingPlans,
  ),
  _LayoutGridQuickPreset(
    title: 'Formulário 2 col',
    minColumnWidth: 200,
    maxColumns: 2,
    columnGap: 16,
    rowGap: 12,
    itemCount: 4,
    context: LayoutGridPresentationContext.responsiveForm,
  ),
  _LayoutGridQuickPreset(
    title: 'Grade compacta',
    minColumnWidth: 130,
    maxColumns: null,
    columnGap: 8,
    rowGap: 8,
    itemCount: 6,
    context: LayoutGridPresentationContext.standalone,
  ),
  _LayoutGridQuickPreset(
    title: 'Grade arejada',
    minColumnWidth: 220,
    maxColumns: 3,
    columnGap: 24,
    rowGap: 24,
    itemCount: 6,
    context: LayoutGridPresentationContext.standalone,
  ),
];

/// Interactive Storybook page for [TrLayoutGrid].
class LayoutGridStorybookPage extends StatefulWidget {
  /// Creates a [LayoutGridStorybookPage].
  const LayoutGridStorybookPage({super.key});

  @override
  Storybook<LayoutGridStorybookPage> createState() =>
      _LayoutGridStorybookPageState();
}

class _LayoutGridStorybookPageState extends Storybook<LayoutGridStorybookPage>
    with TrStorybookThemeMixin<LayoutGridStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<LayoutGridPresentationContext> _presentationContext =
      ValueNotifier<LayoutGridPresentationContext>(
        LayoutGridPresentationContext.kpiDashboard,
      );

  @override
  void initState() {
    super.initState();
    multipleThemeSettings = MultipleThemeSettings(
      selectableThemes: [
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
  late final List<AttributeModel> attributes = [
    AttributeModel.rangeDoubleInterval(
      name: 'minColumnWidth',
      description: 'Largura mínima desejada para cada coluna em pixels.',
      begin: 110,
      end: 320,
      selectedValue: 160.0,
    ),
    AttributeModel.rangeIntInterval(
      name: 'maxColumns',
      description: 'Limite máximo opcional de colunas por linha.',
      begin: 1,
      end: 6,
      canBeNull: true,
      selectedValue: 4,
    ),
    AttributeModel.rangeDoubleInterval(
      name: 'columnGap',
      description: 'Espaçamento horizontal entre colunas (null = spacing.md).',
      begin: 0,
      end: 32,
      canBeNull: true,
      selectedValue: 12.0,
    ),
    AttributeModel.rangeDoubleInterval(
      name: 'rowGap',
      description: 'Espaçamento vertical entre linhas (null = spacing.md).',
      begin: 0,
      end: 32,
      canBeNull: true,
      selectedValue: 12.0,
    ),
    AttributeModel.rangeIntInterval(
      name: 'itemCount',
      description: 'Quantidade de itens renderizados na grade de demonstração.',
      begin: 1,
      end: 8,
      selectedValue: 4,
    ),
  ];

  @override
  String get title => 'TrLayoutGrid';

  @override
  String get description =>
      'Grade responsiva baseada em CSS Grid que calcula colunas a partir de '
      'minColumnWidth e iguala automaticamente a altura dos itens na mesma linha.';

  @override
  String get nameObjectInDisplay => 'TrLayoutGrid';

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
    attr.selectedValue = VariableOption(value: value);
  }

  void _applyQuickPreset(_LayoutGridQuickPreset preset) {
    _setAttribute('minColumnWidth', preset.minColumnWidth);
    _setAttribute('maxColumns', preset.maxColumns);
    _setAttribute('columnGap', preset.columnGap);
    _setAttribute('rowGap', preset.rowGap);
    _setAttribute('itemCount', preset.itemCount);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    final sbTheme = StorybookThemeScope.of(context);
    final textColor = sbTheme.expansionTileTextColor;

    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Cenários prontos',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final preset in _quickPresets)
                _PresetChip(
                  label: preset.title,
                  onTap: () => _applyQuickPreset(preset),
                ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    final effectiveTheme = _previewTheme ?? Theme.of(context);

    final minColumnWidth = _knob<double>('minColumnWidth') ?? 200.0;
    final maxColumns = _knob<int>('maxColumns');
    final columnGap = _knob<double>('columnGap');
    final rowGap = _knob<double>('rowGap');
    final itemCount = (_knob<int>('itemCount') ?? 4).clamp(1, 8);

    return Theme(
      data: effectiveTheme,
      child: Builder(
        builder: (themedContext) {
          final ds = TrTheme.of(themedContext);

          return Scaffold(
            backgroundColor: ds.colors.background,
            body: ValueListenableBuilder<LayoutGridPresentationContext>(
              valueListenable: _presentationContext,
              builder: (context, activeContext, _) {
                final grid = TrLayoutGrid(
                  minColumnWidth: minColumnWidth,
                  maxColumns: maxColumns,
                  columnGap: columnGap,
                  rowGap: rowGap,
                  children: _buildCellsForContext(
                    activeContext: activeContext,
                    count: itemCount,
                    ds: ds,
                  ),
                );

                return Center(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(ds.spacing.lg),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 680),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _ContextSelectorBar(
                            active: activeContext,
                            onSelected: (next) =>
                                _presentationContext.value = next,
                          ),
                          SizedBox(height: ds.spacing.sm),
                          Text(
                            activeContext.caption,
                            style: ds.typography.bodySmall.copyWith(
                              color: ds.colors.onSurfaceVariant,
                            ),
                          ),
                          SizedBox(height: ds.spacing.md),
                          TrCard(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _headerForContext(activeContext),
                                  style: ds.typography.titleSmall.copyWith(
                                    color: ds.colors.onSurface,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                SizedBox(height: ds.spacing.md),
                                grid,
                              ],
                            ),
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

  String _headerForContext(LayoutGridPresentationContext activeContext) {
    return switch (activeContext) {
      LayoutGridPresentationContext.kpiDashboard => 'Indicadores do mês',
      LayoutGridPresentationContext.pricingPlans => 'Planos disponíveis',
      LayoutGridPresentationContext.responsiveForm => 'Dados cadastrais',
      LayoutGridPresentationContext.standalone => 'Inspeção da grade',
    };
  }

  List<Widget> _buildCellsForContext({
    required LayoutGridPresentationContext activeContext,
    required int count,
    required TrTheme ds,
  }) {
    return switch (activeContext) {
      LayoutGridPresentationContext.kpiDashboard => List<Widget>.generate(
        count,
        (index) {
          const metrics = <(String, String, String)>[
            ('Receita', 'R\$ 84,2k', '+12,4%'),
            ('Clientes', '318', '+8,1%'),
            ('Churn', '1,9%', '-0,4%'),
            ('Tickets', '24', '+3 hoje'),
            ('NPS', '74', '+5 pts'),
            ('Conversão', '4,6%', '+0,9%'),
            ('MRR', 'R\$ 42,8k', '+6,2%'),
            ('Ativos', '1.290', '+11%'),
          ];
          final (label, value, delta) = metrics[index % metrics.length];
          return Container(
            padding: EdgeInsets.all(ds.spacing.sm),
            decoration: BoxDecoration(
              color: ds.colors.surfaceVariant,
              borderRadius: ds.borderRadius.sm,
              border: Border.all(color: ds.colors.outlineVariant),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  label,
                  style: ds.typography.labelSmall.copyWith(
                    color: ds.colors.onSurfaceVariant,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: ds.spacing.xs),
                Text(
                  value,
                  style: ds.typography.titleMedium.copyWith(
                    color: ds.colors.onSurface,
                    fontWeight: FontWeight.w700,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  delta,
                  style: ds.typography.labelSmall.copyWith(
                    color: ds.colors.success,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          );
        },
      ),
      LayoutGridPresentationContext.pricingPlans => List<Widget>.generate(
        count,
        (index) {
          const plans = <(String, String, String)>[
            ('Essencial', 'R\$ 49/mês', 'Até 3 usuários'),
            ('Pro', 'R\$ 129/mês', 'Usuários ilimitados + API'),
            ('Enterprise', 'Sob consulta', 'SSO dedicado + SLA'),
            ('Equipe', 'R\$ 89/mês', 'Até 10 usuários'),
          ];
          final (name, price, desc) = plans[index % plans.length];
          final highlighted = index == 1;
          return Container(
            padding: EdgeInsets.all(ds.spacing.sm),
            decoration: BoxDecoration(
              color: highlighted
                  ? ds.colors.primaryContainer.withValues(alpha: 0.35)
                  : ds.colors.surfaceVariant,
              borderRadius: ds.borderRadius.sm,
              border: Border.all(
                color: highlighted
                    ? ds.colors.primary
                    : ds.colors.outlineVariant,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: ds.typography.labelLarge.copyWith(
                        color: ds.colors.onSurface,
                        fontWeight: FontWeight.w600,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: ds.spacing.xxs),
                    Text(
                      price,
                      style: ds.typography.titleSmall.copyWith(
                        color: ds.colors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: ds.spacing.xxs),
                    Text(
                      desc,
                      style: ds.typography.bodySmall.copyWith(
                        color: ds.colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: ds.spacing.sm),
                Text(
                  highlighted ? 'Recomendado' : 'Ver detalhes',
                  style: ds.typography.labelSmall.copyWith(
                    color: ds.colors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          );
        },
      ),
      LayoutGridPresentationContext.responsiveForm => List<Widget>.generate(
        count,
        (index) {
          const fields = <(String, String)>[
            ('Nome completo', 'Ana Ribeiro'),
            ('E-mail', 'ana@empresa.com'),
            ('Departamento', 'Produto'),
            ('Telefone', '(11) 98765-4321'),
            ('Cargo', 'Design Lead'),
            ('Cidade', 'São Paulo'),
          ];
          final (label, value) = fields[index % fields.length];
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: ds.typography.labelSmall.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: ds.spacing.xxs),
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(
                  horizontal: ds.spacing.sm,
                  vertical: ds.spacing.xs,
                ),
                decoration: BoxDecoration(
                  color: ds.colors.surfaceVariant,
                  borderRadius: ds.borderRadius.sm,
                  border: Border.all(color: ds.colors.outlineVariant),
                ),
                child: Text(
                  value,
                  style: ds.typography.bodySmall.copyWith(
                    color: ds.colors.onSurface,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          );
        },
      ),
      LayoutGridPresentationContext.standalone => List<Widget>.generate(
        count,
        (index) {
          final palette = <Color>[
            ds.colors.primary,
            ds.colors.secondary,
            ds.colors.tertiary,
            ds.colors.success,
            ds.colors.warning,
            ds.colors.error,
          ];
          final accent = palette[index % palette.length];
          return Container(
            height: 64,
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.16),
              borderRadius: ds.borderRadius.sm,
              border: Border.all(color: accent.withValues(alpha: 0.45)),
            ),
            alignment: Alignment.center,
            child: Text(
              'Célula ${index + 1}',
              style: ds.typography.labelMedium.copyWith(
                color: ds.colors.onSurface,
                fontWeight: FontWeight.w600,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          );
        },
      ),
    };
  }

  @override
  String updatePreviewCode(
    List<AttributeModel> attributes, {
    int level = 1,
    String? newNameClass,
    required String selectedConstructor,
  }) {
    super.updatePreviewCode(
      attributes,
      level: level,
      newNameClass: newNameClass,
      selectedConstructor: selectedConstructor,
    );
    final minColumnWidth = _knob<double>('minColumnWidth') ?? 200.0;
    final maxColumns = _knob<int>('maxColumns');
    final columnGap = _knob<double>('columnGap');
    final rowGap = _knob<double>('rowGap');
    final itemCount = (_knob<int>('itemCount') ?? 4).clamp(1, 8);

    final lines = <String>[
      'TrLayoutGrid(',
      if (minColumnWidth != 200.0)
        '  minColumnWidth: ${minColumnWidth.toStringAsFixed(0)},',
      if (maxColumns != null) '  maxColumns: $maxColumns,',
      if (columnGap != null) '  columnGap: ${columnGap.toStringAsFixed(0)},',
      if (rowGap != null) '  rowGap: ${rowGap.toStringAsFixed(0)},',
      '  children: List.generate($itemCount, (i) => TrCard(child: Text(\'Item \${i + 1}\'))),',
      ')',
    ];

    return lines.join('\n');
  }
}

class _ContextSelectorBar extends StatelessWidget {
  const _ContextSelectorBar({required this.active, required this.onSelected});

  final LayoutGridPresentationContext active;
  final ValueChanged<LayoutGridPresentationContext> onSelected;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Wrap(
      spacing: ds.spacing.xs,
      runSpacing: ds.spacing.xs,
      children: [
        for (final item in LayoutGridPresentationContext.values)
          InkWell(
            borderRadius: ds.borderRadius.full,
            onTap: () => onSelected(item),
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: ds.spacing.sm,
                vertical: ds.spacing.xxs,
              ),
              decoration: BoxDecoration(
                color: item == active
                    ? ds.colors.primaryContainer
                    : ds.colors.surface,
                borderRadius: ds.borderRadius.full,
                border: Border.all(
                  color: item == active
                      ? ds.colors.primary
                      : ds.colors.outlineVariant,
                ),
              ),
              child: Text(
                item.label,
                style: ds.typography.labelSmall.copyWith(
                  color: item == active
                      ? ds.colors.onPrimaryContainer
                      : ds.colors.onSurfaceVariant,
                  fontWeight: item == active ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _PresetChip extends StatelessWidget {
  const _PresetChip({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final sbTheme = StorybookThemeScope.of(context);
    final bg = sbTheme.chipUnselectedBackgroundColor;
    final borderColor = sbTheme.chipBorderColor;
    final textColor = sbTheme.chipUnselectedTextColor;

    return InkWell(
      borderRadius: sbTheme.chipBorderRadius,
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: sbTheme.chipBorderRadius,
          border: Border.all(color: borderColor),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: textColor,
          ),
        ),
      ),
    );
  }
}
