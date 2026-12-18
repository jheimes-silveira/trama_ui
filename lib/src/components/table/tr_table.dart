import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

import 'tr_table_column.dart';
import 'tr_table_header_cell.dart';
import 'tr_table_style.dart';

/// Construtor do estado vazio do [TrTable].
typedef TrTableEmptyBuilder = Widget Function(
  BuildContext context,
  TrTheme theme,
);

/// Exibição tabular simples e adaptável, responsiva.
///
/// [TrTable] é um componente leve para exibir dados em formato de tabela,
/// sem dependências externas.
///
/// - [TrTableResponsive.scroll]: header, linhas e footer mantêm a mesma
///   largura total mínima e rolam horizontalmente quando necessário.
/// - [TrTableResponsive.cards]: cada linha vira um card; a coluna marcada
///   como [TrTableColumn.primary] é o título e as demais viram pares
///   rótulo/valor.
class TrTable<T extends Object> extends StatelessWidget {
  TrTable({
    super.key,
    required this.columns,
    required this.rows,
    this.caption,
    this.responsive = TrTableResponsive.cards,
    this.compactBreakpoint = 600,
    this.footer,
    this.emptyBuilder,
    this.onRowTap,
    this.style,
    this.semanticLabel,
  }) : assert(columns.isNotEmpty, 'columns must not be empty'),
       assert(
         columns.where((c) => c.primary).length <= 1,
         'at most one column can be primary',
       ),
       assert(
         footer == null || footer.length == columns.length,
         'footer must have the same length as columns',
       );

  /// Definição das colunas.
  final List<TrTableColumn<T>> columns;

  /// Dados das linhas.
  final List<T> rows;

  /// Título opcional da tabela (título visível e descrição semântica).
  final String? caption;

  /// Modo responsivo: [TrTableResponsive.cards] ou [TrTableResponsive.scroll].
  final TrTableResponsive responsive;

  /// Largura do container abaixo da qual entra o modo compacto.
  final double compactBreakpoint;

  /// Uma célula por coluna, na mesma ordem de [columns].
  final List<Widget>? footer;

  /// Builder para o estado vazio (recebe o contexto e o tema atual).
  final TrTableEmptyBuilder? emptyBuilder;

  /// Callback acionado ao tocar uma linha.
  final ValueChanged<T>? onRowTap;

  /// Estilo global da tabela.
  final TrTableStyle? style;

  /// Rótulo acessível quando caption não basta.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final effectiveStyle = style ?? TrTableStyle.inherit(ds);

    final fixedWidth = columns
        .where((c) => c.width != null)
        .fold<double>(0.0, (sum, c) => sum + c.width!);
    final minFlexWidth = columns
        .where((c) => c.width == null)
        .fold<double>(0.0, (sum, c) => sum + c.minWidth);
    final minTotalWidth = fixedWidth + minFlexWidth;

    final Widget content = LayoutBuilder(
      builder: (context, constraints) {
        final containerWidth = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : minTotalWidth;
        final isCompact =
            constraints.maxWidth.isFinite &&
            (constraints.maxWidth < compactBreakpoint ||
                constraints.maxWidth < minTotalWidth);

        if (responsive == TrTableResponsive.cards || isCompact) {
          return _buildCardsMode(context, ds, effectiveStyle, constraints);
        }
        return _buildScrollMode(
          context,
          ds,
          effectiveStyle,
          constraints,
          containerWidth,
          minTotalWidth,
        );
      },
    );

