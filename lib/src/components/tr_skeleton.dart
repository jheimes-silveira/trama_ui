import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class TrSkeleton extends StatelessWidget {
  const TrSkeleton({
    required this.child,
    super.key,
    this.enabled = true,
  }) : isSliver = false;

  const TrSkeleton.sliver({
    required this.child,
    super.key,
    this.enabled = true,
  }) : isSliver = true;

  final Widget child;
  final bool enabled;
  final bool isSliver;

  @override
  Widget build(BuildContext context) {
    if (isSliver) {
      return Skeletonizer.sliver(
        enabled: enabled,
        child: child,
      );
    }
    return Skeletonizer(
      enabled: enabled,
      child: child,
    );
  }
}
