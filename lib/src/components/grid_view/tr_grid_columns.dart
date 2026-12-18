import 'package:flutter/foundation.dart';

/// How many columns a [TrGridView] or [TrSliverGridView] splits its cross axis into.
///
/// The count is resolved on every layout from the cross-axis extent the grid
/// is given, so a grid inside a resizable window or a split pane picks its
/// column count from the space it actually has, not from the screen size.
///
/// "Extent" is measured along the cross axis: the width of a tile in a
/// vertical grid, its height in a horizontal one.
@immutable
sealed class TrGridColumns {
  const TrGridColumns();

  /// Always exactly [count] columns.
  const factory TrGridColumns.count(int count) = TrGridFixedColumns;

  /// As many columns as fit while keeping every tile at least [minExtent]
  /// wide, capped at [maxCount].
  ///
  /// Use it when a tile has a minimum readable width — below it, content
  /// starts wrapping or truncating — and more columns only make sense while
  /// there is room for them.
  const factory TrGridColumns.minExtent(double minExtent, {int? maxCount}) =
      TrGridMinExtentColumns;

  /// The fewest columns that keep every tile at most [maxExtent] wide.
  ///
  /// Use it when tiles should not grow past a comfortable width, and a wider
  /// grid should gain columns instead.
  const factory TrGridColumns.maxExtent(double maxExtent) =
      TrGridMaxExtentColumns;

  /// Resolves the number of columns for a cross axis of [crossAxisExtent],
  /// with [gap] between neighbouring columns. Always at least 1.
  int resolve(double crossAxisExtent, double gap);
}

/// A fixed number of columns. See [TrGridColumns.count].
final class TrGridFixedColumns extends TrGridColumns {
  /// Creates a fixed column count.
  const TrGridFixedColumns(this.count) : assert(count > 0);

  /// The number of columns.
  final int count;

  @override
  int resolve(double crossAxisExtent, double gap) => count;

  @override
  bool operator ==(Object other) =>
      other is TrGridFixedColumns && other.count == count;

  @override
  int get hashCode => count.hashCode;

  @override
  String toString() => 'TrGridColumns.count($count)';
}

/// Columns derived from a minimum tile extent. See [TrGridColumns.minExtent].
final class TrGridMinExtentColumns extends TrGridColumns {
  /// Creates columns that keep tiles at least [minExtent] wide.
  const TrGridMinExtentColumns(this.minExtent, {this.maxCount})
    : assert(minExtent > 0),
      assert(maxCount == null || maxCount > 0);

  /// The smallest extent a tile may have.
  final double minExtent;

  /// The largest number of columns, however much room there is.
  final int? maxCount;

  @override
  int resolve(double crossAxisExtent, double gap) {
    final fit =
        ((crossAxisExtent + gap) / (minExtent + gap) + precisionErrorTolerance)
            .floor();
    final count = fit < 1 ? 1 : fit;
    final cap = maxCount;
    return cap != null && count > cap ? cap : count;
  }

  @override
  bool operator ==(Object other) =>
      other is TrGridMinExtentColumns &&
      other.minExtent == minExtent &&
      other.maxCount == maxCount;

  @override
  int get hashCode => Object.hash(minExtent, maxCount);

  @override
  String toString() =>
      'TrGridColumns.minExtent($minExtent, maxCount: $maxCount)';
}

/// Columns derived from a maximum tile extent. See [TrGridColumns.maxExtent].
final class TrGridMaxExtentColumns extends TrGridColumns {
  /// Creates columns that keep tiles at most [maxExtent] wide.
  const TrGridMaxExtentColumns(this.maxExtent) : assert(maxExtent > 0);

  /// The largest extent a tile may have.
  final double maxExtent;

  @override
  int resolve(double crossAxisExtent, double gap) {
    final count =
        ((crossAxisExtent + gap) / (maxExtent + gap) - precisionErrorTolerance)
            .ceil();
    return count < 1 ? 1 : count;
  }

  @override
  bool operator ==(Object other) =>
      other is TrGridMaxExtentColumns && other.maxExtent == maxExtent;

  @override
  int get hashCode => maxExtent.hashCode;

  @override
  String toString() => 'TrGridColumns.maxExtent($maxExtent)';
}
