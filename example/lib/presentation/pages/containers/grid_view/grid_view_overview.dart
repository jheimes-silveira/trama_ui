import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

/// Overview documentation page for the TrGridView component.
class GridViewOverviewPage extends StatelessWidget {
  const GridViewOverviewPage({super.key});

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
          'TrGridView',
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
            'Layout • Animation',
            style: ds.typography.labelMedium.copyWith(
              color: ds.colors.onPrimaryContainer,
            ),
          ),
        ),
        SizedBox(height: ds.spacing.md),
        Text(
          'TrGridView is a responsive grid component with staggered reveal animations. '
          'It uses an aligned grid layout with configurable cross-axis count and spacing, '
          'providing an elegant entrance animation for grid items.',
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
          'A grid view is a layout component that arranges items in a grid of rows and columns. '
          'TrGridView provides a staggered reveal animation where items animate in sequence, '
          'creating a polished visual experience.',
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
              _buildBulletPoint(
                ds,
                'Aligned grid layout with configurable columns',
              ),
              _buildBulletPoint(ds, 'Staggered reveal animation for items'),
              _buildBulletPoint(
                ds,
                'Customizable spacing (cross-axis and main-axis)',
              ),
              _buildBulletPoint(ds, 'Built-in scroll behavior control'),
              _buildBulletPoint(ds, 'Responsive to different screen sizes'),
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
          'The TrGridView component consists of the following parts:',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildAnatomyPart(
                ds,
                '1. ConstrainedBox',
                'Sets up height constraints for the grid container.',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildAnatomyPart(
                ds,
                '2. AlignedGridView.count',
                'The underlying grid implementation with configurable columns and spacing.',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildAnatomyPart(
                ds,
                '3. AnimationController',
                'Controls the staggered reveal animation timing based on item count.',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildAnatomyPart(
                ds,
                '4. _DSGridStaggeredItem',
                'Wrapper that applies opacity, translate, and scale animations to each item.',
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
                    'Displaying product catalogs or collections',
                  ),
                  _buildBulletPoint(ds, 'Creating image galleries'),
                  _buildBulletPoint(ds, 'Showing dashboard widgets'),
                  _buildBulletPoint(ds, 'Building card-based layouts'),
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
                  _buildBulletPoint(ds, 'Large datasets (use pagination)'),
                  _buildBulletPoint(ds, 'Complex master-detail layouts'),
                  _buildBulletPoint(ds, 'Inline editing within cells'),
                  _buildBulletPoint(ds, 'Fixed-height row requirements'),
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
        'Animation Duration',
        'The animation duration scales with item count. For grids with many items, consider loading fewer items initially.',
      ),
      _buildBestPracticeCard(
        ds,
        'Spacing Consistency',
        'Use design system spacing tokens (ds.spacing) for consistent gaps between items.',
      ),
      _buildBestPracticeCard(
        ds,
        'Responsive Columns',
        'Adjust crossAxisCount based on screen width using LayoutBuilder for optimal layouts.',
      ),
      _buildBestPracticeCard(
        ds,
        'Empty State',
        'Handle the empty state case to avoid showing a grid with zero items animating.',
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
          Text('• ', style: const TextStyle(fontWeight: FontWeight.bold)),
          Expanded(child: Text(text, style: ds.typography.bodyMedium)),
        ],
      ),
    );
  }
}
