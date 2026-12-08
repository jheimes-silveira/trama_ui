import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

class _Customer {
  const _Customer(this.name, this.document, this.status);

  final String name;
  final String document;
  final String status;

  Object? operator [](String field) {
    return switch (field) {
      'name' => name,
      'document' => document,
      'status' => status,
      _ => '',
    };
  }
}

const _customers = <_Customer>[
  _Customer('João Silva', '123.456.789-00', 'Ativo'),
  _Customer('Maria Santos', '987.654.321-00', 'Ativo'),
  _Customer('Pedro Oliveira', '456.789.012-00', 'Inativo'),
  _Customer('Ana Costa', '789.012.345-00', 'Pendente'),
];

const _dataTableBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrDataTable] no preview.
enum DataTablePresentationContext {
  customers(
    label: 'Clientes',
    caption: 'Listagem de clientes com status colorido.',
  ),
  selection(
    label: 'Seleção múltipla',
    caption: 'Seleção de várias linhas para ações em lote.',
  ),
  empty(
    label: 'Vazio',
    caption: 'Estado vazio quando não há registros.',
  );

  const DataTablePresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _DataTableQuickPreset {
  const _DataTableQuickPreset({
    required this.title,
    required this.mode,
    required this.context,
  });

  final String title;
  final TrDataTableSelectionMode mode;
  final DataTablePresentationContext context;
}

const _quickPresets = <_DataTableQuickPreset>[
  _DataTableQuickPreset(
    title: 'Sem seleção',
    mode: TrDataTableSelectionMode.none,
    context: DataTablePresentationContext.customers,
  ),
  _DataTableQuickPreset(
    title: 'Seleção múltipla',
    mode: TrDataTableSelectionMode.multiple,
    context: DataTablePresentationContext.selection,
  ),
  _DataTableQuickPreset(
    title: 'Vazio',
    mode: TrDataTableSelectionMode.none,
    context: DataTablePresentationContext.empty,
  ),
];

List<AttributeModel> _buildDataTableAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'showActions',
      type: 'bool',
      description: 'Exibe a coluna de ações por linha.',
      selectedValue: VariableOption(value: true),
      builders: _dataTableBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrDataTable].
class DataTableStorybookPage extends StatefulWidget {
  /// Cria uma [DataTableStorybookPage].
  const DataTableStorybookPage({super.key});

  @override
  Storybook<DataTableStorybookPage> createState() =>
      _DataTableStorybookPageState();
}

class _DataTableStorybookPageState extends Storybook<DataTableStorybookPage>
    with TrStorybookThemeMixin<DataTableStorybookPage> {
  ThemeData? _previewTheme;
  TrDataTableSelectionMode _mode = TrDataTableSelectionMode.none;

  final ValueNotifier<DataTablePresentationContext> _presentationContext =
      ValueNotifier<DataTablePresentationContext>(
        DataTablePresentationContext.customers,
      );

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
  late final List<AttributeModel> attributes = _buildDataTableAttributes();

  @override
  String get title => 'TrDataTable';

  @override
  String get description =>
      'Tabela de dados com ordenação, ações e seleção. Alterne o modo de '
      'seleção e o estado vazio.';

  @override
  String get nameObjectInDisplay => 'TrDataTable';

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

  void _applyQuickPreset(_DataTableQuickPreset preset) {
    _setAttribute('showActions', true);
    setState(() => _mode = preset.mode);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica modos de seleção e estados reais.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  static Widget _statusCell(
    BuildContext context,
    _Customer row,
    TrTheme ds,
  ) {
    final color = switch (row.status) {
      'Ativo' => ds.colors.success,
      'Inativo' => ds.colors.error,
      'Pendente' => ds.colors.warning,
      _ => ds.colors.outline,
    };
    return Text(
      row.status,
      style: ds.typography.labelSmall.copyWith(
        color: color,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _buildStage(TrTheme ds, DataTablePresentationContext context) {
    final showActions = _knob<bool>('showActions') ?? true;
    final isEmpty = context == DataTablePresentationContext.empty;

    return StorybookSurfaceCard(
      child: SizedBox(
        height: 320,
        child: TrDataTable<_Customer>(
          columns: const <TrDataTableColumn<_Customer>>[
            TrDataTableColumn(field: 'name', title: 'Nome', flex: 2),
            TrDataTableColumn(field: 'document', title: 'CPF', width: 150),
            TrDataTableColumn(
              field: 'status',
              title: 'Status',
              width: 110,
              enableSorting: false,
              cellBuilder: _statusCell,
            ),
          ],
          rows: isEmpty ? const <_Customer>[] : _customers,
          selectionMode: _mode,
          actionsColumn: showActions && !isEmpty
              ? const TrDataTableActionColumn<_Customer>(
                  actions: <TrDataTableAction>[
                    TrDataTableAction(
                      key: 'view',
                      icon: Icons.visibility_outlined,
                      tooltip: 'Visualizar',
                    ),
                    TrDataTableAction(
                      key: 'edit',
                      icon: Icons.edit_outlined,
                      tooltip: 'Editar',
                    ),
                  ],
                )
              : null,
          emptyState: const TrEmptyState(
            icon: TrIcons.table,
            title: 'Nenhum registro',
            description: 'Ajuste os filtros para ver resultados.',
          ),
        ),
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<DataTablePresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: DataTablePresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      maxWidth: 720,
      builder: (context, scenario) => _buildStage(TrTheme.of(context), scenario),
    );
  }
}
