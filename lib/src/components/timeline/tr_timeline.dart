import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/src/components/card/card.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

class TrTimelineItem {
  const TrTimelineItem({
    required this.title,
    required this.timestamp,
    required this.details,
    this.subtitle,
    this.accentColor,
  });

  final String title;
  final String timestamp;
  final String? subtitle;
  final List<String> details;
  final Color? accentColor;
}

/// Timeline nativa no estilo "delivery tracking" (conectores + indicador) com card.
class TrTimeline extends StatelessWidget {
  const TrTimeline({
    required this.items,
    super.key,
    this.padding = EdgeInsets.zero,
  });

  final List<TrTimelineItem> items;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    if (items.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: padding,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var index = 0; index < items.length; index++)
            _buildTile(ds, items[index], index == items.length - 1),
        ],
      ),
    );
  }

  Widget _buildTile(TrTheme ds, TrTimelineItem item, bool isLast) {
    final accent = item.accentColor ?? ds.colors.primary;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 16,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Container(
                    width: 12,
                    height: 12,
                    margin: const EdgeInsets.symmetric(vertical: 2),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: accent,
                      border: Border.all(color: ds.colors.surface, width: 2),
                    ),
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(width: 2, color: ds.colors.outlineVariant),
                  ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                left: ds.spacing.sm,
                bottom: isLast ? 0 : ds.spacing.md,
              ),
              child: TrCard(
                elevation: 0,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            item.title,
                            style: ds.typography.titleMedium.copyWith(
                              color: accent,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        Text(
                          item.timestamp,
                          style: ds.typography.bodySmall.copyWith(
                            color: ds.colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    if (item.subtitle?.trim().isNotEmpty ?? false) ...[
                      SizedBox(height: ds.spacing.xxs),
                      Text(
                        item.subtitle!,
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                    if (item.details.isNotEmpty) ...[
                      SizedBox(height: ds.spacing.sm),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          for (final line in item.details)
                            Padding(
                              padding: EdgeInsets.only(bottom: ds.spacing.xxs),
                              child: Text(line, style: ds.typography.bodySmall),
                            ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
