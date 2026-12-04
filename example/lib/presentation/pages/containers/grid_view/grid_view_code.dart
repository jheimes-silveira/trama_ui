import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code documentation page for the TrGridView component.
class GridViewCodePage extends StatelessWidget {
  const GridViewCodePage({super.key});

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
          _buildBasicUsage(ds),
          SizedBox(height: ds.spacing.xl),
          _buildCustomColumns(ds),
          SizedBox(height: ds.spacing.xl),
          _buildWithSpacing(ds),
          SizedBox(height: ds.spacing.xl),
          _buildProductGrid(ds),
          SizedBox(height: ds.spacing.xl),
          _buildParameters(ds),
        ],
      ),
    );
  }

  Widget _buildHeader(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Code',
          style: ds.typography.headlineMedium.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: ds.spacing.sm),
        Text(
          'Implementation examples and usage patterns for TrGridView component.',
          style: ds.typography.bodyLarge.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildBasicUsage(TrTheme ds) {
    return ComponentSection(
      title: 'Basic Usage',
      description: 'Simple grid with 2 columns and default settings.',
      child: _CodeBlock(
        code: '''TrGridView(
  itemCount: 6,
  itemBuilder: (context, index) => Container(
    child: Text('Item \${index + 1}'),
  ),
)''',
      ),
    );
  }

  Widget _buildCustomColumns(TrTheme ds) {
    return ComponentSection(
      title: 'Custom Column Count',
      description: 'Adjust the number of columns using crossAxisCount.',
      child: _CodeBlock(
        code: '''TrGridView(
  itemCount: 9,
  crossAxisCount: 3,
  crossAxisSpacing: ds.spacing.md,
  mainAxisSpacing: ds.spacing.md,
  itemBuilder: (context, index) => _GridItem(index: index),
)''',
      ),
    );
  }

  Widget _buildWithSpacing(TrTheme ds) {
    return ComponentSection(
      title: 'With Custom Spacing',
      description: 'Add spacing between items and padding around the grid.',
      child: _CodeBlock(
        code: '''TrGridView(
  itemCount: 6,
  crossAxisCount: 2,
  crossAxisSpacing: ds.spacing.md,
  mainAxisSpacing: ds.spacing.md,
  padding: EdgeInsets.all(ds.spacing.md),
  itemBuilder: (context, index) => _CardItem(index: index),
)''',
      ),
    );
  }

  Widget _buildProductGrid(TrTheme ds) {
    return ComponentSection(
      title: 'Product Grid Example',
      description: 'Real-world example showing a product catalog layout.',
      child: _CodeBlock(
        code: '''TrGridView(
  crossAxisCount: 2,
  crossAxisSpacing: ds.spacing.md,
  mainAxisSpacing: ds.spacing.md,
  padding: EdgeInsets.all(ds.spacing.md),
  itemCount: products.length,
  itemBuilder: (context, index) => ProductCard(
    product: products[index],
    onTap: () => navigateToDetail(products[index].id),
    onAddToCart: () => addToCart(products[index]),
  ),
)''',
      ),
    );
  }

  Widget _buildParameters(TrTheme ds) {
    return ComponentSection(
      title: 'Parameters',
      description: 'Complete list of available parameters for TrGridView.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ParamRow(
            param: 'itemCount',
            type: 'int',
            isRequired: true,
            description: 'Number of items in the grid.',
          ),
          ParamRow(
            param: 'itemBuilder',
            type: 'IndexedWidgetBuilder',
            isRequired: true,
            description: 'Function that builds each grid item.',
          ),
          ParamRow(
            param: 'crossAxisCount',
            type: 'int',
            defaultValue: '2',
            description: 'Number of columns in the grid.',
          ),
          ParamRow(
            param: 'crossAxisSpacing',
            type: 'double',
            defaultValue: '0',
            description: 'Horizontal spacing between columns.',
          ),
          ParamRow(
            param: 'mainAxisSpacing',
            type: 'double',
            defaultValue: '0',
            description: 'Vertical spacing between rows.',
          ),
          ParamRow(
            param: 'padding',
            type: 'EdgeInsetsGeometry?',
            description: 'Padding around the entire grid.',
          ),
          ParamRow(
            param: 'controller',
            type: 'ScrollController?',
            description: 'Controller for scroll position.',
          ),
          ParamRow(
            param: 'physics',
            type: 'ScrollPhysics?',
            defaultValue: 'NeverScrollableScrollPhysics',
            description: 'Scroll behavior for the grid.',
          ),
          ParamRow(
            param: 'shrinkWrap',
            type: 'bool',
            defaultValue: 'false',
            description: 'Whether to shrink-wrap the content.',
          ),
          ParamRow(
            param: 'primary',
            type: 'bool?',
            defaultValue: 'null',
            description: 'Whether this is the primary scroll view.',
          ),
          ParamRow(
            param: 'reverse',
            type: 'bool',
            defaultValue: 'false',
            description: 'Whether to reverse the scroll direction.',
          ),
          ParamRow(
            param: 'clipBehavior',
            type: 'Clip',
            defaultValue: 'Clip.hardEdge',
            description: 'Clipping behavior for overflow.',
          ),
        ],
      ),
    );
  }
}

class _CodeBlock extends StatelessWidget {
  const _CodeBlock({required this.code});

  final String code;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: ds.colors.surfaceContainerHighest,
        borderRadius: ds.borderRadius.md,
      ),
      child: SelectableText(
        code,
        style: ds.typography.bodySmall.copyWith(
          fontFamily: 'monospace',
          color: ds.colors.onSurface,
        ),
      ),
    );
  }
}