    final label = semanticLabel ?? caption;
    if (label == null) {
      return content;
    }
    return Semantics(container: true, label: label, child: content);
  }

  // ---------------------------------------------------------------------------
  // Modo tabela com scroll horizontal (e vertical quando houver altura limite)
  // ---------------------------------------------------------------------------

  Widget _buildScrollMode(
    BuildContext context,
    TrTheme ds,
    TrTableStyle style,
    BoxConstraints constraints,
    double containerWidth,
    double minTotalWidth,
  ) {
    final tableWidth = containerWidth > minTotalWidth
        ? containerWidth
        : minTotalWidth;
    final hasBoundedHeight =
        constraints.hasBoundedHeight && constraints.maxHeight.isFinite;

    final Widget body;
    if (rows.isEmpty) {
      body = _buildEmptyState(context, ds, style);
    } else {
      final rowWidgets = _buildRowWidgets(context, ds, style);
      body = hasBoundedHeight
          ? SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: rowWidgets,
              ),
            )
          : Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: rowWidgets,
            );
    }

    final columnChildren = <Widget>[
      if (caption != null)
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: ds.spacing.md,
            vertical: ds.spacing.sm,
          ),
          child: Text(caption!, style: style.captionTextStyle),
        ),
      _buildHeader(context, ds, style),
      if (hasBoundedHeight) Expanded(child: body) else body,
      if (footer != null) _buildFooter(context, ds, style),
    ];

    final table = SizedBox(
      width: tableWidth,
      height: hasBoundedHeight ? constraints.maxHeight : null,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: style.tableBackgroundColor,
          borderRadius: style.borderRadius,
        ),
        child: Column(
          mainAxisSize: hasBoundedHeight ? MainAxisSize.max : MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: columnChildren,
        ),
      ),
    );

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: table,
    );
  }

  Widget _buildHeader(BuildContext context, TrTheme ds, TrTableStyle style) {
    return Container(
      color: style.headerBackgroundColor,
      padding: EdgeInsets.symmetric(vertical: ds.spacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          for (final column in columns)
            _wrapColumn(
              column,
              TrTableHeaderCell(
                title: column.label,
                align: column.alignment,
                textStyle: style.headerTextStyle,
              ),
            ),
        ],
      ),
    );
  }

  List<Widget> _buildRowWidgets(
    BuildContext context,
    TrTheme ds,
    TrTableStyle style,
  ) {
    final widgets = <Widget>[];
    for (var i = 0; i < rows.length; i++) {
      widgets.add(_buildRow(context, rows[i], i, ds, style));
    }
    return widgets;
  }

  Widget _buildRow(
    BuildContext context,
    T row,
    int index,
    TrTheme ds,
    TrTableStyle style,
  ) {
    final backgroundColor = index.isOdd
        ? style.zebraColor
        : style.tableBackgroundColor;

    final cells = <Widget>[];
    for (final column in columns) {
      cells.add(
        _wrapColumn(
          column,
          Padding(
            padding: style.cellPadding,
            child: Align(
              alignment: _alignmentFor(column.alignment),
              child: DefaultTextStyle(
                style: style.cellTextStyle,
                child: column.cellBuilder(context, row),
              ),
            ),
          ),
        ),
      );
    }

    final rowContent = Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: cells,
    );

    final hasRowTap = onRowTap != null;
    final decorated = Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        border: Border(bottom: BorderSide(color: style.borderColor)),
      ),
      child: hasRowTap
          ? _buildTappable(onTap: () => onRowTap!(row), child: rowContent)
          : rowContent,
    );

    return Semantics(container: true, child: decorated);
  }

  Widget _buildFooter(BuildContext context, TrTheme ds, TrTableStyle style) {
    final footerWidgets = footer!;
    final cells = <Widget>[];
    for (var i = 0; i < columns.length; i++) {
      final column = columns[i];
      cells.add(
        _wrapColumn(
          column,
          Padding(
            padding: style.cellPadding,
            child: Align(
              alignment: _alignmentFor(column.alignment),
              child: DefaultTextStyle(
                style: style.footerTextStyle,
                child: footerWidgets[i],
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      color: ds.colors.surfaceContainerHighest,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: cells,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Modo cards
  // ---------------------------------------------------------------------------

  Widget _buildCardsMode(
    BuildContext context,
    TrTheme ds,
    TrTableStyle style,
    BoxConstraints constraints,
  ) {
    final primaryColumn = columns.firstWhere(
      (c) => c.primary,
      orElse: () => columns.first,
    );
    final otherColumns = columns.where((c) => c != primaryColumn).toList();

    final children = <Widget>[
      if (caption != null)
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: ds.spacing.md,
            vertical: ds.spacing.sm,
          ),
          child: Text(caption!, style: style.captionTextStyle),
        ),
      if (rows.isEmpty)
        _buildEmptyState(context, ds, style)
      else
        for (var i = 0; i < rows.length; i++) ...[
          _buildCard(context, rows[i], primaryColumn, otherColumns, ds, style),
          if (i < rows.length - 1) SizedBox(height: style.cardsSpacing),
        ],
      if (footer != null) ...[
        SizedBox(height: style.cardsSpacing),
        _buildFooterCard(context, ds, style),
      ],
    ];

    final content = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: children,
    );

    if (constraints.hasBoundedHeight && constraints.maxHeight.isFinite) {
      return SingleChildScrollView(child: content);
    }
    return content;
  }

  Widget _buildCard(
    BuildContext context,
    T row,
    TrTableColumn<T> primaryColumn,
    List<TrTableColumn<T>> otherColumns,
    TrTheme ds,
    TrTableStyle style,
  ) {
    final primaryValue = primaryColumn.cellBuilder(context, row);

    final cardContent = Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: EdgeInsets.all(ds.spacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DefaultTextStyle(
              style: ds.typography.titleMedium.copyWith(
                fontWeight: FontWeight.w600,
                color: ds.colors.onSurface,
              ),
              child: primaryValue,
            ),
            if (otherColumns.isNotEmpty) ...[
              SizedBox(height: ds.spacing.md),
              for (var i = 0; i < otherColumns.length; i++) ...[
                _buildCardField(
                  context,
                  row,
                  otherColumns[i],
                  ds,
                  style,
                  i == otherColumns.length - 1,
                ),
              ],
            ],
          ],
        ),
      ),
    );

    final hasRowTap = onRowTap != null;
    if (!hasRowTap) {
      return cardContent;
    }

    return _buildTappable(
      onTap: () => onRowTap!(row),
      borderRadius: ds.borderRadius.sm,
      child: cardContent,
    );
  }

  Widget _buildCardField(
    BuildContext context,
    T row,
    TrTableColumn<T> column,
    TrTheme ds,
    TrTableStyle style,
    bool isLast,
  ) {
    final value = column.cellBuilder(context, row);
    final label = column.semanticLabel ?? column.label;

    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : ds.spacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: ds.typography.labelMedium.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(
            child: DefaultTextStyle(
              style: ds.typography.bodyMedium.copyWith(
                color: ds.colors.onSurface,
              ),
              child: value,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooterCard(
    BuildContext context,
    TrTheme ds,
    TrTableStyle style,
  ) {
    final footerWidgets = footer!;
    final fields = <Widget>[];
    for (var i = 0; i < columns.length; i++) {
      final widget = footerWidgets[i];
      if (widget is SizedBox && widget.child == null) {
        continue;
      }
      final column = columns[i];
      final label = column.semanticLabel ?? column.label;
      fields.add(
        Padding(
          padding: EdgeInsets.only(
            bottom: i == columns.length - 1 ? 0 : ds.spacing.sm,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 100,
                child: Text(
                  label,
                  style: ds.typography.labelMedium.copyWith(
                    color: ds.colors.onSurfaceVariant,
                  ),
                ),
              ),
              Expanded(
                child: DefaultTextStyle(
                  style: style.footerTextStyle,
                  child: widget,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: EdgeInsets.all(ds.spacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Resumo',
              style: ds.typography.labelLarge.copyWith(
                fontWeight: FontWeight.bold,
                color: ds.colors.onSurfaceVariant,
              ),
            ),
            if (fields.isNotEmpty) ...[
              SizedBox(height: ds.spacing.md),
              ...fields,
            ],
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Utilitários compartilhados
  // ---------------------------------------------------------------------------

  /// Envolve [child] em `SizedBox` (largura fixa) ou `Expanded` (flexível),
  /// garantindo que o filho direto do `Row` seja sempre um `Flexible`.
  Widget _wrapColumn(TrTableColumn<T> column, Widget child) {
    if (column.width != null) {
      return SizedBox(width: column.width, child: child);
    }
    return Expanded(flex: column.flex, child: child);
  }

  Alignment _alignmentFor(TrTableColumnAlignment alignment) {
    return switch (alignment) {
      TrTableColumnAlignment.center => Alignment.center,
      TrTableColumnAlignment.end => Alignment.centerRight,
      _ => Alignment.centerLeft,
    };
  }

  Widget _buildTappable({
    required VoidCallback onTap,
    required Widget child,
    BorderRadius? borderRadius,
  }) {
    return FocusableActionDetector(
      shortcuts: const <ShortcutActivator, Intent>{
        SingleActivator(LogicalKeyboardKey.enter): ActivateIntent(),
        SingleActivator(LogicalKeyboardKey.space): ActivateIntent(),
      },
      actions: <Type, Action<Intent>>{
        ActivateIntent: CallbackAction<ActivateIntent>(
          onInvoke: (ActivateIntent intent) {
            onTap();
            return null;
          },
        ),
      },
      child: InkWell(onTap: onTap, borderRadius: borderRadius, child: child),
    );
  }

  Widget _buildEmptyState(
    BuildContext context,
    TrTheme ds,
    TrTableStyle style,
  ) {
    if (emptyBuilder != null) {
      return emptyBuilder!(context, ds);
    }
    return Container(
      padding: EdgeInsets.all(ds.spacing.xl),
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
            style: style.emptyStateTextStyle.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
