import 'package:trama_ui/src/components/card/card.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';
import 'package:flutter/material.dart';
import 'package:pluto_grid/pluto_grid.dart';

/// Tipo de callback para quando uma linha é tocada.
typedef TrDataTableRowTapCallback<T extends Object> = void Function(T row);

/// Tipo de callback para quando a seleção muda.
typedef TrDataTableSelectionCallback<T extends Object> =
    void Function(
      List<T> selectedRows,
    );

/// Definição de coluna para [TrDataTable].
class TrDataTableColumn<T extends Object> {
  const TrDataTableColumn({
    required this.field,
    required this.title,
    this.width,
    this.flex = 1,
    this.textAlign = TextAlign.left,
    this.enableSorting = true,
    this.cellBuilder,
  });

  /// Identificador único de campo para esta coluna.
  final String field;

  /// Título de exibição para o cabeçalho da coluna.
  final String title;

  /// Largura fixa em pixels.
  final double? width;

  /// Proporção flex para dimensionamento proporcional.
  final int flex;

  /// Alinhamento do texto para células nesta coluna.
  final TextAlign textAlign;

  /// Indica se esta coluna suporta ordenação.
  final bool enableSorting;

  /// Construtor de célula personalizado opcional.
  final Widget Function(
    BuildContext context,
    T row,
    TrTheme ds,
  )?
  cellBuilder;
}

/// Configuração de botão de ação para ações de célula.
class TrDataTableAction {
  const TrDataTableAction({
    required this.key,
    required this.icon,
    required this.tooltip,
    this.isDestructive = false,
  });

  final String key;
  final IconData icon;
  final String tooltip;
  final bool isDestructive;
}

/// Configuração para a coluna de ações.
class TrDataTableActionColumn<T extends Object> {
  const TrDataTableActionColumn({
    required this.actions,
    this.width = 100.0,
    this.title = 'Ações',
  });

  final List<TrDataTableAction> actions;
  final double width;
  final String title;
}

/// Estado de ordenação para a tabela de dados.
enum TrDataTableSortState { none, ascending, descending }

/// Armazenador de estado para configuração de ordenação.
class TrDataTableSortConfig {
  const TrDataTableSortConfig({
    this.field,
    this.state = TrDataTableSortState.none,
  });

  final String? field;
  final TrDataTableSortState state;
}

/// Modo de seleção para a tabela de dados.
enum TrDataTableSelectionMode { none, single, multiple }

/// Componente de tabela de dados com ordenação, filtragem, seleção e ações.
///
/// Envolve [PlutoGrid] com estilização do Design System e fornece uma API
/// consistente para tabelas administrativas em contextos web/desktop.
class TrDataTable<T extends Object> extends StatefulWidget {
  const TrDataTable({
    required this.columns,
    required this.rows,
    super.key,
    this.actionsColumn,
    this.rowTap,
    this.onSelectionChanged,
    this.selectionMode = TrDataTableSelectionMode.none,
    this.initialSelectedRows = const [],
    this.sortConfig,
    this.onSortChanged,
    this.isLoading = false,
    this.emptyState,
    this.loadingBuilder,
    this.rowHeight = 52.0,
    this.showHeader = true,
    this.onScroll,
  });

  /// Definições das colunas.
  final List<TrDataTableColumn<T>> columns;

  /// Dados das linhas.
  final List<T> rows;

  /// Configuração opcional da coluna de ações.
  final TrDataTableActionColumn<T>? actionsColumn;

  /// Callback chamado quando uma linha é tocada.
  final TrDataTableRowTapCallback<T>? rowTap;

  /// Callback chamado quando a seleção muda.
  final TrDataTableSelectionCallback<T>? onSelectionChanged;

  /// Modo de seleção.
  final TrDataTableSelectionMode selectionMode;

  /// Linhas selecionadas inicialmente.
  final List<T> initialSelectedRows;

  /// Configuração inicial de ordenação.
  final TrDataTableSortConfig? sortConfig;

  /// Callback chamado quando a ordenação muda.
  final void Function(TrDataTableSortConfig)? onSortChanged;

  /// Indica se os dados estão sendo carregados atualmente.
  final bool isLoading;

  /// Widget exibido quando não há dados.
  final Widget? emptyState;

  /// Construtor de carregamento personalizado.
  final Widget Function()? loadingBuilder;

  /// Altura da linha em pixels.
  final double rowHeight;

  /// Indica se a linha de cabeçalho deve ser exibida.
  final bool showHeader;

  /// Callback chamado quando a tabela é rolada.
  final void Function(PlutoGridScrollController)? onScroll;

  @override
  State<TrDataTable<T>> createState() => _DSDataTableState<T>();
}

class _DSDataTableState<T extends Object> extends State<TrDataTable<T>> {
  List<PlutoColumn> _plutoColumns = [];
  List<PlutoRow> _plutoRows = [];

  TrDataTableSortConfig _sortConfig = const TrDataTableSortConfig();
  List<T> _processedRows = [];
  bool _isGridInitialized = false;

