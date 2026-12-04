import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

/// Overview documentation page for the TrCard component.
class CardOverviewPage extends StatelessWidget {
  const CardOverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return SingleChildScrollView(
      padding: EdgeInsets.all(ds.spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(ds),
          SizedBox(height: ds.spacing.xl),
          _buildDefinition(ds),
          SizedBox(height: ds.spacing.xl),
          _buildAnatomy(ds),
          SizedBox(height: ds.spacing.xl),
          _buildWhenToUse(ds),
          SizedBox(height: ds.spacing.xl),
          _buildBestPractices(ds),
        ],
      ),
    );
  }

  Widget _buildHeader(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'TrCard',
          style: ds.typography.headlineMedium.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: ds.spacing.sm),
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: ds.spacing.md,
            vertical: ds.spacing.xs,
          ),
          decoration: BoxDecoration(
            color: ds.colors.primaryContainer,
            borderRadius: ds.borderRadius.sm,
          ),
          child: Text(
            'Container',
            style: ds.typography.labelMedium.copyWith(
              color: ds.colors.onPrimaryContainer,
            ),
          ),
        ),
        SizedBox(height: ds.spacing.md),
        Text(
          'TrCard is a versatile container component that displays content in a bordered, '
          'elevated surface. It supports tap interactions and customizable padding, making it '
          'ideal for displaying grouped content, list items, and interactive elements.',
          style: ds.typography.bodyLarge.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildDefinition(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Definition'),
        SizedBox(height: ds.spacing.md),
        Text(
          'A card is a sheet of material that serves as an entry point to more detailed '
          'information. Cards display content composed of different elements whose size or '
          'supported actions vary.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Key Characteristics',
                style: ds.typography.titleSmall.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: ds.spacing.sm),
              _buildBulletPoint(ds, 'Elevated surface with subtle shadow'),
              _buildBulletPoint(ds, 'Bordered container with rounded corners'),
              _buildBulletPoint(
                ds,
                'Supports tap interactions via onTap callback',
              ),
              _buildBulletPoint(ds, 'Customizable padding'),
              _buildBulletPoint(ds, 'Optional elevation control'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAnatomy(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Anatomy'),
        SizedBox(height: ds.spacing.md),
        Text(
          'The TrCard component consists of the following parts that work together '
          'to create a visually distinct container.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildAnatomyPart(
                ds,
                '1. Container',
                'The outer wrapper that provides the elevated surface with shadow and border.',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildAnatomyPart(
                ds,
                '2. ClipRRect',
                'Clips the content to match the rounded corners.',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildAnatomyPart(
                ds,
                '3. Material + InkWell',
                'Provides the ripple effect on tap interactions.',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildAnatomyPart(
                ds,
                '4. Padding',
                'Internal spacing around the content (defaults to ds.spacing.md).',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildAnatomyPart(
                ds,
                '5. Child Content',
                'The actual content displayed inside the card.',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAnatomyPart(TrTheme ds, String title, String description) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: ds.typography.titleSmall.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: ds.spacing.xxs),
                Text(
                  description,
                  style: ds.typography.bodySmall.copyWith(
                    color: ds.colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWhenToUse(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'When to Use'),
        SizedBox(height: ds.spacing.md),
        TrLayoutGrid(
          minColumnWidth: 250,
          children: [
            TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      TrIcon(TrIcons.checkCircle, color: ds.colors.success),
                      SizedBox(width: ds.spacing.sm),
                      Text(
                        'Use When',
                        style: ds.typography.titleSmall.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.sm),
                  _buildBulletPoint(
                    ds,
                    'Displaying grouped or related content',
                  ),
                  _buildBulletPoint(ds, 'Creating interactive list items'),
                  _buildBulletPoint(ds, 'Showing document summaries'),
                  _buildBulletPoint(
                    ds,
                    'Presenting action-oriented information',
                  ),
                ],
              ),
            ),
            TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      TrIcon(TrIcons.cancel, color: ds.colors.error),
                      SizedBox(width: ds.spacing.sm),
                      Text(
                        'Avoid When',
                        style: ds.typography.titleSmall.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.sm),
                  _buildBulletPoint(ds, 'Simple, non-interactive text display'),
                  _buildBulletPoint(
                    ds,
                    'Creating complex layouts (use containers)',
                  ),
                  _buildBulletPoint(ds, 'Displaying large data tables'),
                  _buildBulletPoint(ds, 'Simple decorative elements'),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildBestPractices(TrTheme ds) {
    final practices = [
      _buildBestPracticeCard(
        ds,
        'Content Hierarchy',
        'Use cards to group related content together. Keep the content focused on a single topic or action.',
      ),
      _buildBestPracticeCard(
        ds,
        'Consistent Padding',
        'Use the design system spacing tokens for consistent padding throughout your cards.',
      ),
      _buildBestPracticeCard(
        ds,
        'Interactive Feedback',
        'Always provide visual feedback when a card is tappable. Use hover states on web and ripple effects on mobile.',
      ),
      _buildBestPracticeCard(
        ds,
        'Elevation Usage',
        'Use elevation sparingly. Higher elevation should indicate higher importance or interactivity.',
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Best Practices'),
        SizedBox(height: ds.spacing.md),
        TrLayoutGrid(minColumnWidth: 250, children: practices),
      ],
    );
  }

  Widget _buildBestPracticeCard(TrTheme ds, String title, String description) {
    return TrCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: ds.typography.titleSmall.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: ds.spacing.xs),
          Text(
            description,
            style: ds.typography.bodyMedium.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(TrTheme ds, String title) {
    return Text(
      title,
      style: ds.typography.titleLarge.copyWith(fontWeight: FontWeight.bold),
    );
  }

  Widget _buildBulletPoint(TrTheme ds, String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.xxs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('• ', style: TextStyle(fontWeight: FontWeight.bold)),
          Expanded(child: Text(text, style: ds.typography.bodyMedium)),
        ],
      ),
    );
  }
}
