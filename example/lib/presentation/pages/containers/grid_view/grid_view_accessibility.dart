import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Accessibility documentation page for the TrGridView component.
class GridViewAccessibilityPage extends StatelessWidget {
  const GridViewAccessibilityPage({super.key});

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
          _buildSemanticStructure(ds),
          SizedBox(height: ds.spacing.xl),
          _buildKeyboardNavigation(ds),
          SizedBox(height: ds.spacing.xl),
          _buildScreenReader(ds),
          SizedBox(height: ds.spacing.xl),
          _buildMotionConsiderations(ds),
        ],
      ),
    );
  }

  Widget _buildHeader(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Accessibility',
          style: ds.typography.headlineMedium.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: ds.spacing.sm),
        Text(
          'TrGridView is built with accessibility in mind, but certain considerations '
          'should be taken when implementing grid-based layouts.',
          style: ds.typography.bodyLarge.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildSemanticStructure(TrTheme ds) {
    return ComponentSection(
      title: 'Semantic Structure',
      description:
          'Grid items should have proper semantic meaning for assistive technologies.',
      child: TrLayoutGrid(
        minColumnWidth: 300,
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
                      'Semantically Meaningful Content',
                      style: ds.typography.titleSmall.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: ds.spacing.sm),
                Text(
                  'Grid items should contain meaningful content that can be '
                  'understood by screen readers, not just decorative visuals.',
                  style: ds.typography.bodySmall.copyWith(
                    color: ds.colors.onSurfaceVariant,
                  ),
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
                    TrIcon(TrIcons.checkCircle, color: ds.colors.success),
                    SizedBox(width: ds.spacing.sm),
                    Text(
                      'Descriptive Labels',
                      style: ds.typography.titleSmall.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: ds.spacing.sm),
                Text(
                  'Use semanticTextFraction or accessibilityLabel on interactive '
                  'elements to provide clear descriptions.',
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

  Widget _buildKeyboardNavigation(TrTheme ds) {
    return ComponentSection(
      title: 'Keyboard Navigation',
      description:
          'Ensure grid content is navigable via keyboard for power users.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UsageRule(
            rule: 'Tab Navigation',
            description:
                'Each interactive element in the grid should be reachable via Tab key.',
          ),
          SizedBox(height: ds.spacing.sm),
          UsageRule(
            rule: 'Arrow Keys',
            description:
                'Consider implementing arrow key navigation within the grid for dense content.',
          ),
          SizedBox(height: ds.spacing.sm),
          UsageRule(
            rule: 'Focus Indicators',
            description:
                'Ensure visible focus indicators on interactive elements. Use '
                'Focus or TrFocusable for custom widgets.',
          ),
        ],
      ),
    );
  }

  Widget _buildScreenReader(TrTheme ds) {
    return ComponentSection(
      title: 'Screen Reader Support',
      description:
          'Recommendations for making grid content accessible to screen reader users.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TrCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Grid Layout Announcements',
                  style: ds.typography.titleSmall.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: ds.spacing.sm),
                _buildBulletPoint(
                  ds,
                  'Screen readers may announce grid position as "row X, column Y"',
                ),
                _buildBulletPoint(
                  ds,
                  'Ensure the grid has a proper label or title for context',
                ),
                _buildBulletPoint(
                  ds,
                  'Consider wrapping the grid in a Semantics widget for custom announcements',
                ),
              ],
            ),
          ),
          SizedBox(height: ds.spacing.md),
          TrCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Item Content',
                  style: ds.typography.titleSmall.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: ds.spacing.sm),
                _buildBulletPoint(
                  ds,
                  'Each item should have unique, descriptive text content',
                ),
                _buildBulletPoint(
                  ds,
                  'Avoid placeholder text like "Item 1" as the only content',
                ),
                _buildBulletPoint(
                  ds,
                  'Images should have alt text or be marked as decorative',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMotionConsiderations(TrTheme ds) {
    return ComponentSection(
      title: 'Motion Considerations',
      description:
          'The staggered reveal animation should respect user preferences.',
      child: TrLayoutGrid(
        minColumnWidth: 300,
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
                      'Reduced Motion Support',
                      style: ds.typography.titleSmall.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: ds.spacing.sm),
                Text(
                  'The animation is brief and subtle. For stricter compliance, '
                  'consider checking MediaQuery.disableAnimations and showing items '
                  'immediately when reduced motion is preferred.',
                  style: ds.typography.bodySmall.copyWith(
                    color: ds.colors.onSurfaceVariant,
                  ),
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
                    TrIcon(TrIcons.accessibility, color: ds.colors.primary),
                    SizedBox(width: ds.spacing.sm),
                    Text(
                      'Animation Duration',
                      style: ds.typography.titleSmall.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: ds.spacing.sm),
                Text(
                  'The staggered animation duration scales with item count '
                  '(280ms + 40ms per item, max ~1.5s for 32 items). This is '
                  'intentionally quick to minimize disruption.',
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
