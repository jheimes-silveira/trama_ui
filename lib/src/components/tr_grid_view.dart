import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';

import 'grid_view/rendering/render_sliver_tr_grid.dart';
import 'grid_view/tr_grid_columns.dart';
import 'grid_view/tr_grid_layout.dart';
import 'grid_view/tr_sliver_grid_view.dart';

export 'grid_view/rendering/render_sliver_tr_grid.dart' show TrGridSpanCallback;
export 'grid_view/tr_grid_columns.dart';
export 'grid_view/tr_grid_layout.dart';
export 'grid_view/tr_sliver_grid_view.dart'
    show TrGridController, TrSliverGridView;

/// A dynamic grid whose tiles size themselves — in aligned rows
/// ([TrGridLayout.rows]) or Pinterest-style masonry ([TrGridLayout.masonry]).
///
/// Rows grow to their tallest card, tiles can span several columns via
/// [columnSpan], columns can adapt automatically via [columns]
/// ([TrGridColumns.count], [TrGridColumns.minExtent], [TrGridColumns.maxExtent]),
/// and paging ([header], [footer], [onEndReached]) and jump-to-item
/// ([gridController]) are built in — with zero external dependencies beyond
/// Flutter.
///
/// * Use the default [TrGridView] constructor for finite grids embedded inside
///   scrollable parents (uses `shrinkWrap: true` and staggered reveal animation
///   by default for full backwards compatibility).
/// * Use [TrGridView.builder] for lazy, scrollable, paged or large grids
///   (`shrinkWrap: false` by default).
/// * Use [TrGridView.children] for short grids from an explicit list of widgets.
/// * Use [TrSliverGridView] inside a [CustomScrollView].
class TrGridView extends StatefulWidget {
  /// Creates a [TrGridView] suited for finite grids inside scrollable parents.
  ///
  /// Defaults to `shrinkWrap: true`, `physics: NeverScrollableScrollPhysics()`,
  /// and `enableStaggerAnimation: true` to preserve backwards compatibility.
  /// Set `shrinkWrap: false` or use [TrGridView.builder] for scrollable lazy
  /// grids.
  const TrGridView({
    required this.itemCount,
    required this.itemBuilder,
    super.key,
    this.padding,
    this.crossAxisCount = 2,
    this.crossAxisSpacing = 0,
    this.mainAxisSpacing = 0,
    this.controller,
    this.physics,
    this.shrinkWrap = true,
    this.primary,
    this.reverse = false,
    this.clipBehavior = Clip.hardEdge,
    this.columns,
    this.layout = const TrGridLayout.rows(),
    this.columnSpan,
    this.header,
    this.footer,
    this.onEndReached,
    this.endReachedThreshold = 400.0,
    this.endReachedKey,
    this.gridController,
    this.findItemIndexCallback,
    this.scrollDirection = Axis.vertical,
    this.addAutomaticKeepAlives = true,
    this.addRepaintBoundaries = true,
    this.addSemanticIndexes = true,
    this.keyboardDismissBehavior,
    this.dragStartBehavior = DragStartBehavior.start,
    this.restorationId,
    this.enableStaggerAnimation = true,
  }) : assert(itemCount >= 0),
       assert(crossAxisCount > 0),
       assert(crossAxisSpacing >= 0),
       assert(mainAxisSpacing >= 0),
       assert(endReachedThreshold >= 0);

  /// Creates a lazy, scrollable [TrGridView] that builds tiles on demand.
  ///
  /// Ideal for long or paged lists with [onEndReached], [header], [footer],
  /// and [gridController] (`jumpToIndex` / `animateToIndex`).
  const TrGridView.builder({
    required this.itemCount,
    required this.itemBuilder,
    super.key,
    this.columns,
    this.crossAxisCount = 2,
    this.layout = const TrGridLayout.rows(),
    this.crossAxisSpacing = 0,
    this.mainAxisSpacing = 0,
    this.columnSpan,
    this.header,
    this.footer,
    this.onEndReached,
    this.endReachedThreshold = 400.0,
    this.endReachedKey,
    this.gridController,
    this.findItemIndexCallback,
    this.controller,
    this.scrollDirection = Axis.vertical,
    this.reverse = false,
    this.primary,
    this.physics,
    this.shrinkWrap = false,
    this.padding,
    this.addAutomaticKeepAlives = true,
    this.addRepaintBoundaries = true,
    this.addSemanticIndexes = true,
    this.keyboardDismissBehavior,
    this.dragStartBehavior = DragStartBehavior.start,
    this.restorationId,
    this.clipBehavior = Clip.hardEdge,
    this.enableStaggerAnimation = false,
  }) : assert(itemCount >= 0),
       assert(crossAxisCount > 0),
       assert(crossAxisSpacing >= 0),
       assert(mainAxisSpacing >= 0),
       assert(endReachedThreshold >= 0);

