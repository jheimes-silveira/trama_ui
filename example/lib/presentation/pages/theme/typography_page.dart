import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';
import '../../widgets/documentation_widgets.dart';

class TypographyPage extends StatelessWidget {
  const TypographyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'Tipografia (TrTypography)',
      description:
          'Escala de tipografia Material 3 usando a fonte Outfit. Use sempre TrTheme.of(context).typography.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ComponentSection(
            title: 'Display',
            description:
                'Para títulos de impacto em telas de boas-vindas ou marketing.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _TypographySample(
                  label: 'displayLarge (48px)',
                  style: ds.typography.displayLarge,
                ),
                SizedBox(height: ds.spacing.md),
                _TypographySample(
                  label: 'displayMedium (32px)',
                  style: ds.typography.displayMedium,
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Headline',
            description: 'Para títulos de seção e cabeçalhos de páginas.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _TypographySample(
                  label: 'headlineLarge (28px)',
                  style: ds.typography.headlineLarge,
                ),
                SizedBox(height: ds.spacing.md),
                _TypographySample(
                  label: 'headlineMedium (22px)',
                  style: ds.typography.headlineMedium,
                ),
                SizedBox(height: ds.spacing.md),
                _TypographySample(
                  label: 'headlineSmall (18px)',
                  style: ds.typography.headlineSmall,
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Title',
            description: 'Para títulos de componentes e ações.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _TypographySample(
                  label: 'titleLarge (18px)',
                  style: ds.typography.titleLarge,
                ),
                SizedBox(height: ds.spacing.md),
                _TypographySample(
                  label: 'titleMedium (16px)',
                  style: ds.typography.titleMedium,
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Body',
            description: 'Para corpo de texto e informações principais.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _TypographySample(
                  label: 'bodyLarge (16px)',
                  style: ds.typography.bodyLarge,
                ),
                SizedBox(height: ds.spacing.md),
                _TypographySample(
                  label: 'bodyMedium (14px)',
                  style: ds.typography.bodyMedium,
                ),
                SizedBox(height: ds.spacing.md),
                _TypographySample(
                  label: 'bodySmall (12px)',
                  style: ds.typography.bodySmall,
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Label',
            description: 'Para botões, chips, contadores e labels pequenos.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _TypographySample(
                  label: 'labelLarge (14px, Bold)',
                  style: ds.typography.labelLarge.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                _TypographySample(
                  label: 'labelMedium (12px)',
                  style: ds.typography.labelMedium,
                ),
                SizedBox(height: ds.spacing.md),
                _TypographySample(
                  label: 'labelSmall (11px)',
                  style: ds.typography.labelSmall,
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Uso em Código',
            description: 'Exemplo de uso de tipografia em widgets.',
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.sm,
              ),
              child: const SelectableText(
                'final ds = TrTheme.of(context);\n\n'
                'Text(\n'
                '  "Título",\n'
                '  style: ds.typography.titleLarge,\n'
                ')\n\n'
                'Text(\n'
                '  "Corpo do texto",\n'
                '  style: ds.typography.bodyMedium,\n'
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

class _TypographySample extends StatelessWidget {
  final String label;
  final TextStyle style;

  const _TypographySample({required this.label, required this.style});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'A Rápida Raposa Marrom Saltou Sobre O Cão Preocupado',
          style: style,
        ),
        SizedBox(height: ds.spacing.xs),
        Text(
          label,
          style: ds.typography.labelSmall.copyWith(
            color: ds.colors.onSurfaceVariant,
            fontFamily: 'monospace',
          ),
        ),
      ],
    );
  }
}
