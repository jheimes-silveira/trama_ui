import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

/// Tipo de item para Do's and Don'ts.
enum DoAndDontType { do_, dont_ }

/// Item individual da lista de Do's and Don'ts.
class DoAndDontItem {
  const DoAndDontItem({
    required this.type,
    required this.title,
    required this.description,
    this.example,
    this.code,
  });

  final DoAndDontType type;
  final String title;
  final String description;

  /// Exemplo prático visual exibido ao expandir o item no acordeão.
  final Widget? example;
  final String? code;
}

/// Widget para exibir lista de Do's and Don'ts organizada em [TrAccordion].
class DoAndDontList extends StatelessWidget {
  const DoAndDontList({super.key, required this.items});

  final List<DoAndDontItem> items;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: ds.colors.surface,
        borderRadius: ds.borderRadius.md,
        border: Border.all(color: ds.colors.outlineVariant),
      ),
      child: TrAccordion(
        children: items.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;
          final isDo = item.type == DoAndDontType.do_;
          final color = isDo ? ds.colors.success : ds.colors.error;
          final containerColor = isDo
              ? ds.colors.successContainer
              : ds.colors.errorContainer;
          final onContainerColor = isDo
              ? ds.colors.onSuccessContainer
              : ds.colors.onErrorContainer;
          final icon = isDo ? TrIcons.checkCircle : TrIcons.close;
          final label = isDo ? 'Do' : "Don't";

          return TrAccordionItem(
            initiallyExpanded: index == 0,
            title: Row(
              children: [
                TrIcon(icon, size: 18, color: color),
                SizedBox(width: ds.spacing.sm),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: ds.spacing.sm,
                    vertical: ds.spacing.xxs,
                  ),
                  decoration: BoxDecoration(
                    color: containerColor,
                    borderRadius: ds.borderRadius.xs,
                  ),
                  child: Text(
                    label,
                    style: ds.typography.labelSmall.copyWith(
                      color: onContainerColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(width: ds.spacing.md),
                Expanded(
                  child: Text(
                    item.title,
                    style: ds.typography.titleSmall.copyWith(
                      color: ds.colors.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.description,
                  style: ds.typography.bodyMedium.copyWith(
                    color: ds.colors.onSurfaceVariant,
                  ),
                ),
                if (item.example != null) ...[
                  SizedBox(height: ds.spacing.md),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(ds.spacing.md),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.06),
                      borderRadius: ds.borderRadius.sm,
                      border: Border.all(color: color.withValues(alpha: 0.25)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isDo
                              ? 'Exemplo prático (Recomendado)'
                              : 'Exemplo prático (Evite)',
                          style: ds.typography.labelSmall.copyWith(
                            color: color,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: ds.spacing.sm),
                        item.example!,
                      ],
                    ),
                  ),
                ],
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
                        color: ds.colors.onSurface,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          );
        }).toList(),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: ds.spacing.sm,
            runSpacing: ds.spacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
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
                    if (required)
                      Text(
                        ' *',
                        style: ds.typography.labelSmall.copyWith(
                          fontFamily: 'monospace',
                          color: ds.colors.error,
                        ),
                      ),
                  ],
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
                    '= $defaultValue',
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
                ConstrainedBox(
                  constraints: const BoxConstraints(
                    minWidth: 80,
                    maxWidth: 140,
                  ),
                  child: Container(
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