  /// Creates a [TrGridView] from an explicit list of [children].
  ///
  /// Every child is kept in memory; use [TrGridView.builder] for long or paged
  /// lists.
  TrGridView.children({
    required List<Widget> children,
    super.key,
    this.columns,
    this.crossAxisCount = 2,
    this.layout = const TrGridLayout.rows(),
    this.crossAxisSpacing = 0,
    this.mainAxisSpacing = 0,
    this.columnSpan,
    this.header,
    this.footer,
    this.onEndReached,
    this.endReachedThreshold = 400.0,
    this.endReachedKey,
    this.gridController,
    this.controller,
    this.scrollDirection = Axis.vertical,
    this.reverse = false,
    this.primary,
    this.physics,
    this.shrinkWrap = true,
    this.padding,
    this.addAutomaticKeepAlives = true,
    this.addRepaintBoundaries = true,
    this.addSemanticIndexes = true,
    this.keyboardDismissBehavior,
    this.dragStartBehavior = DragStartBehavior.start,
    this.restorationId,
    this.clipBehavior = Clip.hardEdge,
    this.enableStaggerAnimation = true,
  }) : assert(crossAxisCount > 0),
       assert(crossAxisSpacing >= 0),
       assert(mainAxisSpacing >= 0),
       assert(endReachedThreshold >= 0),
       itemCount = children.length,
       itemBuilder = ((BuildContext context, int index) => children[index]),
       findItemIndexCallback = ((Key key) {
         final index = children.indexWhere((Widget child) => child.key == key);
         return index < 0 ? null : index;
       });

  /// The number of items in the grid.
  final int itemCount;

  /// Builds the tile for an item.
  final IndexedWidgetBuilder itemBuilder;

  /// Space around the header, tiles and footer.
  final EdgeInsetsGeometry? padding;

  /// Fixed number of columns when [columns] is not provided. Defaults to 2.
  final int crossAxisCount;

  /// Responsive or fixed column strategy. When provided, takes precedence over
  /// [crossAxisCount].
  final TrGridColumns? columns;

  /// How tiles are arranged along the main axis. Defaults to aligned rows
  /// ([TrGridLayout.rows]).
  final TrGridLayout layout;

  /// The gap between neighbouring columns.
  final double crossAxisSpacing;

  /// The gap between tiles along the main axis.
  final double mainAxisSpacing;

  /// How many columns each item spans. Null means one column each.
  final TrGridSpanCallback? columnSpan;

  /// A full-width widget before the tiles, scrolling with them.
  final Widget? header;

  /// A full-width widget after the tiles, scrolling with them.
  final Widget? footer;

  /// Called when the view comes within [endReachedThreshold] of the end, once
  /// per approach.
  final VoidCallback? onEndReached;

  /// Distance from the end, in logical pixels, that triggers [onEndReached].
  final double endReachedThreshold;

  /// Identifies the current dataset (e.g. search query or filter). Changing it
  /// re-arms [onEndReached] even when [itemCount] stays the same.
  final Object? endReachedKey;

  /// Controller to jump or animate to any item by index.
  final TrGridController? gridController;

  /// Finds the current index of the tile whose widget has [Key] `key`, so the
  /// tile keeps its state when items are reordered.
  final ChildIndexGetter? findItemIndexCallback;

  /// Controls the scroll position of the grid.
  final ScrollController? controller;

  /// The axis the grid scrolls along.
  final Axis scrollDirection;

  /// How the grid responds to user input.
  final ScrollPhysics? physics;

