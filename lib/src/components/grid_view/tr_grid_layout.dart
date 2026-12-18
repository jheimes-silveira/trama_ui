import 'package:flutter/foundation.dart';

/// How a [TrGridView] or [TrSliverGridView] arranges its tiles along the main axis.
@immutable
sealed class TrGridLayout {
  const TrGridLayout();

  /// Tiles fill rows from the start edge; each row is as tall as its tallest
  /// tile, so tiles in the same row line up.
  ///
  /// [fit] decides what the shorter tiles in a row do with the spare room.
  /// A tile spanning more columns than are left in the current row moves to
  /// the next one.
  const factory TrGridLayout.rows({TrGridRowFit fit}) = TrGridRowsLayout;

  /// Every tile keeps its own height and drops into the column that ends
  /// first — the Pinterest-style arrangement.
  ///
  /// A tile spanning several columns takes the run of columns whose tallest
  /// column ends first, leftmost on ties.
  const factory TrGridLayout.masonry() = TrGridMasonryLayout;
}

/// Rows of aligned tiles. See [TrGridLayout.rows].
final class TrGridRowsLayout extends TrGridLayout {
  /// Creates a rows layout.
  const TrGridRowsLayout({this.fit = TrGridRowFit.stretch});

  /// What a tile shorter than its row does with the spare room.
  final TrGridRowFit fit;

  @override
  bool operator ==(Object other) =>
      other is TrGridRowsLayout && other.fit == fit;

  @override
  int get hashCode => fit.hashCode;

  @override
  String toString() => 'TrGridLayout.rows(fit: ${fit.name})';
}

/// Columns of free-height tiles. See [TrGridLayout.masonry].
final class TrGridMasonryLayout extends TrGridLayout {
  /// Creates a masonry layout.
  const TrGridMasonryLayout();

  @override
  bool operator ==(Object other) => other is TrGridMasonryLayout;

  @override
  int get hashCode => (TrGridMasonryLayout).hashCode;

  @override
  String toString() => 'TrGridLayout.masonry()';
}

/// What a tile shorter than its row does with the spare room, in
/// [TrGridLayout.rows].
enum TrGridRowFit {
  /// The tile grows to the height of the row, so every tile in a row has the
  /// same height. The usual choice for cards with a background or border.
  stretch,

  /// The tile keeps its height and sits at the start of the row.
  start,

  /// The tile keeps its height and sits in the middle of the row.
  center,

  /// The tile keeps its height and sits at the end of the row.
  end,
}
