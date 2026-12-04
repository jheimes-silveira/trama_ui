import 'package:trama_ui/src/components/tr_card.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';
import 'package:flutter/material.dart';
import 'package:pluto_grid/pluto_grid.dart';

/// Callback type for when a row is tapped.
typedef TrDataTableRowTapCallback<T extends Object> = void Function(T row);

/// Callback type for when selection changes.
typedef TrDataTableSelectionCallback<T extends Object> =
    void Function(
      List<T> selectedRows,
    );

/// Column definition for [TrDataTable].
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

  /// Unique field identifier for this column.
  final String field;

  /// Display title for the column header.
  final String title;

  /// Fixed width in pixels.
  final double? width;

  /// Flex ratio for proportional sizing.
  final int flex;

  /// Text alignment for cells in this column.
  final TextAlign textAlign;

  /// Whether this column supports sorting.
  final bool enableSorting;

  /// Optional custom cell builder.
  final Widget Function(
    BuildContext context,
    T row,
    TrTheme ds,
  )?
  cellBuilder;
}

/// Action button configuration for cell actions.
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

/// Configuration for action column.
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

/// Sort state for the data table.
enum TrDataTableSortState { none, ascending, descending }

/// State holder for sorting configuration.
class TrDataTableSortConfig {
  const TrDataTableSortConfig({
    this.field,
    this.state = TrDataTableSortState.none,
  });

  final String? field;
  final TrDataTableSortState state;
}

/// Selection mode for the data table.
enum TrDataTableSelectionMode { none, single, multiple }

/// A data table component with sorting, filtering, selection, and actions.
///
/// Wraps [PlutoGrid] with Design System theming and provides a consistent
/// API for administrative tables in web/desktop contexts.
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

  /// Column definitions.
  final List<TrDataTableColumn<T>> columns;

  /// Row data.
  final List<T> rows;

  /// Optional action column configuration.
  final TrDataTableActionColumn<T>? actionsColumn;

  /// Callback when a row is tapped.
  final TrDataTableRowTapCallback<T>? rowTap;

  /// Callback when selection changes.
  final TrDataTableSelectionCallback<T>? onSelectionChanged;

  /// Selection mode.
  final TrDataTableSelectionMode selectionMode;

  /// Initially selected rows.
  final List<T> initialSelectedRows;

  /// Initial sort configuration.
  final TrDataTableSortConfig? sortConfig;

  /// Callback when sort changes.
  final void Function(TrDataTableSortConfig)? onSortChanged;

  /// Whether data is currently loading.
  final bool isLoading;

  /// Widget to show when there's no data.
  final Widget? emptyState;

  /// Custom loading builder.
  final Widget Function()? loadingBuilder;

  /// Row height in pixels.
  final double rowHeight;

  /// Whether to show the header row.
  final bool showHeader;

  /// Callback when table is scrolled.
  final void Function(PlutoGridScrollController)? onScroll;

  @override
  State<TrDataTable<T>> createState() => _DSDataTableState<T>();
}

class _DSDataTableState<T extends Object> extends State<TrDataTable<T>> {
  List<PlutoColumn> _plutoColumns = [];
  List<PlutoRow> _plutoRows = [];

  TrDataTableSortConfig _sortConfig = const TrDataTableSortConfig();
  List<T> _processedRows = [];

  @override
  void initState() {
    super.initState();
    _sortConfig = widget.sortConfig ?? _sortConfig;
    _initializePlutoGrid();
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
          // Grid loaded
        },
        onRowDoubleTap: _handleRowDoubleTap,
        onChanged: (PlutoGridOnChangedEvent event) {
          // Cell changed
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
