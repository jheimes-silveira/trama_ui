import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

/// Tipo de item para Do's and Don'ts.
enum DoAndDontType { do_, dont_ }

/// Item individual da lista de Do's and Don'ts.
class DoAndDontItem {
  const DoAndDontItem({
    required this.type,
    required this.title,
    required this.description,
    this.code,
  });

  final DoAndDontType type;
  final String title;
  final String description;
  final String? code;
}

/// Widget para exibir lista de Do's and Don'ts.
class DoAndDontList extends StatelessWidget {
  const DoAndDontList({super.key, required this.items});

  final List<DoAndDontItem> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: items.map((item) => _DoAndDontCard(item: item)).toList(),
    );
  }
}

class _DoAndDontCard extends StatelessWidget {
  const _DoAndDontCard({required this.item});

  final DoAndDontItem item;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final isDo = item.type == DoAndDontType.do_;
    final color = isDo ? ds.colors.success : ds.colors.error;
    final bgColor = isDo
        ? ds.colors.success.withValues(alpha: 0.1)
        : ds.colors.error.withValues(alpha: 0.1);
    final icon = isDo ? TrIcons.checkCircle : TrIcons.close;
    final label = isDo ? 'Do' : "Don't";

    return Container(
      margin: EdgeInsets.only(bottom: ds.spacing.md),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: ds.borderRadius.md,
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: ds.spacing.md,
              vertical: ds.spacing.sm,
            ),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(ds.borderRadius.md.topLeft.x),
                topRight: Radius.circular(ds.borderRadius.md.topRight.x),
              ),
            ),
            child: Row(
              children: [
                TrIcon(icon, size: 18, color: color),
                SizedBox(width: ds.spacing.sm),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: ds.spacing.sm,
                    vertical: ds.spacing.xxs,
                  ),
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: ds.borderRadius.xs,
                  ),
                  child: Text(
                    label,
                    style: ds.typography.labelSmall.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(width: ds.spacing.md),
                Expanded(
                  child: Text(
                    item.title,
                    style: ds.typography.titleSmall.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Content
          Padding(
            padding: EdgeInsets.all(ds.spacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.description, style: ds.typography.bodyMedium),
                if (item.code != null) ...[
                  SizedBox(height: ds.spacing.md),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(ds.spacing.md),
                    decoration: BoxDecoration(
                      color: ds.colors.surfaceContainerHighest,
                      borderRadius: ds.borderRadius.sm,
                    ),
                    child: SelectableText(
                      item.code!,
                      style: ds.typography.bodySmall.copyWith(
                        fontFamily: 'monospace',
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Widget para exibir uma propriedade com seu tipo.
class PropDefinition extends StatelessWidget {
  const PropDefinition({
    super.key,
    required this.name,
    required this.type,
    this.required = false,
    this.defaultValue,
    required this.description,
  });

  final String name;
  final String type;
  final bool required;
  final String? defaultValue;
  final String description;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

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
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  name,
                  style: ds.typography.labelSmall.copyWith(
                    fontFamily: 'monospace',
                    color: ds.colors.onPrimaryContainer,
                  ),
                ),
                if (required) ...[
                  Text(
                    ' *',
                    style: ds.typography.labelSmall.copyWith(
                      fontFamily: 'monospace',
                      color: ds.colors.error,
                    ),
                  ),
                ],
              ],
            ),
          ),
          SizedBox(width: ds.spacing.sm),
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
          if (defaultValue != null) ...[
            SizedBox(width: ds.spacing.sm),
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
                '= $defaultValue',
                style: ds.typography.labelSmall.copyWith(
                  fontFamily: 'monospace',
                ),
              ),
            ),
          ],
          SizedBox(width: ds.spacing.md),
          Expanded(child: Text(description, style: ds.typography.bodySmall)),
        ],
      ),
    );
  }
}

/// Widget para listar variantes de um componente.
class VariantList extends StatelessWidget {
  const VariantList({super.key, required this.variants});

  final List<VariantItem> variants;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Wrap(
      spacing: ds.spacing.sm,
      runSpacing: ds.spacing.sm,
      children: variants.map((v) => _VariantChip(variant: v)).toList(),
    );
  }
}

class _VariantChip extends StatelessWidget {
  const _VariantChip({required this.variant});

  final VariantItem variant;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ds.spacing.md,
        vertical: ds.spacing.sm,
      ),
      decoration: BoxDecoration(
        color: ds.colors.surfaceContainerHighest,
        borderRadius: ds.borderRadius.sm,
        border: Border.all(color: ds.colors.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            variant.name,
            style: ds.typography.labelMedium.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          if (variant.description != null)
            Text(
              variant.description!,
              style: ds.typography.bodySmall.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
        ],
      ),
    );
  }
}

/// Item de variante.
class VariantItem {
  const VariantItem({required this.name, this.description});

  final String name;
  final String? description;
}

/// Widget para listar estados de um componente.
class StateList extends StatelessWidget {
  const StateList({super.key, required this.states});

  final List<StateItem> states;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final state in states)
          Padding(
            padding: EdgeInsets.only(bottom: ds.spacing.sm),
            child: Row(
              children: [
                Container(
                  width: 80,
                  padding: EdgeInsets.symmetric(
                    horizontal: ds.spacing.sm,
                    vertical: ds.spacing.xxs,
                  ),
                  decoration: BoxDecoration(
                    color: ds.colors.primaryContainer,
                    borderRadius: ds.borderRadius.xs,
                  ),
                  child: Text(
                    state.name,
                    style: ds.typography.labelSmall.copyWith(
                      fontFamily: 'monospace',
                      color: ds.colors.onPrimaryContainer,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(width: ds.spacing.md),
                Expanded(
                  child: Text(
                    state.description,
                    style: ds.typography.bodySmall,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// Item de estado.
class StateItem {
  const StateItem({required this.name, required this.description});

  final String name;
  final String description;
}
