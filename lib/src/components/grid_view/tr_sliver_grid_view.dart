import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

import 'rendering/render_sliver_tr_grid.dart';
import 'rendering/tr_grid_cell.dart';
import 'tr_grid_columns.dart';
import 'tr_grid_layout.dart';

/// A sliver that lays its children out as a dynamic grid, building them lazily
/// as they scroll into view.
///
/// Tiles either line up in rows ([TrGridLayout.rows], the default), each row as
/// tall as its tallest tile, or drop into the shortest column
/// ([TrGridLayout.masonry]). In both, a tile can span several columns through
/// [columnSpan].
///
/// Tiles are sized by their content: the grid gives each one its column width
/// and lets it choose its own height. There is no aspect ratio to tune and
/// nothing to cut off when a tile grows.
class TrSliverGridView extends StatefulWidget {
  /// Creates a sliver grid from an explicit list of [children].
  ///
  /// Every child is kept in memory, even while off screen; use
  /// [TrSliverGridView.builder] for long or unbounded lists.
  TrSliverGridView({
    super.key,
    required List<Widget> children,
    this.columns = const TrGridColumns.count(2),
    this.layout = const TrGridLayout.rows(),
    this.columnGap = 0.0,
    this.rowGap = 0.0,
    this.columnSpan,
    this.controller,
    this.addAutomaticKeepAlives = true,
    this.addRepaintBoundaries = true,
    this.addSemanticIndexes = true,
  }) : assert(columnGap >= 0),
       assert(rowGap >= 0),
       itemCount = children.length,
       itemBuilder = ((BuildContext context, int index) => children[index]),
       findItemIndexCallback = ((Key key) {
         final index = children.indexWhere((Widget child) => child.key == key);
         return index < 0 ? null : index;
       });

  /// Creates a sliver grid that builds its tiles on demand.
  ///
  /// [itemBuilder] is called only for the items near the viewport, with
  /// indices from 0 to [itemCount] - 1.
  const TrSliverGridView.builder({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    this.columns = const TrGridColumns.count(2),
    this.layout = const TrGridLayout.rows(),
    this.columnGap = 0.0,
    this.rowGap = 0.0,
    this.columnSpan,
    this.controller,
    this.findItemIndexCallback,
    this.addAutomaticKeepAlives = true,
    this.addRepaintBoundaries = true,
    this.addSemanticIndexes = true,
  }) : assert(itemCount >= 0),
       assert(columnGap >= 0),
       assert(rowGap >= 0);

  /// The number of items in the grid.
  final int itemCount;

  /// Builds the tile for an item.
  final IndexedWidgetBuilder itemBuilder;

  /// How many columns the grid has. Defaults to two.
  final TrGridColumns columns;

  /// How tiles are arranged along the main axis. Defaults to aligned rows.
  final TrGridLayout layout;

  /// The gap between neighbouring columns.
  final double columnGap;

  /// The gap between tiles along the main axis.
  final double rowGap;

  /// How many columns each item spans. Null means one column each.
  final TrGridSpanCallback? columnSpan;

  /// Scrolls the grid to a given item. See [TrGridController].
  final TrGridController? controller;

  /// Finds the current index of the tile whose widget has [Key] `key`, so the
  /// tile keeps its state when the items are reordered.
  final ChildIndexGetter? findItemIndexCallback;

  /// Whether to wrap each tile in an [AutomaticKeepAlive].
  final bool addAutomaticKeepAlives;

  /// Whether to wrap each tile in a [RepaintBoundary].
  final bool addRepaintBoundaries;

  /// Whether to wrap each tile in an [IndexedSemantics].
  final bool addSemanticIndexes;

  @override
  State<TrSliverGridView> createState() => _TrSliverGridViewState();
}

class _TrSliverGridViewState extends State<TrSliverGridView> {
  int _revealGeneration = 0;

  @override
  void initState() {
    super.initState();
    widget.controller?._attach(this);
  }

