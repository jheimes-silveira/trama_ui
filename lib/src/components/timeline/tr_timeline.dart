import 'package:trama_ui/trama_ui.dart';
import 'package:flutter/material.dart';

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

/// Timeline no estilo "delivery tracking" (conectores + indicador) com card.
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
      child: FixedTimeline.tileBuilder(
        theme: TimelineThemeData(
          nodePosition: 0,
          indicatorPosition: 0,
          connectorTheme: ConnectorThemeData(
            thickness: 2,
            color: ds.colors.outlineVariant,
          ),
        ),
        builder: TimelineTileBuilder.connected(
          itemCount: items.length,
          firstConnectorBuilder: (_) => const SizedBox.shrink(),
          lastConnectorBuilder: (_) => const SizedBox.shrink(),
          connectorBuilder: (context, index, _) {
            return const SolidLineConnector();
          },
          indicatorBuilder: (context, index) {
            final item = items[index];
            final accent = item.accentColor ?? ds.colors.primary;

            return Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Container(
                width: 12,
                height: 12,
                margin: const EdgeInsets.symmetric(vertical: 2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: accent,
                  border: Border.all(
                    color: ds.colors.surface,
                    width: 2,
                  ),
                ),
              ),
            );
          },
          contentsBuilder: (context, index) {
            final item = items[index];
            final accent = item.accentColor ?? ds.colors.primary;

            return Padding(
              padding: EdgeInsets.only(
                left: ds.spacing.sm,
                bottom: index == items.length - 1 ? 0 : ds.spacing.md,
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
                              padding: EdgeInsets.only(
                                bottom: ds.spacing.xxs,
                              ),
                              child: Text(
                                line,
                                style: ds.typography.bodySmall,
                              ),
                            ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
