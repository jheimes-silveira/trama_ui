import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/src/components/card/card.dart';
import 'package:trama_ui/src/components/data_table/tr_data_table_header_cell.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Tipo de callback para quando uma linha é tocada.
typedef TrDataTableRowTapCallback<T extends Object> = void Function(T row);

/// Tipo de callback para quando a seleção muda.
typedef TrDataTableSelectionCallback<T extends Object> = void Function(
  List<T> selectedRows,
);

/// Tipo de callback para quando uma ação de linha é acionada.
typedef TrDataTableActionCallback<T extends Object> = void Function(
  String actionKey,
  T row,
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
  final Widget Function(BuildContext context, T row, TrTheme ds)? cellBuilder;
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
    this.onActionTap,
  });

  final List<TrDataTableAction> actions;
  final double width;
  final String title;

  /// Callback opcional chamado quando um botão de ação é pressionado.
  final TrDataTableActionCallback<T>? onActionTap;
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

/// Componente nativo e leve de tabela de dados com ordenação, seleção e ações.
///
/// Implementado diretamente com widgets Flutter e tokens do [TrTheme],
/// sem dependências externas de data grid.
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

  /// Callback chamado quando a tabela é rolada verticalmente.
  final void Function(ScrollController)? onScroll;

  @override
  State<TrDataTable<T>> createState() => _TrDataTableState<T>();
}

class _TrDataTableState<T extends Object> extends State<TrDataTable<T>> {
  static const double _selectionColumnWidth = 48.0;
  static const double _defaultFlexMinWidth = 120.0;
  static const double _headerHeight = 44.0;

  late final ScrollController _verticalController;
  late TrDataTableSortConfig _sortConfig;
  late Set<T> _selectedRows;
  List<T> _processedRows = [];

  @override
  void initState() {
    super.initState();
    _verticalController = ScrollController()..addListener(_handleScroll);
    _sortConfig = widget.sortConfig ?? const TrDataTableSortConfig();
    _selectedRows = Set<T>.from(widget.initialSelectedRows);
    _processedRows = _applySort(widget.rows);
  }

