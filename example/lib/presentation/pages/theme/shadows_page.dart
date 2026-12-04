import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';
import '../../widgets/documentation_widgets.dart';

class ShadowsPage extends StatelessWidget {
  const ShadowsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'Sombras (TrShadows)',
      description:
          'Níveis de elevação e sombras. Use sempre TrTheme.of(context).shadows. Prefira elevation: 0 + border + surfaceVariant em mobile.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ComponentSection(
            title: 'Escala de Sombras',
            description: 'Valores disponíveis para uso em boxShadow.',
            child: Column(
              children: [
                _ShadowRow(name: 'none', shadow: ds.shadows.none),
                _ShadowRow(name: 'sm (4 blur)', shadow: ds.shadows.sm),
                _ShadowRow(name: 'md (8 blur)', shadow: ds.shadows.md),
                _ShadowRow(name: 'lg (16 blur)', shadow: ds.shadows.lg),
              ],
            ),
          ),
          ComponentSection(
            title: 'Uso Visual',
            description: 'Demonstração visual dos níveis de sombra.',
            child: Wrap(
              spacing: ds.spacing.lg,
              runSpacing: ds.spacing.lg,
              children: [
                _ShadowVisual(name: 'none', shadow: ds.shadows.none),
                _ShadowVisual(name: 'sm (4 blur)', shadow: ds.shadows.sm),
                _ShadowVisual(name: 'md (8 blur)', shadow: ds.shadows.md),
                _ShadowVisual(name: 'lg (16 blur)', shadow: ds.shadows.lg),
              ],
            ),
          ),
          ComponentSection(
            title: 'Uso Recomendado',
            description: 'Quando usar cada nível de sombra.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _UsageRow(
                  token: 'none',
                  use: 'Mobile por padrão, elementos simples',
                ),
                _UsageRow(token: 'sm', use: 'Cards simples, Chips'),
                _UsageRow(token: 'md', use: 'Bottom sheets, Modais'),
                _UsageRow(token: 'lg', use: 'Modais complexos, Dropdowns'),
              ],
            ),
          ),
          ComponentSection(
            title: 'Alternativa Mobile (Recomendado)',
            description:
                'Em mobile, prefira border + surfaceVariant ao invés de sombras.',
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(ds.spacing.md),
                    decoration: BoxDecoration(
                      color: ds.colors.surface,
                      borderRadius: ds.borderRadius.md,
                      border: Border.all(color: ds.colors.outlineVariant),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TrIcon(
                          TrIcons.checkCircle,
                          color: ds.colors.success,
                          size: 20,
                        ),
                        SizedBox(height: ds.spacing.sm),
                        Text(
                          'Recomendado',
                          style: ds.typography.labelMedium.copyWith(
                            fontWeight: FontWeight.bold,
                            color: ds.colors.success,
                          ),
                        ),
                        Text(
                          'border + surfaceVariant',
                          style: ds.typography.bodySmall.copyWith(
                            color: ds.colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: ds.spacing.md),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(ds.spacing.md),
                    decoration: BoxDecoration(
                      color: ds.colors.surface,
                      borderRadius: ds.borderRadius.md,
                      boxShadow: [ds.shadows.sm],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TrIcon(
                          TrIcons.info,
                          color: ds.colors.onSurfaceVariant,
                          size: 20,
                        ),
                        SizedBox(height: ds.spacing.sm),
                        Text(
                          'Alternativa',
                          style: ds.typography.labelMedium.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'boxShadow com sm',
                          style: ds.typography.bodySmall.copyWith(
                            color: ds.colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Uso em Código',
            description: 'Exemplos de uso de sombras.',
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.sm,
              ),
              child: const SelectableText(
                '// Card simples (recomendado mobile)\n'
                'Container(\n'
                '  decoration: BoxDecoration(\n'
                '    borderRadius: ds.borderRadius.md,\n'
                '    border: Border.all(\n'
                '      color: ds.colors.outlineVariant,\n'
                '    ),\n'
                '  ),\n'
                ')\n\n'
                '// Card com sombra (desktop)\n'
                'Container(\n'
                '  decoration: BoxDecoration(\n'
                '    borderRadius: ds.borderRadius.md,\n'
                '    boxShadow: [ds.shadows.sm],\n'
                '  ),\n'
                ')\n\n'
                '// Modal\n'
                'Container(\n'
                '  decoration: BoxDecoration(\n'
                '    borderRadius: ds.borderRadius.lg,\n'
                '    boxShadow: [ds.shadows.md],\n'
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

class _ShadowRow extends StatelessWidget {
  final String name;
  final BoxShadow shadow;

  const _ShadowRow({required this.name, required this.shadow});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.sm),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 40,
            decoration: BoxDecoration(
              color: ds.colors.surface,
              borderRadius: ds.borderRadius.sm,
              boxShadow: shadow.color != Colors.transparent ? [shadow] : null,
              border: shadow.color == Colors.transparent
                  ? Border.all(color: ds.colors.outlineVariant)
                  : null,
            ),
          ),
          SizedBox(width: ds.spacing.md),
          SizedBox(
            width: 100,
            child: Text(
              name,
              style: ds.typography.labelMedium.copyWith(
                fontFamily: 'monospace',
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ShadowVisual extends StatelessWidget {
  final String name;
  final BoxShadow shadow;

  const _ShadowVisual({required this.name, required this.shadow});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Column(
      children: [
        Container(
          width: 100,
          height: 80,
          decoration: BoxDecoration(
            color: ds.colors.surface,
            borderRadius: ds.borderRadius.md,
            boxShadow: shadow.color != Colors.transparent ? [shadow] : null,
            border: shadow.color == Colors.transparent
                ? Border.all(color: ds.colors.outlineVariant)
                : null,
          ),
          child: Center(
            child: shadow.color == Colors.transparent
                ? TrIcon(
                    TrIcons.close,
                    color: ds.colors.onSurfaceVariant,
                    size: 20,
                  )
                : TrIcon(TrIcons.check, color: ds.colors.primary, size: 20),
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
