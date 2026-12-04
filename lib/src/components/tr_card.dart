import 'package:trama_ui/src/theme/tr_theme.dart';
import 'package:flutter/material.dart';

class TrCard extends StatelessWidget {
  const TrCard({
    required this.child,
    super.key,
    this.onTap,
    this.padding,
    this.elevation,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? padding;
  final double? elevation;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: ds.colors.surface,
        borderRadius: ds.borderRadius.sm,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 3,
            offset: const Offset(0, 1),
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
        border: Border.all(
          color: ds.colors.outline,
        ),
      ),
      child: ClipRRect(
        borderRadius: ds.borderRadius.sm,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: padding ?? EdgeInsets.all(ds.spacing.md),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}