  /// Whether the grid sizes itself to its content along the main axis.
  final bool shrinkWrap;

  /// Whether this is the primary scroll view.
  final bool? primary;

  /// Whether the grid scrolls from the end towards the start.
  final bool reverse;

  /// See [ScrollView.clipBehavior].
  final Clip clipBehavior;

  /// Whether to wrap each tile in an [AutomaticKeepAlive].
  final bool addAutomaticKeepAlives;

  /// Whether to wrap each tile in a [RepaintBoundary].
  final bool addRepaintBoundaries;

  /// Whether to wrap each tile in an [IndexedSemantics].
  final bool addSemanticIndexes;

  /// How the grid dismisses the keyboard.
  final ScrollViewKeyboardDismissBehavior? keyboardDismissBehavior;

  /// See [ScrollView.dragStartBehavior].
  final DragStartBehavior dragStartBehavior;

  /// Restores the scroll offset.
  final String? restorationId;

  /// Whether to animate tiles with a staggered reveal on mount / count change.
  final bool enableStaggerAnimation;

  @override
  State<TrGridView> createState() => _TrGridViewState();
}

class _TrGridViewState extends State<TrGridView>
    with SingleTickerProviderStateMixin {
  late AnimationController _revealController;

  int? _endReachedAt;
  ScrollableState? _scrollable;
  bool _endCheckScheduled = false;
  final GlobalKey _gridKey = GlobalKey();

  static Duration _durationFor(int count) {
    if (count <= 0) {
      return const Duration(milliseconds: 1);
    }
    return Duration(milliseconds: 280 + count.clamp(1, 32) * 40);
  }

  @override
  void initState() {
    super.initState();
    _revealController = AnimationController(
      vsync: this,
      duration: _durationFor(widget.itemCount),
    );
    if (widget.enableStaggerAnimation && widget.itemCount > 0) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _revealController.forward();
        }
      });
    } else {
      _revealController.value = 1.0;
    }
  }

  @override
  void didUpdateWidget(TrGridView oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.enableStaggerAnimation) {
      if (oldWidget.itemCount != widget.itemCount ||
          !oldWidget.enableStaggerAnimation) {
        _revealController.duration = _durationFor(widget.itemCount);
        if (widget.itemCount == 0) {
          _revealController.reset();
        } else {
          _revealController.forward(from: 0);
        }
      }
    } else {
      _revealController.value = 1.0;
    }

    final listChanged =
        widget.endReachedKey != oldWidget.endReachedKey ||
        widget.itemCount != oldWidget.itemCount;
    if (listChanged) {
      _endReachedAt = null;
    }
    if (widget.onEndReached != null &&
        (listChanged || oldWidget.onEndReached == null)) {
      _scheduleEndCheck();
    }
  }

  @override
  void dispose() {
    _revealController.dispose();
    super.dispose();
  }

  void _scheduleEndCheck() {
    if (_endCheckScheduled) {
      return;
    }
    _endCheckScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _endCheckScheduled = false;
      final position = _scrollable?.position;
      if (mounted && position != null) {
        _checkEnd(position);
      }
    });
  }

  bool _handleNotification(Notification notification) {
    if (notification is ScrollUpdateNotification && notification.depth == 0) {
      _checkEnd(notification.metrics);
    } else if (notification is ScrollMetricsNotification &&
        notification.depth == 0) {
      _checkEnd(notification.metrics);
    }
    return false;
  }

  void _checkEnd(ScrollMetrics metrics) {
    if (!metrics.hasContentDimensions || !metrics.hasPixels) {
      return;
    }
    if (metrics.extentAfter > widget.endReachedThreshold) {
      _endReachedAt = null;
      return;
    }
    final onEndReached = widget.onEndReached;
    if (onEndReached == null ||
        widget.itemCount == 0 ||
        _endReachedAt == widget.itemCount) {
      return;
    }
    _endReachedAt = widget.itemCount;
    onEndReached();
  }

  Widget _buildItem(BuildContext context, int index) {
    final child = widget.itemBuilder(context, index);
    if (!widget.enableStaggerAnimation || widget.itemCount <= 0) {
      return child;
    }
    return _TrGridStaggeredItem(
      key: child.key,
      index: index,
      itemCount: widget.itemCount,
      animation: _revealController,
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final effectiveColumns =
        widget.columns ?? TrGridColumns.count(widget.crossAxisCount);

    final grid = TrSliverGridView.builder(
      key: _gridKey,
      itemCount: widget.itemCount,
      itemBuilder: _buildItem,
      columns: effectiveColumns,
      layout: widget.layout,
      columnGap: widget.crossAxisSpacing,
      rowGap: widget.mainAxisSpacing,
      columnSpan: widget.columnSpan,
      controller: widget.gridController,
      findItemIndexCallback: widget.findItemIndexCallback,
      addAutomaticKeepAlives: widget.addAutomaticKeepAlives,
      addRepaintBoundaries: widget.addRepaintBoundaries,
      addSemanticIndexes: widget.addSemanticIndexes,
    );

    final header = widget.header;
    final footer = widget.footer;
    Widget sliver = header == null && footer == null
        ? grid
        : SliverMainAxisGroup(
            slivers: <Widget>[
              if (header != null) SliverToBoxAdapter(child: header),
              grid,
              if (footer != null) SliverToBoxAdapter(child: footer),
            ],
          );

    var padding = widget.padding;
    if (padding == null && !widget.shrinkWrap) {
      final mediaQuery = MediaQuery.maybeOf(context);
      if (mediaQuery != null) {
        final horizontal = mediaQuery.padding.copyWith(top: 0.0, bottom: 0.0);
        final vertical = mediaQuery.padding.copyWith(left: 0.0, right: 0.0);
        final scrollsVertically = widget.scrollDirection == Axis.vertical;
        padding = scrollsVertically ? vertical : horizontal;
        sliver = MediaQuery(
          data: mediaQuery.copyWith(
            padding: scrollsVertically ? horizontal : vertical,
          ),
          child: sliver,
        );
      }
    }
    if (padding != null) {
      sliver = SliverPadding(padding: padding, sliver: sliver);
    }

    final effectivePhysics =
        widget.physics ??
        (widget.shrinkWrap ? const NeverScrollableScrollPhysics() : null);
    final effectivePrimary =
        widget.primary ?? (widget.shrinkWrap ? false : null);

    return NotificationListener<Notification>(
      onNotification: _handleNotification,
      child: CustomScrollView(
        scrollDirection: widget.scrollDirection,
        reverse: widget.reverse,
        controller: widget.controller,
        primary: effectivePrimary,
        physics: effectivePhysics,
        shrinkWrap: widget.shrinkWrap,
        semanticChildCount: widget.itemCount,
        dragStartBehavior: widget.dragStartBehavior,
        keyboardDismissBehavior: widget.keyboardDismissBehavior,
        restorationId: widget.restorationId,
        clipBehavior: widget.clipBehavior,
        slivers: <Widget>[
          Builder(
            builder: (BuildContext context) {
              _scrollable = Scrollable.maybeOf(context);
              return sliver;
            },
          ),
        ],
      ),
    );
  }
}

class _TrGridStaggeredItem extends StatelessWidget {
  const _TrGridStaggeredItem({
    required this.index,
    required this.itemCount,
    required this.animation,
    required this.child,
    super.key,
  });

  static const double _slidePx = 10;

  final int index;
  final int itemCount;
  final Animation<double> animation;
  final Widget child;

  static double _intervalProgress(double v, double start, double end) {
    if (v <= start) return 0;
    if (v >= end) return 1;
    return Curves.easeOutQuint.transform((v - start) / (end - start));
  }

  @override
  Widget build(BuildContext context) {
    final n = itemCount;
    final slot = n <= 0 ? 1.0 : 1.0 / n;
    final start = index * slot * 0.6;
    final end = (index + 1) * slot;

    return AnimatedBuilder(
      animation: animation,
      builder: (context, _) {
        final v = _intervalProgress(animation.value, start, end);
        return Opacity(
          opacity: v,
          child: Transform.translate(
            offset: Offset(0, (1 - v) * _slidePx),
            child: Transform.scale(scale: 0.96 + (v * 0.04), child: child),
          ),
        );
      },
    );
  }
}
