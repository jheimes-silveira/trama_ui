import 'package:trama_ui/trama_ui.dart';
import 'package:material_ui/material_ui.dart';

class TrEmptyState extends StatelessWidget {
  const TrEmptyState({
    required this.icon,
    required this.title,
    required this.description,
    super.key,
    this.iconSize = 120,
  });
  final TrIconData icon;
  final String title;
  final String description;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: ds.spacing.xl,
          vertical: ds.spacing.xxl,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(ds.spacing.xxl),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest.withValues(alpha: 0.4),
                shape: BoxShape.circle,
              ),
              child: TrIcon(
                icon,
                size: iconSize,
                color: ds.colors.primary.withValues(alpha: 0.6),
              ),
            ),
            SizedBox(height: ds.spacing.xxl),
            Text(
              title,
              style: ds.typography.headlineMedium.copyWith(
                fontWeight: FontWeight.w800,
                color: ds.colors.onSurface,
                letterSpacing: -0.5,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: ds.spacing.md),
            Text(
              description,
              style: ds.typography.bodyLarge.copyWith(
                color: ds.colors.onSurfaceVariant,
                height: 1.5,
                letterSpacing: 0.1,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
