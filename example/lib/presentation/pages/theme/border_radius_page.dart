import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';
import '../../widgets/documentation_widgets.dart';

class BorderRadiusPage extends StatelessWidget {
  const BorderRadiusPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'Bordas (TrBorderRadius)',
      description:
          'Valores de raio para cantos arredondados. Use sempre TrTheme.of(context).borderRadius.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ComponentSection(
            title: 'Escala de Border Radius',
            description: 'Valores disponíveis para uso em borderRadius.',
            child: Column(
              children: [
                _BorderRadiusRow(
                  name: 'zero',
                  value: ds.borderRadius.zero,
                  pixels: 0,
                ),
                _BorderRadiusRow(
                  name: 'xs',
                  value: ds.borderRadius.xs,
                  pixels: 4,
                ),
                _BorderRadiusRow(
                  name: 'sm',
                  value: ds.borderRadius.sm,
                  pixels: 8,
                ),
                _BorderRadiusRow(
                  name: 'md',
                  value: ds.borderRadius.md,
                  pixels: 12,
                ),
                _BorderRadiusRow(
                  name: 'lg',
                  value: ds.borderRadius.lg,
                  pixels: 16,
                ),
                _BorderRadiusRow(
                  name: 'xl',
                  value: ds.borderRadius.xl,
                  pixels: 24,
                ),
                _BorderRadiusRow(
                  name: 'full',
                  value: ds.borderRadius.full,
                  pixels: 999,
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Uso Visual',
            description: 'Demonstração visual dos raios de borda.',
            child: Wrap(
              spacing: ds.spacing.lg,
              runSpacing: ds.spacing.lg,
              children: [
                _BorderRadiusVisual(
                  name: 'zero (0px)',
                  borderRadius: ds.borderRadius.zero,
                ),
                _BorderRadiusVisual(
                  name: 'xs (4px)',
                  borderRadius: ds.borderRadius.xs,
                ),
                _BorderRadiusVisual(
                  name: 'sm (8px)',
                  borderRadius: ds.borderRadius.sm,
                ),
                _BorderRadiusVisual(
                  name: 'md (12px)',
                  borderRadius: ds.borderRadius.md,
                ),
                _BorderRadiusVisual(
                  name: 'lg (16px)',
                  borderRadius: ds.borderRadius.lg,
                ),
                _BorderRadiusVisual(
                  name: 'xl (24px)',
                  borderRadius: ds.borderRadius.xl,
                ),
                _BorderRadiusVisual(
                  name: 'full (999px)',
                  borderRadius: ds.borderRadius.full,
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Uso por Componente',
            description: 'Recomendação de uso para cada raio.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _UsageRow(token: 'zero', use: 'Headers full-width'),
                _UsageRow(token: 'xs', use: 'Tooltips, micro-tags'),
                _UsageRow(token: 'sm', use: 'Botões, cards de filtro'),
                _UsageRow(token: 'md', use: 'Padrão para cards e inputs'),
                _UsageRow(token: 'lg', use: 'Banners, bottom sheets'),
                _UsageRow(token: 'xl', use: 'Containers amplos'),
                _UsageRow(token: 'full', use: 'Botões pílula, avatares'),
              ],
            ),
          ),
          ComponentSection(
            title: 'Uso em Código',
            description: 'Exemplos de uso de border radius.',
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.sm,
              ),
              child: const SelectableText(
                '// Container com borda arredondada\n'
                'Container(\n'
                '  decoration: BoxDecoration(\n'
                '    borderRadius: ds.borderRadius.md,\n'
                '  ),\n'
                ')\n\n'
                '// Botão com cantos arredondados\n'
                'Container(\n'
                '  child: TrButton(...),\n'
                '  decoration: BoxDecoration(\n'
                '    borderRadius: ds.borderRadius.sm,\n'
                '  ),\n'
                ')',
                style: TextStyle(fontFamily: 'monospace'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BorderRadiusRow extends StatelessWidget {
  final String name;
  final BorderRadius value;
  final int pixels;

  const _BorderRadiusRow({
    required this.name,
    required this.value,
    required this.pixels,
  });

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.sm),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 24,
            decoration: BoxDecoration(
              color: ds.colors.primary,
              borderRadius: value,
            ),
          ),
          SizedBox(width: ds.spacing.md),
          SizedBox(
            width: 60,
            child: Text(
              name,
              style: ds.typography.labelMedium.copyWith(
                fontFamily: 'monospace',
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(width: ds.spacing.md),
          Text(
            '${pixels}px',
            style: ds.typography.bodyMedium.copyWith(fontFamily: 'monospace'),
          ),
        ],
      ),
    );
  }
}

class _BorderRadiusVisual extends StatelessWidget {
  final String name;
  final BorderRadius borderRadius;

  const _BorderRadiusVisual({required this.name, required this.borderRadius});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: ds.colors.primary,
            borderRadius: borderRadius,
          ),
          child: Center(
            child: TrIcon(TrIcons.check, color: ds.colors.onPrimary, size: 24),
          ),
        ),
        SizedBox(height: ds.spacing.xs),
        Text(
          name,
          style: ds.typography.labelSmall.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _UsageRow extends StatelessWidget {
  final String token;
  final String use;

  const _UsageRow({required this.token, required this.use});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.xs),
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
              token,
              style: ds.typography.labelSmall.copyWith(
                fontFamily: 'monospace',
                color: ds.colors.onPrimaryContainer,
              ),
            ),
          ),
          SizedBox(width: ds.spacing.md),
          Expanded(child: Text(use, style: ds.typography.bodyMedium)),
        ],
      ),
    );
  }
}
