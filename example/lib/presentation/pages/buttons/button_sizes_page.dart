import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';
import '../../widgets/documentation_widgets.dart';

class ButtonSizesPage extends StatelessWidget {
  const ButtonSizesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrButton - Tamanhos',
      description: 'Diferentes alturas de botao usando o parametro height.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ComponentSection(
            title: 'Alturas Disponiveis',
            description:
                'Use o parametro height para controlar a altura do botao. Padrao: 48px.',
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    TrButton(label: '36px', height: 36, onPressed: () {}),
                    SizedBox(width: ds.spacing.lg),
                    TrButton(label: '48px (padrao)', onPressed: () {}),
                    SizedBox(width: ds.spacing.lg),
                    TrButton(label: '56px', height: 56, onPressed: () {}),
                  ],
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Todas as Variantes com Height Customizado',
            description: 'Height funciona com todas as variantes de botao.',
            child: Column(
              children: [
                _HeightVariantRow(
                  ds: ds,
                  height: 36,
                  description: 'Height: 36px',
                ),
                SizedBox(height: ds.spacing.md),
                _HeightVariantRow(
                  ds: ds,
                  height: 48,
                  description: 'Height: 48px (padrao)',
                ),
                SizedBox(height: ds.spacing.md),
                _HeightVariantRow(
                  ds: ds,
                  height: 56,
                  description: 'Height: 56px',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Full Width',
            description:
                'Use SizedBox com width: double.infinity para botao full width.',
            child: Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: TrButton(
                    label: 'Full Width Primary',
                    variant: TrButtonVariant.primary,
                    height: 56,
                    onPressed: () {},
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                SizedBox(
                  width: double.infinity,
                  child: TrButton(
                    label: 'Full Width Outline',
                    variant: TrButtonVariant.outline,
                    height: 56,
                    onPressed: () {},
                  ),
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Tamanhos em Contexto',
            description: 'Uso recomendado de cada altura.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _ContextExample(
                  ds: ds,
                  height: 36,
                  buttonLabel: '36px',
                  descriptionText:
                      'Chips de acao, inline buttons, areas compactas',
                ),
                SizedBox(height: ds.spacing.md),
                _ContextExample(
                  ds: ds,
                  height: 48,
                  buttonLabel: '48px',
                  descriptionText: 'Padrao - formularios, cards, dialogs',
                ),
                SizedBox(height: ds.spacing.md),
                _ContextExample(
                  ds: ds,
                  height: 56,
                  buttonLabel: '56px',
                  descriptionText:
                      'CTAs principais, mobile full-width, touch-friendly',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Uso em Codigo',
            description: 'Exemplos de tamanhos usando height.',
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.sm,
              ),
              child: const SelectableText(
                '// Height 36px\n'
                'TrButton(\n'
                '  label: "Pequeno",\n'
                '  height: 36,\n'
                '  onPressed: () {},\n'
                ')\n\n'
                '// Height padrao (48px)\n'
                'TrButton(\n'
                '  label: "Medio",\n'
                '  onPressed: () {},\n'
                ')\n\n'
                '// Height 56px\n'
                'TrButton(\n'
                '  label: "Grande",\n'
                '  height: 56,\n'
                '  onPressed: () {},\n'
                ')\n\n'
                '// Full Width\n'
                'SizedBox(\n'
                '  width: double.infinity,\n'
                '  child: TrButton(\n'
                '    label: "Full Width",\n'
                '    height: 56,\n'
                '    onPressed: () {},\n'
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

class _HeightVariantRow extends StatelessWidget {
  final TrTheme ds;
  final double height;
  final String description;

  const _HeightVariantRow({
    required this.ds,
    required this.height,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 140,
          child: Text(
            description,
            style: ds.typography.bodySmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
        ),
        TrButton(
          label: 'Primary',
          variant: TrButtonVariant.primary,
          height: height,
          onPressed: () {},
        ),
        SizedBox(width: ds.spacing.md),
        TrButton(
          label: 'Secondary',
          variant: TrButtonVariant.secondary,
          height: height,
          onPressed: () {},
        ),
        SizedBox(width: ds.spacing.md),
        TrButton(
          label: 'Outline',
          variant: TrButtonVariant.outline,
          height: height,
          onPressed: () {},
        ),
        SizedBox(width: ds.spacing.md),
        TrButton(
          label: 'Text',
          variant: TrButtonVariant.text,
          height: height,
          onPressed: () {},
        ),
      ],
    );
  }
}

class _ContextExample extends StatelessWidget {
  final TrTheme ds;
  final double height;
  final String buttonLabel;
  final String descriptionText;

  const _ContextExample({
    required this.ds,
    required this.height,
    required this.buttonLabel,
    required this.descriptionText,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(ds.spacing.sm),
          decoration: BoxDecoration(
            color: ds.colors.surfaceContainerHighest,
            borderRadius: ds.borderRadius.sm,
          ),
          child: TrButton(label: buttonLabel, height: height, onPressed: () {}),
        ),
        SizedBox(width: ds.spacing.md),
        Expanded(
          child: Text(
            descriptionText,
            style: ds.typography.bodySmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}