  @override
  void initState() {
    super.initState();
    _sortConfig = widget.sortConfig ?? _sortConfig;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isGridInitialized) {
      _isGridInitialized = true;
      _initializePlutoGrid();
    }
  }

  @override
  void didUpdateWidget(TrDataTable<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.rows != widget.rows ||
        oldWidget.columns != widget.columns ||
        oldWidget.actionsColumn != widget.actionsColumn) {
      _initializePlutoGrid();
    }
  }

  void _initializePlutoGrid() {
    _processedRows = _applySort(widget.rows);
    _buildColumns();
    _buildRows();
  }

  List<T> _applySort(List<T> rows) {
    final result = List<T>.from(rows);

    if (_sortConfig.field != null &&
        _sortConfig.state != TrDataTableSortState.none) {
      result.sort((a, b) {
        final aValue = _getFieldValue(a, _sortConfig.field!);
        final bValue = _getFieldValue(b, _sortConfig.field!);
        final comparison = aValue.toString().compareTo(bValue.toString());
        return _sortConfig.state == TrDataTableSortState.ascending
            ? comparison
            : -comparison;
      });
    }

    return result;
  }

  dynamic _getFieldValue(T row, String field) {
    try {
      return (row as dynamic)[field];
    } on Exception {
      return '';
    }
  }

  void _buildColumns() {
    final ds = TrTheme.of(context);
    _plutoColumns = [];

    for (final column in widget.columns) {
      _plutoColumns.add(
        PlutoColumn(
          title: column.title,
          field: column.field,
          type: PlutoColumnType.text(),
          enableSorting: column.enableSorting,
          textAlign: _toPlutoTextAlign(column.textAlign),
          width: column.width ?? 150,
          cellPadding: EdgeInsets.symmetric(
            horizontal: ds.spacing.md,
            vertical: ds.spacing.sm,
          ),
        ),
      );
    }

    if (widget.actionsColumn != null) {
      _plutoColumns.add(
        PlutoColumn(
          title: widget.actionsColumn!.title,
          field: '_actions',
          type: PlutoColumnType.text(),
          enableSorting: false,
          width: widget.actionsColumn!.width,
          cellPadding: EdgeInsets.symmetric(
            horizontal: ds.spacing.md,
            vertical: ds.spacing.sm,
          ),
        ),
      );
    }
  }

  PlutoColumnTextAlign _toPlutoTextAlign(TextAlign align) {
    switch (align) {
      case TextAlign.center:
        return PlutoColumnTextAlign.center;
      case TextAlign.right:
        return PlutoColumnTextAlign.right;
      default:
        return PlutoColumnTextAlign.left;
    }
  }

  void _buildRows() {
    _plutoRows = _processedRows.asMap().entries.map((entry) {
      final rowMap = <String, PlutoCell>{};
      for (final column in widget.columns) {
        rowMap[column.field] = PlutoCell(
          value: _getFieldValue(entry.value, column.field),
        );
      }
      if (widget.actionsColumn != null) {
        rowMap['_actions'] = PlutoCell();
      }
      return PlutoRow(cells: rowMap);
    }).toList();
  }

  void _handleRowDoubleTap(PlutoGridOnRowDoubleTapEvent event) {
    final rowIndex = event.rowIdx;
    if (rowIndex >= 0 && rowIndex < _processedRows.length) {
      widget.rowTap?.call(_processedRows[rowIndex]);
    }
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    if (widget.isLoading && widget.rows.isEmpty) {
      return widget.loadingBuilder?.call() ?? _buildDefaultLoading(ds);
    }

    if (widget.rows.isEmpty) {
      return widget.emptyState ?? _buildDefaultEmptyState(ds);
    }

    return Container(
      decoration: BoxDecoration(
        color: ds.colors.surface,
        borderRadius: ds.borderRadius.sm,
        border: Border.all(color: ds.colors.outline),
      ),
      clipBehavior: Clip.antiAlias,
      child: PlutoGrid(
        columns: _plutoColumns,
        rows: _plutoRows,
        onLoaded: (PlutoGridOnLoadedEvent event) {
          // Grade carregada
        },
        onRowDoubleTap: _handleRowDoubleTap,
        onChanged: (PlutoGridOnChangedEvent event) {
          // Célula alterada
        },
        configuration: _buildConfiguration(ds),
      ),
    );
  }

  PlutoGridConfiguration _buildConfiguration(TrTheme ds) {
    return PlutoGridConfiguration(
      columnSize: const PlutoGridColumnSizeConfig(
        autoSizeMode: PlutoAutoSizeMode.scale,
      ),
      style: PlutoGridStyleConfig(
        gridBackgroundColor: ds.colors.surface,
        rowColor: ds.colors.surface,
        activatedColor: ds.colors.primaryContainer.withValues(alpha: 0.3),
        gridBorderColor: ds.colors.outlineVariant,
        activatedBorderColor: ds.colors.primary,
        cellTextStyle: ds.typography.bodyMedium,
        columnTextStyle: ds.typography.labelMedium.copyWith(
          fontWeight: FontWeight.bold,
          color: ds.colors.onSurfaceVariant,
        ),
        borderColor: ds.colors.outlineVariant,
      ),
    );
  }

  Widget _buildDefaultLoading(TrTheme ds) {
    return TrCard(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(color: ds.colors.primary),
            SizedBox(height: ds.spacing.md),
            Text('Carregando...', style: ds.typography.bodyMedium),
          ],
        ),
      ),
    );
  }

  Widget _buildDefaultEmptyState(TrTheme ds) {
    return TrCard(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.table_chart_outlined,
              size: 64,
              color: ds.colors.onSurfaceVariant,
            ),
            SizedBox(height: ds.spacing.md),
            Text(
              'Nenhum dado encontrado',
              style: ds.typography.titleMedium.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
            SizedBox(height: ds.spacing.sm),
            Text(
              'Ajuste os filtros ou adicione novos registros.',
              style: ds.typography.bodyMedium.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
