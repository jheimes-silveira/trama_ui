import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Grade responsiva nativa que calcula o número de colunas com base em
/// [minColumnWidth] e [maxColumns], mantendo todos os itens de cada linha
/// com a mesma altura.
class TrLayoutGrid extends StatelessWidget {
  const TrLayoutGrid({
    required this.children,
    super.key,
    this.minColumnWidth = 200,
    this.maxColumns,
    this.columnGap,
    this.rowGap,
    this.rowHeight,
  });

  final List<Widget> children;
  final double minColumnWidth;
  final int? maxColumns;
  final double? columnGap;
  final double? rowGap;
  final double? rowHeight;

  @override
  Widget build(BuildContext context) {
    if (children.isEmpty) return const SizedBox.shrink();

    final ds = TrTheme.of(context);
    final gap = columnGap ?? ds.spacing.md;
    final rGap = rowGap ?? ds.spacing.md;

    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = _computeColumns(constraints.maxWidth, gap);
        final rowCount = (children.length / columns).ceil();

        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var rowIndex = 0; rowIndex < rowCount; rowIndex++) ...[
              if (rowIndex > 0) SizedBox(height: rGap),
              _buildRow(rowIndex, columns, gap),
            ],
          ],
        );
      },
    );
  }

  Widget _buildRow(int rowIndex, int columns, double gap) {
    final start = rowIndex * columns;
    final rowWidget = Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var col = 0; col < columns; col++) ...[
          if (col > 0) SizedBox(width: gap),
          Expanded(
            child: start + col < children.length
                ? children[start + col]
                : const SizedBox.shrink(),
          ),
        ],
      ],
    );

    if (rowHeight != null) {
      return SizedBox(height: rowHeight, child: rowWidget);
    }

    return IntrinsicHeight(child: rowWidget);
  }

  int _computeColumns(double availableWidth, double gap) {
    if (!availableWidth.isFinite) {
      return maxColumns ?? children.length;
    }
    var columns = ((availableWidth + gap) / (minColumnWidth + gap)).floor();
    columns = columns.clamp(1, children.length);

    if (maxColumns != null) {
      columns = columns.clamp(1, maxColumns!);
    }

    return columns;
  }
}
