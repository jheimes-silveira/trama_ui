import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

class DocumentationPage extends StatelessWidget {
  const DocumentationPage({
    super.key,
    required this.title,
    required this.description,
    required this.child,
    this.componentPath,
  });

  final String title;
  final String description;
  final Widget child;
  final String? componentPath;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return SingleChildScrollView(
      padding: EdgeInsets.all(ds.spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: ds.typography.headlineLarge.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: ds.spacing.sm),
          Text(
            description,
            style: ds.typography.bodyLarge.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
          if (componentPath != null) ...[
            SizedBox(height: ds.spacing.sm),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: ds.spacing.sm,
                vertical: ds.spacing.xxs,
              ),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.xs,
              ),
              child: Text(
                componentPath!,
                style: ds.typography.labelSmall.copyWith(
                  fontFamily: 'monospace',
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
            ),
          ],
          SizedBox(height: ds.spacing.xl),
          child,
          SizedBox(height: ds.spacing.xxl),
        ],
      ),
    );
  }
}

class ComponentSection extends StatelessWidget {
  const ComponentSection({
    super.key,
    required this.title,
    required this.description,
    required this.child,
  });

  final String title;
  final String description;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Padding(
      padding: EdgeInsets.only(bottom: ds.spacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: ds.typography.titleMedium.copyWith(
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
          SizedBox(height: ds.spacing.md),
          child,
        ],
      ),
    );
  }
}

class ParamRow extends StatelessWidget {
  const ParamRow({
    super.key,
    required this.param,
    required this.type,
    this.defaultValue,
    required this.description,
    this.isRequired = false,
  });

  final String param;
  final String type;
  final String? defaultValue;
  final String description;
  final bool isRequired;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.xs),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: ds.spacing.sm,
            runSpacing: ds.spacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              if (isRequired)
                Text(
                  '*',
                  style: TextStyle(
                    color: ds.colors.error,
                    fontWeight: FontWeight.bold,
                  ),
                ),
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
                  param,
                  style: ds.typography.labelSmall.copyWith(
                    fontFamily: 'monospace',
                    color: ds.colors.onPrimaryContainer,
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ds.spacing.xs,
                  vertical: ds.spacing.xxs,
                ),
                decoration: BoxDecoration(
                  color: ds.colors.secondaryContainer,
                  borderRadius: ds.borderRadius.xs,
                ),
                child: Text(
                  type,
                  style: ds.typography.labelSmall.copyWith(
                    fontFamily: 'monospace',
                    color: ds.colors.onSecondaryContainer,
                  ),
                ),
              ),
              if (defaultValue != null)
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: ds.spacing.xs,
                    vertical: ds.spacing.xxs,
                  ),
                  decoration: BoxDecoration(
                    color: ds.colors.surfaceContainerHighest,
                    borderRadius: ds.borderRadius.xs,
                  ),
                  child: Text(
                    defaultValue!,
                    style: ds.typography.labelSmall.copyWith(
                      fontFamily: 'monospace',
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(height: ds.spacing.xs),
          Text(description, style: ds.typography.bodySmall),
        ],
      ),
    );
  }
}

class UsageRule extends StatelessWidget {
  const UsageRule({super.key, required this.rule, required this.description});

  final String rule;
  final String description;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TrIcon(TrIcons.checkCircle, size: 16, color: ds.colors.success),
          SizedBox(width: ds.spacing.sm),
          Expanded(
            child: Text.rich(
              TextSpan(
                style: ds.typography.bodyMedium.copyWith(
                  color: ds.colors.onSurface,
                ),
                children: [
                  TextSpan(
                    text: '$rule: ',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(text: description),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