  @override
  void didUpdateWidget(TrSliverGridView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller?._detach(this);
      widget.controller?._attach(this);
    }
  }

  @override
  void dispose() {
    widget.controller?._detach(this);
    super.dispose();
  }

  RenderSliverMosaic? get _renderSliver {
    final renderObject = context.findRenderObject();
    return renderObject is RenderSliverMosaic ? renderObject : null;
  }

  Future<void> _reveal(
    int index, {
    required double alignment,
    Duration? duration,
    Curve curve = Curves.easeInOut,
  }) async {
    RangeError.checkValueInInterval(index, 0, widget.itemCount - 1, 'index');
    final generation = ++_revealGeneration;
    for (var attempt = 0; attempt < 6; attempt++) {
      if (!mounted || generation != _revealGeneration) {
        return;
      }
      final renderSliver = _renderSliver;
      final scrollable = Scrollable.maybeOf(context);
      if (renderSliver == null || scrollable == null) {
        return;
      }
      final location = await renderSliver.locate(index);
      if (location == null || !mounted || generation != _revealGeneration) {
        return;
      }
      final position = scrollable.position;
      if (attempt > 0 && position.userScrollDirection != ScrollDirection.idle) {
        return;
      }
      final target =
          (location.scrollOffset -
                  alignment * (position.viewportDimension - location.extent))
              .clamp(position.minScrollExtent, position.maxScrollExtent);
      if ((target - position.pixels).abs() < 0.5) {
        return;
      }
      if (duration != null && attempt == 0) {
        await position.animateTo(target, duration: duration, curve: curve);
        if (!mounted || generation != _revealGeneration) {
          return;
        }
        if ((position.pixels - target).abs() >= 0.5 && !position.atEdge) {
          return;
        }
      } else {
        position.jumpTo(target);
      }
      await SchedulerBinding.instance.endOfFrame;
    }
  }

  Widget _buildCell(BuildContext context, int index) {
    var child = widget.itemBuilder(context, index);
    final key = child.key;
    if (widget.addRepaintBoundaries) {
      child = RepaintBoundary(child: child);
    }
    if (widget.addSemanticIndexes) {
      child = IndexedSemantics(index: index, child: child);
    }
    return TrGridCell(
      key: key == null ? null : _TrGridCellKey(key),
      child: child,
    );
  }

  int? _findIndex(Key key) {
    final find = widget.findItemIndexCallback;
    if (find == null || key is! _TrGridCellKey) {
      return null;
    }
    return find(key.value);
  }

  @override
  Widget build(BuildContext context) {
    return _SliverTrGrid(
      delegate: SliverChildBuilderDelegate(
        _buildCell,
        childCount: widget.itemCount,
        findChildIndexCallback: widget.findItemIndexCallback == null
            ? null
            : _findIndex,
        addAutomaticKeepAlives: widget.addAutomaticKeepAlives,
        addRepaintBoundaries: false,
        addSemanticIndexes: false,
      ),
      columns: widget.columns,
      layout: widget.layout,
      columnGap: widget.columnGap,
      rowGap: widget.rowGap,
      itemCount: widget.itemCount,
      columnSpan: widget.columnSpan,
    );
  }
}

/// Scrolls a [TrGridView] or [TrSliverGridView] to one of its items.
///
/// Give it to a [TrSliverGridView] or [TrGridView], then call [jumpToIndex] or
/// [animateToIndex]. The grid measures every item up to the target first, so
/// the item lands exactly where asked even if it was never on screen.
class TrGridController {
  /// Creates a controller to give to a [TrSliverGridView] or [TrGridView].
  TrGridController();

  final List<_TrSliverGridViewState> _states = <_TrSliverGridViewState>[];

  _TrSliverGridViewState? get _state => _states.isEmpty ? null : _states.last;

  /// Whether a grid is currently using this controller.
  bool get isAttached => _states.isNotEmpty;

  void _attach(_TrSliverGridViewState state) {
    _states
      ..remove(state)
      ..add(state);
  }

  void _detach(_TrSliverGridViewState state) {
    _states.remove(state);
  }

  /// Scrolls, without animation, so item [index] is on screen.
  ///
  /// [alignment] places the item in the viewport: 0 at the leading edge, 1 at
  /// the trailing edge, 0.5 in the middle. Near the ends of the grid the
  /// scroll stops at the edge instead.
  Future<void> jumpToIndex(int index, {double alignment = 0.0}) {
    final state = _state;
    if (state == null) {
      return Future<void>.value();
    }
    return state._reveal(index, alignment: alignment);
  }

  /// Animates the grid so item [index] is on screen.
  Future<void> animateToIndex(
    int index, {
    required Duration duration,
    Curve curve = Curves.easeInOut,
    double alignment = 0.0,
  }) {
    final state = _state;
    if (state == null) {
      return Future<void>.value();
    }
    return state._reveal(
      index,
      alignment: alignment,
      duration: duration,
      curve: curve,
    );
  }
}

class _TrGridCellKey extends ValueKey<Key> {
  const _TrGridCellKey(super.value);
}

class _SliverTrGrid extends SliverMultiBoxAdaptorWidget {
  const _SliverTrGrid({
    required super.delegate,
    required this.columns,
    required this.layout,
    required this.columnGap,
    required this.rowGap,
    required this.itemCount,
    required this.columnSpan,
  });

  final TrGridColumns columns;
  final TrGridLayout layout;
  final double columnGap;
  final double rowGap;
  final int itemCount;
  final TrGridSpanCallback? columnSpan;

  @override
  RenderSliverMosaic createRenderObject(BuildContext context) {
    final element = context as SliverMultiBoxAdaptorElement;
    return RenderSliverMosaic(
      childManager: element,
      columns: columns,
      mosaicLayout: layout,
      columnGap: columnGap,
      rowGap: rowGap,
      itemCount: itemCount,
      columnSpan: columnSpan,
    );
  }

  @override
  void updateRenderObject(
    BuildContext context,
    RenderSliverMosaic renderObject,
  ) {
    renderObject
      ..columns = columns
      ..mosaicLayout = layout
      ..columnGap = columnGap
      ..rowGap = rowGap
      ..itemCount = itemCount
      ..columnSpan = columnSpan;
  }
}

/// Wraps each tile of a grid in a [RenderMosaicCell].
class TrGridCell extends SingleChildRenderObjectWidget {
  /// Creates a cell around [child].
  const TrGridCell({super.key, super.child});

  @override
  RenderMosaicCell createRenderObject(BuildContext context) =>
      RenderMosaicCell();
}
