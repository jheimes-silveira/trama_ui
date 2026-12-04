import 'package:trama_ui/src/theme/tr_theme.dart';
import 'package:flutter/material.dart';

class TrMonthNavigation extends StatelessWidget {
  const TrMonthNavigation({
    super.key,
    required this.monthLabel,
    required this.onPrevious,
    required this.onNext,
  });

  final String monthLabel;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ds.spacing.md,
        vertical: ds.spacing.sm,
      ),
      decoration: BoxDecoration(
        color: ds.colors.surface,
        border: Border(
          bottom: BorderSide(color: ds.colors.outline.withValues(alpha: 0.3)),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            icon: Icon(Icons.chevron_left, color: ds.colors.onSurface),
            onPressed: onPrevious,
            iconSize: 28,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(
              minWidth: 44,
              minHeight: 44,
            ),
          ),
          SizedBox(width: ds.spacing.md),
          Text(
            monthLabel,
            style: ds.typography.titleMedium.copyWith(
              fontWeight: FontWeight.w600,
              color: ds.colors.onSurface,
            ),
          ),
          SizedBox(width: ds.spacing.md),
          IconButton(
            icon: Icon(Icons.chevron_right, color: ds.colors.onSurface),
            onPressed: onNext,
            iconSize: 28,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(
              minWidth: 44,
              minHeight: 44,
            ),
          ),
        ],
      ),
    );
  }
}
