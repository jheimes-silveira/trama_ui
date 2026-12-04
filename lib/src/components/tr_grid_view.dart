import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class TrGridView extends StatefulWidget {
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
    this.shrinkWrap = false,
    this.primary,
    this.reverse = false,
    this.clipBehavior = Clip.hardEdge,
  });

  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;

  final EdgeInsetsGeometry? padding;
  final int crossAxisCount;
  final double crossAxisSpacing;
  final double mainAxisSpacing;

  final ScrollController? controller;
  final ScrollPhysics? physics;
  final bool shrinkWrap;
  final bool? primary;
  final bool reverse;
  final Clip clipBehavior;

  @override
  State<TrGridView> createState() => _DSGridViewState();
}

class _DSGridViewState extends State<TrGridView>
    with SingleTickerProviderStateMixin {
  late AnimationController _revealController;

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
    if (widget.itemCount > 0) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _revealController.forward();
        }
      });
    }
  }

  @override
  void didUpdateWidget(TrGridView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.itemCount != widget.itemCount) {
      _revealController.duration = _durationFor(widget.itemCount);
      if (widget.itemCount == 0) {
        _revealController.reset();
      } else {
        _revealController.forward(from: 0);
      }
    }
  }

  @override
  void dispose() {
    _revealController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(),
      child: AlignedGridView.count(
        padding: widget.padding,
        crossAxisCount: widget.crossAxisCount,
        mainAxisSpacing: widget.mainAxisSpacing,
        crossAxisSpacing: widget.crossAxisSpacing,
        controller: widget.controller,
        physics: widget.physics ?? const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        primary: false,
        reverse: widget.reverse,
        clipBehavior: widget.clipBehavior,
        itemCount: widget.itemCount,
        itemBuilder: (context, index) {
          final child = widget.itemBuilder(context, index);
          if (widget.itemCount <= 0) {
            return child;
          }
          return _DSGridStaggeredItem(
            index: index,
            itemCount: widget.itemCount,
            animation: _revealController,
            child: child,
          );
        },
      ),
    );
  }
}

class _DSGridStaggeredItem extends StatelessWidget {
  const _DSGridStaggeredItem({
    required this.index,
    required this.itemCount,
    required this.animation,
    required this.child,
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
    final start = index * slot * 0.6; // Faster stagger overlap
    final end = (index + 1) * slot;

    return AnimatedBuilder(
      animation: animation,
      builder: (context, _) {
        final v = _intervalProgress(animation.value, start, end);
        return Opacity(
          opacity: v,
          child: Transform.translate(
            offset: Offset(0, (1 - v) * _slidePx),
            child: Transform.scale(
              scale: 0.96 + (v * 0.04),
              child: child,
            ),
          ),
        );
      },
    );
  }
}