  @override
  void didUpdateWidget(TrDataTable<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.sortConfig != widget.sortConfig &&
        widget.sortConfig != null) {
      _sortConfig = widget.sortConfig!;
    }
    if (oldWidget.rows != widget.rows ||
        oldWidget.sortConfig != widget.sortConfig) {
      _processedRows = _applySort(widget.rows);
      _selectedRows.removeWhere((row) => !widget.rows.contains(row));
    }
    if (oldWidget.selectionMode != widget.selectionMode) {
      if (widget.selectionMode == TrDataTableSelectionMode.none) {
        _selectedRows.clear();
      } else if (widget.selectionMode == TrDataTableSelectionMode.single &&
          _selectedRows.length > 1) {
        _selectedRows = {_selectedRows.first};
      }
    }
  }

  @override
  void dispose() {
    _verticalController
      ..removeListener(_handleScroll)
      ..dispose();
    super.dispose();
  }

  void _handleScroll() {
    widget.onScroll?.call(_verticalController);
  }

  List<T> _applySort(List<T> rows) {
    final result = List<T>.from(rows);

    if (_sortConfig.field != null &&
        _sortConfig.state != TrDataTableSortState.none) {
      result.sort((a, b) {
        final aValue = _getFieldValue(a, _sortConfig.field!);
        final bValue = _getFieldValue(b, _sortConfig.field!);

        int comparison;
        if (aValue is num && bValue is num) {
          comparison = aValue.compareTo(bValue);
        } else if (aValue is DateTime && bValue is DateTime) {
          comparison = aValue.compareTo(bValue);
        } else {
          comparison = (aValue?.toString() ?? '').compareTo(
            bValue?.toString() ?? '',
          );
        }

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
    } on Object {
      return '';
    }
  }

  void _handleSort(String field) {
    final TrDataTableSortState nextState;
    if (_sortConfig.field != field) {
      nextState = TrDataTableSortState.ascending;
    } else {
      nextState = switch (_sortConfig.state) {
        TrDataTableSortState.none => TrDataTableSortState.ascending,
        TrDataTableSortState.ascending => TrDataTableSortState.descending,
        TrDataTableSortState.descending => TrDataTableSortState.none,
      };
    }

    final nextConfig = TrDataTableSortConfig(
      field: nextState == TrDataTableSortState.none ? null : field,
      state: nextState,
    );

    setState(() {
      _sortConfig = nextConfig;
      _processedRows = _applySort(widget.rows);
    });

    widget.onSortChanged?.call(nextConfig);
  }

  void _toggleRowSelection(T row) {
    if (widget.selectionMode == TrDataTableSelectionMode.none) return;

    setState(() {
      if (widget.selectionMode == TrDataTableSelectionMode.single) {
        if (_selectedRows.contains(row)) {
          _selectedRows.clear();
        } else {
          _selectedRows
            ..clear()
            ..add(row);
        }
      } else {
        if (_selectedRows.contains(row)) {
          _selectedRows.remove(row);
        } else {
          _selectedRows.add(row);
        }
      }
    });

    widget.onSelectionChanged?.call(_selectedRows.toList(growable: false));
  }

  void _toggleSelectAll(bool? value) {
    if (widget.selectionMode != TrDataTableSelectionMode.multiple) return;

    setState(() {
      if (value ?? false) {
        _selectedRows = Set<T>.from(_processedRows);
      } else {
        _selectedRows.clear();
      }
    });

    widget.onSelectionChanged?.call(_selectedRows.toList(growable: false));
  }

  double _calculateMinWidth() {
    var total = 0.0;
    if (widget.selectionMode != TrDataTableSelectionMode.none) {
      total += _selectionColumnWidth;
    }
    for (final column in widget.columns) {
      total += column.width ?? (_defaultFlexMinWidth * column.flex);
    }
    if (widget.actionsColumn != null) {
      total += widget.actionsColumn!.width;
    }
    return total;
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

    final minTableWidth = _calculateMinWidth();

    return Container(
      decoration: BoxDecoration(
        color: ds.colors.surface,
        borderRadius: ds.borderRadius.sm,
        border: Border.all(color: ds.colors.outline),
      ),
      clipBehavior: Clip.antiAlias,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final hasBoundedWidth = constraints.maxWidth.isFinite;
          final tableWidth = hasBoundedWidth
              ? math.max(constraints.maxWidth, minTableWidth)
              : minTableWidth;
          final needsHorizontalScroll =
              hasBoundedWidth && minTableWidth > constraints.maxWidth;

          final tableContent = SizedBox(
            width: tableWidth,
            child: Column(
              mainAxisSize: constraints.hasBoundedHeight
                  ? MainAxisSize.max
                  : MainAxisSize.min,
              children: [
                if (widget.showHeader) _buildHeader(ds),
                if (constraints.hasBoundedHeight)
                  Expanded(child: _buildBody(ds, shrinkWrap: false))
                else
                  _buildBody(ds, shrinkWrap: true),
              ],
            ),
          );

          if (!needsHorizontalScroll) {
            return tableContent;
          }

          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: tableContent,
          );
        },
      ),
    );
  }

  Widget _buildHeader(TrTheme ds) {
    final allSelected =
        _processedRows.isNotEmpty &&
        _selectedRows.length == _processedRows.length;
    final someSelected =
        _selectedRows.isNotEmpty &&
        _selectedRows.length < _processedRows.length;

    return Container(
      height: _headerHeight,
      decoration: BoxDecoration(
        color: ds.colors.surfaceContainerHighest.withValues(alpha: 0.4),
        border: Border(bottom: BorderSide(color: ds.colors.outlineVariant)),
      ),
      child: Row(
        children: [
          if (widget.selectionMode == TrDataTableSelectionMode.multiple)
            SizedBox(
              width: _selectionColumnWidth,
              child: Center(
                child: Checkbox(
                  value: someSelected ? null : allSelected,
                  tristate: true,
                  onChanged: _toggleSelectAll,
                ),
              ),
            )
          else if (widget.selectionMode == TrDataTableSelectionMode.single)
            const SizedBox(width: _selectionColumnWidth),
          for (final column in widget.columns) _buildHeaderCell(column, ds),
          if (widget.actionsColumn != null)
            SizedBox(
              width: widget.actionsColumn!.width,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: ds.spacing.md),
                child: Text(
                  widget.actionsColumn!.title,
                  style: ds.typography.labelMedium.copyWith(
                    fontWeight: FontWeight.bold,
                    color: ds.colors.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildHeaderCell(TrDataTableColumn<T> column, TrTheme ds) {
    final bool? sortAscending;
    if (_sortConfig.field == column.field &&
        _sortConfig.state != TrDataTableSortState.none) {
      sortAscending = _sortConfig.state == TrDataTableSortState.ascending;
    } else {
      sortAscending = null;
    }

    final headerCell = TrDataTableHeaderCell(
      title: column.title,
      flex: column.width != null ? 1 : column.flex,
      align: column.textAlign,
      sortable: column.enableSorting,
      sortAscending: sortAscending,
      onSort: column.enableSorting ? () => _handleSort(column.field) : null,
    );

    if (column.width != null) {
      return SizedBox(
        width: column.width,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: ds.spacing.md),
          child: Row(children: [headerCell]),
        ),
      );
    }

    return Expanded(
      flex: column.flex,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: ds.spacing.md),
        child: Row(
          children: [
            TrDataTableHeaderCell(
              title: column.title,
              align: column.textAlign,
              sortable: column.enableSorting,
              sortAscending: sortAscending,
              onSort: column.enableSorting
                  ? () => _handleSort(column.field)
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(TrTheme ds, {required bool shrinkWrap}) {
    return ListView.separated(
      controller: _verticalController,
      shrinkWrap: shrinkWrap,
      physics: shrinkWrap ? const NeverScrollableScrollPhysics() : null,
      itemCount: _processedRows.length,
      separatorBuilder: (_, _) =>
          Divider(height: 1, thickness: 1, color: ds.colors.outlineVariant),
      itemBuilder: (context, index) =>
          _buildRow(context, _processedRows[index], ds),
    );
  }

  Widget _buildRow(BuildContext context, T row, TrTheme ds) {
    final isSelected = _selectedRows.contains(row);
    final hasRowTap =
        widget.rowTap != null ||
        widget.selectionMode != TrDataTableSelectionMode.none;

    return Material(
      color: isSelected
          ? ds.colors.primaryContainer.withValues(alpha: 0.3)
          : ds.colors.surface,
      child: InkWell(
        onTap: hasRowTap
            ? () {
                if (widget.selectionMode != TrDataTableSelectionMode.none) {
                  _toggleRowSelection(row);
                }
                widget.rowTap?.call(row);
              }
            : null,
        child: SizedBox(
          height: widget.rowHeight,
          child: Row(
            children: [
              if (widget.selectionMode != TrDataTableSelectionMode.none)
                SizedBox(
                  width: _selectionColumnWidth,
                  child: Center(
                    child: Checkbox(
                      value: isSelected,
                      onChanged: (_) => _toggleRowSelection(row),
                    ),
                  ),
                ),
              for (final column in widget.columns)
                _buildDataCell(context, row, column, ds),
              if (widget.actionsColumn != null)
                _buildActionsCell(row, widget.actionsColumn!, ds),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDataCell(
    BuildContext context,
    T row,
    TrDataTableColumn<T> column,
    TrTheme ds,
  ) {
    final cellContent = column.cellBuilder != null
        ? column.cellBuilder!(context, row, ds)
        : Text(
            _getFieldValue(row, column.field)?.toString() ?? '',
            style: ds.typography.bodyMedium,
            textAlign: column.textAlign,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          );

    final alignedCell = Padding(
      padding: EdgeInsets.symmetric(
        horizontal: ds.spacing.md,
        vertical: ds.spacing.xs,
      ),
      child: Align(
        alignment: _toAlignment(column.textAlign),
        child: cellContent,
      ),
    );

    if (column.width != null) {
      return SizedBox(width: column.width, child: alignedCell);
    }

    return Expanded(flex: column.flex, child: alignedCell);
  }

  Widget _buildActionsCell(
    T row,
    TrDataTableActionColumn<T> actionsColumn,
    TrTheme ds,
  ) {
    return SizedBox(
      width: actionsColumn.width,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final action in actionsColumn.actions)
            IconButton(
              icon: Icon(
                action.icon,
                size: 18,
                color: action.isDestructive
                    ? ds.colors.error
                    : ds.colors.onSurfaceVariant,
              ),
              tooltip: action.tooltip,
              visualDensity: VisualDensity.compact,
              onPressed: () => actionsColumn.onActionTap?.call(action.key, row),
            ),
        ],
      ),
    );
  }

  Alignment _toAlignment(TextAlign align) {
    return switch (align) {
      TextAlign.center => Alignment.center,
      TextAlign.right || TextAlign.end => Alignment.centerRight,
      _ => Alignment.centerLeft,
    };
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
