import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

/// Code documentation page for the TrCard component.
class CardCodePage extends StatelessWidget {
  const CardCodePage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return SingleChildScrollView(
      padding: EdgeInsets.all(ds.spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildImportSection(ds),
          SizedBox(height: ds.spacing.xl),
          _buildBasicUsage(ds),
          SizedBox(height: ds.spacing.xl),
          _buildWithTap(ds),
          SizedBox(height: ds.spacing.xl),
          _buildCustomPadding(ds),
          SizedBox(height: ds.spacing.xl),
          _buildProperties(ds),
          SizedBox(height: ds.spacing.xl),
          _buildFullExample(ds),
        ],
      ),
    );
  }

  Widget _buildImportSection(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Import'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Import the trama_ui package to use TrCard:',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        _buildCodeSnippet(ds, '''
import 'package:trama_ui/trama_ui.dart';
'''),
      ],
    );
  }

  Widget _buildBasicUsage(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Basic Usage'),
        SizedBox(height: ds.spacing.md),
        Text(
          'The simplest way to use TrCard:',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        _buildCodeSnippet(ds, '''
TrCard(
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        'Card Title',
        style: ds.typography.titleMedium,
      ),
      SizedBox(height: ds.spacing.xs),
      Text(
        'Card content goes here...',
        style: ds.typography.bodyMedium,
      ),
    ],
  ),
)
'''),
        SizedBox(height: ds.spacing.md),
        Text(
          'Result:',
          style: ds.typography.bodyMedium.copyWith(fontWeight: FontWeight.bold),
        ),
        SizedBox(height: ds.spacing.sm),
        TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Card Title', style: ds.typography.titleMedium),
              SizedBox(height: ds.spacing.xs),
              Text(
                'Card content goes here...',
                style: ds.typography.bodyMedium.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildWithTap(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'With Tap Interaction'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Add interactivity with the onTap callback:',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        _buildCodeSnippet(ds, '''
TrCard(
  onTap: () {
    // Navigate to details
    Modular.to.pushNamed('/details');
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
          color: ds.colors.onPrimaryContainer,
        ),
      ),
      SizedBox(width: ds.spacing.md),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Interactive Card'),
            Text('Tap to navigate'),
          ],
        ),
      ),
      TrIcon(TrIcons.chevronRight),
    ],
  ),
)
'''),
      ],
    );
  }

  Widget _buildCustomPadding(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Custom Padding'),
        SizedBox(height: ds.spacing.md),
        Text('Override the default padding:', style: ds.typography.bodyMedium),
        SizedBox(height: ds.spacing.md),
        _buildCodeSnippet(ds, '''
// Compact padding
TrCard(
  padding: EdgeInsets.all(ds.spacing.sm),
  child: Text('Compact content'),
)

// Large padding
TrCard(
  padding: EdgeInsets.all(ds.spacing.lg),
  child: Text('Spacious content'),
)

// Horizontal padding only
TrCard(
  padding: EdgeInsets.symmetric(horizontal: ds.spacing.lg),
  child: Text('Horizontal padding'),
)
'''),
      ],
    );
  }

  Widget _buildProperties(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Properties'),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildPropertyRow(
                ds,
                'child',
                'Widget',
                'Required',
                'The content of the card',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildPropertyRow(
                ds,
                'onTap',
                'VoidCallback?',
                'Optional',
                'Callback when card is tapped',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildPropertyRow(
                ds,
                'padding',
                'EdgeInsetsGeometry?',
                'Optional',
                'Internal padding (default: EdgeInsets.all(ds.spacing.md))',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildPropertyRow(
                ds,
                'elevation',
                'double?',
                'Optional',
                'Custom elevation (not typically used)',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPropertyRow(
    TrTheme ds,
    String name,
    String type,
    String required,
    String description,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: ds.spacing.sm,
              vertical: ds.spacing.xxs,
            ),
            decoration: BoxDecoration(
              color: ds.colors.primaryContainer,
              borderRadius: ds.borderRadius.xs,
            ),
            child: Text(
              name,
              style: ds.typography.bodySmall.copyWith(
                fontFamily: 'monospace',
                color: ds.colors.onPrimaryContainer,
              ),
            ),
          ),
          SizedBox(width: ds.spacing.sm),
          Text(
            type,
            style: ds.typography.bodySmall.copyWith(
              fontFamily: 'monospace',
              color: ds.colors.secondary,
            ),
          ),
          SizedBox(width: ds.spacing.sm),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: ds.spacing.xs,
              vertical: 2,
            ),
            decoration: BoxDecoration(
              color: required == 'Required'
                  ? ds.colors.errorContainer
                  : ds.colors.surfaceContainerHighest,
              borderRadius: ds.borderRadius.xs,
            ),
            child: Text(
              required,
              style: ds.typography.labelSmall.copyWith(
                color: required == 'Required'
                    ? ds.colors.onErrorContainer
                    : ds.colors.onSurfaceVariant,
              ),
            ),
          ),
          SizedBox(width: ds.spacing.md),
          Expanded(
            child: Text(
              description,
              style: ds.typography.bodySmall.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFullExample(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Full Example'),
        SizedBox(height: ds.spacing.md),
        Text(
          'A complete example showing a list of cards:',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        _buildCodeSnippet(ds, '''
// List of cards example
class DocumentList extends StatelessWidget {
  final List<Document> documents;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return ListView.separated(
      padding: EdgeInsets.all(ds.spacing.md),
      itemCount: documents.length,
      separatorBuilder: (_, __) => SizedBox(height: ds.spacing.md),
      itemBuilder: (context, index) {
        final doc = documents[index];
        return TrCard(
          onTap: () => _openDocument(doc),
          child: Row(
            children: [
              TrIcon(
                TrIcons.fileText,
                size: 32,
                color: ds.colors.primary,
              ),
              SizedBox(width: ds.spacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(doc.name, style: ds.typography.titleMedium),
                    Text(
                      doc.date,
                      style: ds.typography.bodySmall.copyWith(
                        color: ds.colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              _buildStatusBadge(ds, doc.status),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatusBadge(TrTheme ds, DocumentStatus status) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ds.spacing.sm,
        vertical: ds.spacing.xxs,
      ),
      decoration: BoxDecoration(
        color: status == DocumentStatus.approved
            ? ds.colors.successContainer
            : ds.colors.warningContainer,
        borderRadius: ds.borderRadius.xs,
      ),
      child: Text(
        status.label,
        style: ds.typography.labelSmall,
      ),
    );
  }
}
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
