import 'package:trama_ui/src/theme/tr_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_layout_grid/flutter_layout_grid.dart';

class TrLayoutGrid extends StatelessWidget {
  const TrLayoutGrid({
    required this.children,
    super.key,
    this.minColumnWidth = 200,
    this.maxColumns,
    this.columnGap,
    this.rowGap,
    this.rowHeight = auto,
  });

  final List<Widget> children;
  final double minColumnWidth;
  final int? maxColumns;
  final double? columnGap;
  final double? rowGap;
  final IntrinsicContentTrackSize rowHeight;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final gap = columnGap ?? ds.spacing.md;
    final rGap = rowGap ?? ds.spacing.md;

    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = _computeColumns(constraints.maxWidth, gap);
        final rows = (children.length / columns).ceil();

        return LayoutGrid(
          columnSizes: List.filled(columns, 1.fr),
          rowSizes: List.filled(rows, rowHeight),
          columnGap: gap,
          rowGap: rGap,
          children: [
            for (final child in children) SizedBox.expand(child: child),
          ],
        );
      },
    );
  }

  int _computeColumns(double availableWidth, double gap) {
    var columns = ((availableWidth + gap) / (minColumnWidth + gap)).floor();
    columns = columns.clamp(1, children.length);

    if (maxColumns != null) {
      columns = columns.clamp(1, maxColumns!);
    }

    return columns;
  }
}
