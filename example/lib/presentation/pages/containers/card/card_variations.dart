import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

/// Variations documentation page for the TrCard component.
class CardVariationsPage extends StatefulWidget {
  const CardVariationsPage({super.key});

  @override
  State<CardVariationsPage> createState() => _CardVariationsPageState();
}

class _CardVariationsPageState extends State<CardVariationsPage> {
  int _tappedCount = 0;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return SingleChildScrollView(
      padding: EdgeInsets.all(ds.spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildBasicCard(ds),
          SizedBox(height: ds.spacing.xl),
          _buildInteractiveCard(ds),
          SizedBox(height: ds.spacing.xl),
          _buildDocumentCard(ds),
          SizedBox(height: ds.spacing.xl),
          _buildEventCard(ds),
          SizedBox(height: ds.spacing.xl),
          _buildStatCard(ds),
          SizedBox(height: ds.spacing.xl),
          _buildCustomPaddingCard(ds),
        ],
      ),
    );
  }

  Widget _buildBasicCard(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Basic Card'),
        SizedBox(height: ds.spacing.md),
        Text(
          'A simple card with default padding and styling.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Card Title', style: ds.typography.titleMedium),
              SizedBox(height: ds.spacing.xs),
              Text(
                'This is a basic card component with default styling. It includes a subtle border and shadow for visual separation.',
                style: ds.typography.bodyMedium.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: ds.spacing.md),
        _buildCodeSnippet(ds, '''
TrCard(
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text('Card Title'),
      Text('Card content description...'),
    ],
  ),
)
'''),
      ],
    );
  }

  Widget _buildInteractiveCard(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Interactive Card'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Cards can respond to user taps using the onTap callback. The entire card surface is tappable.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          onTap: () {
            setState(() => _tappedCount++);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Card tapped! (\$_tappedCount times)'),
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(borderRadius: ds.borderRadius.sm),
              ),
            );
          },
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: ds.colors.primaryContainer,
                  borderRadius: ds.borderRadius.md,
                ),
                child: TrIcon(
                  TrIcons.star,
                  size: 24,
                  color: ds.colors.onPrimaryContainer,
                ),
              ),
              SizedBox(width: ds.spacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Interactive Card', style: ds.typography.titleMedium),
                    SizedBox(height: ds.spacing.xxs),
                    Text(
                      'Tap anywhere on this card',
                      style: ds.typography.bodySmall.copyWith(
                        color: ds.colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              TrIcon(
                TrIcons.chevronRight,
                size: 24,
                color: ds.colors.onSurfaceVariant,
              ),
            ],
          ),
        ),
        SizedBox(height: ds.spacing.md),
        _buildCodeSnippet(ds, '''
TrCard(
  onTap: () {
    // Handle tap
  },
  child: Row(
    children: [
      Icon(Icons.star),
      Expanded(
        child: Column(
          children: [
            Text('Interactive Card'),
            Text('Tap anywhere'),
          ],
        ),
      ),
      Icon(Icons.chevron_right),
    ],
  ),
)
'''),
      ],
    );
  }

  Widget _buildDocumentCard(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Document Card'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Use this pattern for displaying document information with status indicators.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Row(
            children: [
              TrIcon(TrIcons.fileText, size: 32, color: ds.colors.primary),
              SizedBox(width: ds.spacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Document Card', style: ds.typography.titleMedium),
                    SizedBox(height: ds.spacing.xxs),
                    Text(
                      'lucrativa_2024.pdf',
                      style: ds.typography.bodySmall.copyWith(
                        color: ds.colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ds.spacing.sm,
                  vertical: ds.spacing.xxs,
                ),
                decoration: BoxDecoration(
                  color: ds.colors.successContainer,
                  borderRadius: ds.borderRadius.xs,
                ),
                child: Text(
                  'Approved',
                  style: ds.typography.labelSmall.copyWith(
                    color: ds.colors.onSuccessContainer,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: ds.spacing.md),
        _buildCodeSnippet(ds, '''
TrCard(
  child: Row(
    children: [
      TrIcon(TrIcons.fileText, size: 32),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Document Card'),
            Text('filename.pdf'),
          ],
        ),
      ),
      Container(
        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: ds.colors.successContainer,
          borderRadius: ds.borderRadius.xs,
        ),
        child: Text('Approved'),
      ),
    ],
  ),
)
'''),
      ],
    );
  }

  Widget _buildEventCard(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Event Card'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Use this pattern for displaying event or appointment information.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  TrIcon(TrIcons.calendar, size: 20, color: ds.colors.primary),
                  SizedBox(width: ds.spacing.sm),
                  Text('Event Details', style: ds.typography.titleSmall),
                ],
              ),
              SizedBox(height: ds.spacing.sm),
              Text(
                'Planning meeting for next quarter. Participants: accounting team.',
                style: ds.typography.bodyMedium.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
              SizedBox(height: ds.spacing.md),
              Row(
                children: [
                  TrIcon(
                    TrIcons.schedule,
                    size: 16,
                    color: ds.colors.onSurfaceVariant,
                  ),
                  SizedBox(width: ds.spacing.xxs),
                  Text(
                    '14:00 - 15:30',
                    style: ds.typography.bodySmall.copyWith(
                      color: ds.colors.onSurfaceVariant,
                    ),
                  ),
                  SizedBox(width: ds.spacing.lg),
                  TrIcon(
                    TrIcons.locationOn,
                    size: 16,
                    color: ds.colors.onSurfaceVariant,
                  ),
                  SizedBox(width: ds.spacing.xxs),
                  Text(
                    'Meeting Room A',
                    style: ds.typography.bodySmall.copyWith(
                      color: ds.colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: ds.spacing.md),
        _buildCodeSnippet(ds, '''
TrCard(
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          TrIcon(TrIcons.calendar),
          SizedBox(width: 8),
          Text('Event Details'),
        ],
      ),
      SizedBox(height: 8),
      Text('Event description...'),
      SizedBox(height: 16),
      Row(
        children: [
          TrIcon(TrIcons.schedule),
          Text('14:00 - 15:30'),
          SizedBox(width: 16),
          TrIcon(TrIcons.locationOn),
          Text('Meeting Room A'),
        ],
      ),
    ],
  ),
)
'''),
      ],
    );
  }

  Widget _buildStatCard(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Statistics Card'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Use this pattern for displaying key metrics and statistics.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          padding: EdgeInsets.all(ds.spacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: ds.colors.secondaryContainer,
                      borderRadius: ds.borderRadius.full,
                    ),
                    child: Center(
                      child: Text(
                        '\$',
                        style: ds.typography.titleSmall.copyWith(
                          color: ds.colors.onSecondaryContainer,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: ds.spacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Monthly Revenue',
                          style: ds.typography.bodyMedium,
                        ),
                        Text(
                          'May 2024',
                          style: ds.typography.bodySmall.copyWith(
                            color: ds.colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ds.spacing.md),
              Text(
                '\$125,450.00',
                style: ds.typography.headlineMedium.copyWith(
                  fontWeight: FontWeight.bold,
                  color: ds.colors.primary,
                ),
              ),
              SizedBox(height: ds.spacing.xs),
              Row(
                children: [
                  TrIcon(TrIcons.chartBar, size: 16, color: ds.colors.success),
                  SizedBox(width: ds.spacing.xxs),
                  Text(
                    '+12.5% from previous month',
                    style: ds.typography.bodySmall.copyWith(
                      color: ds.colors.success,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: ds.spacing.md),
        _buildCodeSnippet(ds, '''
TrCard(
  padding: EdgeInsets.all(ds.spacing.lg),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: ds.colors.secondaryContainer,
              borderRadius: ds.borderRadius.full,
            ),
            child: Center(child: Text('\$')),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Monthly Revenue'),
                Text('May 2024'),
              ],
            ),
          ),
        ],
      ),
      SizedBox(height: 16),
      Text('\$125,450.00', style: headlineMedium),
      Row(
        children: [
          Icon(Icons.bar_chart),
          Text('+12.5% from previous month'),
        ],
      ),
    ],
  ),
)
'''),
      ],
    );
  }

  Widget _buildCustomPaddingCard(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Custom Padding'),
        SizedBox(height: ds.spacing.md),
        Text(
          'You can customize the padding of the card content.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          padding: EdgeInsets.all(ds.spacing.lg),
          child: Text(
            'Card with custom padding (ds.spacing.lg on all sides). '
            'The padding controls the space between the card border and its content.',
            style: ds.typography.bodyMedium,
          ),
        ),
        SizedBox(height: ds.spacing.md),
        _buildCodeSnippet(ds, '''
// All sides
TrCard(
  padding: EdgeInsets.all(ds.spacing.lg),
  child: Text('Content'),
)

// Horizontal only
TrCard(
  padding: EdgeInsets.symmetric(horizontal: ds.spacing.lg),
  child: Text('Content'),
)

// Specific sides
TrCard(
  padding: EdgeInsets.only(
    left: ds.spacing.lg,
    right: ds.spacing.md,
    top: ds.spacing.sm,
    bottom: ds.spacing.sm,
  ),
  child: Text('Content'),
)
'''),
      ],
    );
  }

  Widget _buildSectionTitle(TrTheme ds, String title) {
    return Text(
      title,
      style: ds.typography.titleLarge.copyWith(fontWeight: FontWeight.bold),
    );
  }

  Widget _buildCodeSnippet(TrTheme ds, String code) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: ds.colors.surfaceContainerHighest,
        borderRadius: ds.borderRadius.sm,
      ),
      child: SelectableText(
        code.trim(),
        style: ds.typography.bodySmall.copyWith(
          fontFamily: 'monospace',
          color: ds.colors.onSurfaceVariant,
        ),
      ),
    );
  }
}
