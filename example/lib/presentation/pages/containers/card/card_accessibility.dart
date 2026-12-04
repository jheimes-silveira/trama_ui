import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

/// Accessibility documentation page for the TrCard component.
class CardAccessibilityPage extends StatelessWidget {
  const CardAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return SingleChildScrollView(
      padding: EdgeInsets.all(ds.spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildOverview(ds),
          SizedBox(height: ds.spacing.xl),
          _buildKeyboardNavigation(ds),
          SizedBox(height: ds.spacing.xl),
          _buildScreenReader(ds),
          SizedBox(height: ds.spacing.xl),
          _buildTouchTargets(ds),
          SizedBox(height: ds.spacing.xl),
          _buildColorContrast(ds),
          SizedBox(height: ds.spacing.xl),
          _buildChecklist(ds),
        ],
      ),
    );
  }

  Widget _buildOverview(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Accessibility Overview'),
        SizedBox(height: ds.spacing.md),
        Text(
          'TrCard is built with accessibility in mind. The component uses InkWell '
          'which provides proper touch feedback and integrates with the platform\'s '
          'accessibility features.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Built-in Accessibility Features',
                style: ds.typography.titleSmall.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: ds.spacing.sm),
              _buildBulletPoint(ds, 'InkWell provides native touch feedback'),
              _buildBulletPoint(ds, 'Proper semantic widget wrapping'),
              _buildBulletPoint(ds, 'Support for custom semantic labels'),
              _buildBulletPoint(ds, 'Keyboard navigation support'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildKeyboardNavigation(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Keyboard Navigation'),
        SizedBox(height: ds.spacing.md),
        Text(
          'When a card is interactive (has onTap), users should be able to '
          'navigate to it and activate it using keyboard:',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildKeyRow(ds, 'Tab', 'Move focus to the card'),
              Divider(color: ds.colors.outlineVariant),
              _buildKeyRow(
                ds,
                'Enter / Space',
                'Activate the card (trigger onTap)',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildKeyRow(
                ds,
                'Arrow Keys',
                'Navigate within card content if focusable elements exist',
              ),
            ],
          ),
        ),
        SizedBox(height: ds.spacing.md),
        Text(
          'For interactive cards, ensure proper FocusableActionDetector or '
          'Semantics wrapping:',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        _buildCodeSnippet(ds, '''
// Interactive card with proper accessibility
TrCard(
  onTap: () => _onCardTap(),
  child: Semantics(
    button: true,
    label: 'Open document details for quarterly report',
    hint: 'Double tap to open',
    child: Row(
      children: [
        TrIcon(TrIcons.fileText),
        Expanded(child: Text('Quarterly Report')),
      ],
    ),
  ),
)
'''),
      ],
    );
  }

  Widget _buildKeyRow(TrTheme ds, String key, String action) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.sm),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: ds.spacing.sm,
              vertical: ds.spacing.xxs,
            ),
            decoration: BoxDecoration(
              color: ds.colors.surfaceContainerHighest,
              borderRadius: ds.borderRadius.xs,
              border: Border.all(color: ds.colors.outline),
            ),
            child: Text(
              key,
              style: ds.typography.bodySmall.copyWith(
                fontFamily: 'monospace',
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(width: ds.spacing.md),
          Expanded(child: Text(action, style: ds.typography.bodyMedium)),
        ],
      ),
    );
  }

  Widget _buildScreenReader(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Screen Reader Support'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Use Semantics widget to provide meaningful descriptions for screen readers:',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        _buildCodeSnippet(ds, '''
// Document card with screen reader support
TrCard(
  onTap: () => _openDocument(doc),
  child: Semantics(
    label: 'Document: Annual Report 2024, '
           'Status: Approved, '
           'Created on March 15, 2024',
    child: Row(
      children: [
        TrIcon(TrIcons.fileText),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Annual Report 2024'),
              Text('Approved'),
            ],
          ),
        ),
      ],
    ),
  ),
)

// List item card with counter
// Example with category object:
class Category {
  final String name;
  final int itemCount;
  Category(this.name, this.itemCount);
}

void example(Category category) {
  TrCard(
    onTap: () => _openCategory(category),
    child: Semantics(
      label: '\${category.name}, '
             '\${category.itemCount} items, '
             'tap to view',
      child: Row(
        children: [
          TrIcon(TrIcons.folder),
          Expanded(child: Text(category.name)),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: ds.colors.primaryContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text('\${category.itemCount}'),
          ),
        ],
      ),
    ),
  );
}
'''),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TrIcon(TrIcons.lightbulb, size: 20, color: ds.colors.primary),
              SizedBox(width: ds.spacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Best Practice',
                      style: ds.typography.titleSmall.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: ds.spacing.xxs),
                    Text(
                      'Include all relevant information in the semantic label: '
                      'title, status, metadata, and expected action.',
                      style: ds.typography.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTouchTargets(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Touch Target Size'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Ensure interactive cards meet minimum touch target requirements:',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: ds.colors.primaryContainer,
                      borderRadius: ds.borderRadius.sm,
                    ),
                    child: Center(
                      child: Text(
                        '48px',
                        style: ds.typography.labelMedium.copyWith(
                          color: ds.colors.onPrimaryContainer,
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
                          'Minimum Touch Target',
                          style: ds.typography.titleSmall.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '48x48px as per WCAG 2.1 Level AA',
                          style: ds.typography.bodySmall.copyWith(
                            color: ds.colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: ds.spacing.md),
        Text(
          'TrCard automatically provides a full-surface tap target. For cards '
          'with multiple interactive elements inside, ensure each element also '
          'meets the minimum size requirement.',
          style: ds.typography.bodyMedium,
        ),
      ],
    );
  }

  Widget _buildColorContrast(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Color Contrast'),
        SizedBox(height: ds.spacing.md),
        Text(
          'TrCard uses design system colors that meet WCAG contrast requirements. '
          'When customizing card content, ensure text contrast:',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildContrastRow(
                ds,
                'Body Text',
                ds.colors.onSurface,
                ds.colors.surface,
                '4.5:1 minimum (AA)',
                true,
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildContrastRow(
                ds,
                'Large Text',
                ds.colors.onSurface,
                ds.colors.surface,
                '3:1 minimum (AA)',
                true,
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildContrastRow(
                ds,
                'UI Components',
                ds.colors.onSurfaceVariant,
                ds.colors.surface,
                '3:1 minimum (AA)',
                true,
              ),
            ],
          ),
        ),
        SizedBox(height: ds.spacing.md),
        Text(
          'When adding custom colored elements inside cards, verify contrast ratios '
          'using tools like WebAIM Contrast Checker.',
          style: ds.typography.bodyMedium,
        ),
      ],
    );
  }

  Widget _buildContrastRow(
    TrTheme ds,
    String element,
    Color foreground,
    Color background,
    String requirement,
    bool passes,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.sm),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(element, style: ds.typography.bodyMedium),
          ),
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: foreground,
              borderRadius: ds.borderRadius.xs,
              border: Border.all(color: ds.colors.outline),
            ),
          ),
          SizedBox(width: ds.spacing.sm),
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: background,
              borderRadius: ds.borderRadius.xs,
              border: Border.all(color: ds.colors.outline),
            ),
          ),
          SizedBox(width: ds.spacing.md),
          Expanded(
            child: Text(
              requirement,
              style: ds.typography.bodySmall.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
          ),
          TrIcon(
            passes ? TrIcons.checkCircle : TrIcons.cancel,
            size: 20,
            color: passes ? ds.colors.success : ds.colors.error,
          ),
        ],
      ),
    );
  }

  Widget _buildChecklist(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Accessibility Checklist'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Use this checklist when implementing cards:',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildChecklistItem(
                ds,
                'Add descriptive semantic labels to interactive cards',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildChecklistItem(
                ds,
                'Ensure onTap callbacks are keyboard accessible',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildChecklistItem(ds, 'Verify color contrast for all text'),
              Divider(color: ds.colors.outlineVariant),
              _buildChecklistItem(
                ds,
                'Test with screen readers (TalkBack, VoiceOver)',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildChecklistItem(
                ds,
                'Ensure touch targets meet 48x48px minimum',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildChecklistItem(
                ds,
                'Avoid relying solely on color to convey information',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildChecklistItem(
                ds,
                'Provide visual focus indicators for keyboard navigation',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildChecklistItem(TrTheme ds, String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TrIcon(TrIcons.check, size: 20, color: ds.colors.primary),
          SizedBox(width: ds.spacing.sm),
          Expanded(child: Text(text, style: ds.typography.bodyMedium)),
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
