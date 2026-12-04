import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';
import '../../widgets/documentation_widgets.dart';

class SpacingPage extends StatelessWidget {
  const SpacingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'Espaçamento (TrSpacing)',
      description:
          'Sistema de espaçamento 4pt base. Use sempre TrTheme.of(context).spacing para valores consistentes.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ComponentSection(
            title: 'Escala de Espaçamento',
            description:
                'Valores disponíveis para uso em padding, margin e gap.',
            child: Column(
              children: [
                _SpacingRow(name: 'xxs', value: ds.spacing.xxs, pixels: 4),
                _SpacingRow(name: 'xs', value: ds.spacing.xs, pixels: 8),
                _SpacingRow(name: 'sm', value: ds.spacing.sm, pixels: 12),
                _SpacingRow(name: 'md', value: ds.spacing.md, pixels: 16),
                _SpacingRow(name: 'lg', value: ds.spacing.lg, pixels: 24),
                _SpacingRow(name: 'xl', value: ds.spacing.xl, pixels: 32),
                _SpacingRow(name: 'xxl', value: ds.spacing.xxl, pixels: 48),
                _SpacingRow(name: 'xxxl', value: ds.spacing.xxxl, pixels: 56),
                _SpacingRow(name: 'xxxxl', value: ds.spacing.xxxxl, pixels: 64),
              ],
            ),
          ),
          ComponentSection(
            title: 'Uso Visual',
            description: 'Demonstração visual dos espaçamentos.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: ds.spacing.xxs,
                      height: 40,
                      color: ds.colors.primary,
                    ),
                    SizedBox(width: ds.spacing.xs),
                    Container(
                      width: ds.spacing.xs,
                      height: 40,
                      color: ds.colors.secondary,
                    ),
                    SizedBox(width: ds.spacing.sm),
                    Container(
                      width: ds.spacing.sm,
                      height: 40,
                      color: ds.colors.tertiary,
                    ),
                    SizedBox(width: ds.spacing.md),
                    Container(
                      width: ds.spacing.md,
                      height: 40,
                      color: ds.colors.primaryContainer,
                    ),
                    SizedBox(width: ds.spacing.lg),
                    Container(
                      width: ds.spacing.lg,
                      height: 40,
                      color: ds.colors.secondaryContainer,
                    ),
                  ],
                ),
                SizedBox(height: ds.spacing.md),
                Row(
                  children: [
                    Container(
                      width: ds.spacing.xl,
                      height: 40,
                      color: ds.colors.tertiaryContainer,
                    ),
                    SizedBox(width: ds.spacing.xxl),
                    Container(
                      width: ds.spacing.xxl,
                      height: 40,
                      color: ds.colors.success,
                    ),
                  ],
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Uso em Código',
            description: 'Exemplos de uso de espaçamento.',
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.sm,
              ),
              child: const SelectableText(
                '// Padding simétrico\n'
                'padding: EdgeInsets.symmetric(\n'
                '  horizontal: ds.spacing.md,  // 16px\n'
                '  vertical: ds.spacing.lg,    // 24px\n'
                ')\n\n'
                '// Padding completo\n'
                'padding: EdgeInsets.all(ds.spacing.md)\n\n'
                '// Gap entre elementos\n'
                'gap: ds.spacing.md',
                style: TextStyle(fontFamily: 'monospace'),
              ),
            ),
          ),
          ComponentSection(
            title: 'Regras de Uso',
            description: 'Quando usar cada valor.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _RuleRow(token: 'xxs (4px)', use: 'Separação ícone–texto'),
                _RuleRow(token: 'xs (8px)', use: 'Padding interno pequeno'),
                _RuleRow(token: 'sm (12px)', use: 'Padding de cards simples'),
                _RuleRow(
                  token: 'md (16px)',
                  use: 'Margem lateral padrão das páginas',
                ),
                _RuleRow(token: 'lg (24px)', use: 'Entre blocos de conteúdo'),
                _RuleRow(token: 'xl (32px)', use: 'Respiros maiores'),
                _RuleRow(
                  token: 'xxl (48px)',
                  use: 'Telas de foco central (sucesso/erro)',
                ),
                _RuleRow(
                  token: 'xxxl (56px)',
                  use: 'Áreas extremas de respiro',
                ),
                _RuleRow(
                  token: 'xxxxl (64px)',
                  use: 'Divisões de layout, dashboards',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SpacingRow extends StatelessWidget {
  final String name;
  final double value;
  final int pixels;

  const _SpacingRow({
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
            width: value,
            height: 24,
            decoration: BoxDecoration(
              color: ds.colors.primary,
              borderRadius: ds.borderRadius.xs,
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
            '${value.toInt()}px',
            style: ds.typography.bodyMedium.copyWith(fontFamily: 'monospace'),
          ),
        ],
      ),
    );
  }
}

class _RuleRow extends StatelessWidget {
  final String token;
  final String use;

  const _RuleRow({required this.token, required this.use});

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
