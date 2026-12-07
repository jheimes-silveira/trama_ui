import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';
import '../../widgets/documentation_widgets.dart';

class ButtonStatesPage extends StatelessWidget {
  const ButtonStatesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrButton - Estados',
      description: 'Estados de interação do botão: normal, carregamento e desabilitado.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ComponentSection(
            title: 'Estado Normal',
            description: 'Botão pronto para interação.',
            child: TrButton(
              label: 'Clique aqui',
              variant: TrButtonVariant.primary,
              onPressed: () {},
            ),
          ),
          ComponentSection(
            title: 'Estado de Carregamento (Loading)',
            description: 'Indica que uma ação está em progresso.',
            child: Column(
              children: [
                TrButton(
                  label: 'Salvando...',
                  variant: TrButtonVariant.primary,
                  isLoading: true,
                  onPressed: () {},
                ),
                SizedBox(height: ds.spacing.md),
                TrButton(
                  label: 'Enviando',
                  variant: TrButtonVariant.secondary,
                  isLoading: true,
                  onPressed: () {},
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Estado Desabilitado (Disabled)',
            description: 'Botão não interativo (onPressed: null).',
            child: Column(
              children: [
                TrButton(
                  label: 'Desabilitado',
                  variant: TrButtonVariant.primary,
                  onPressed: null,
                ),
                SizedBox(height: ds.spacing.md),
                TrButton(
                  label: 'Desabilitado',
                  variant: TrButtonVariant.secondary,
                  onPressed: null,
                ),
                SizedBox(height: ds.spacing.md),
                TrButton(
                  label: 'Desabilitado',
                  variant: TrButtonVariant.outline,
                  onPressed: null,
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Combinações',
            description: 'Loading + Disabled em diferentes variantes.',
            child: Column(
              children: [
                Row(
                  children: [
                    TrButton(
                      icon: TrIcon(
                        TrIcons.upload,
                        size: 18,
                        color: ds.colors.onPrimary,
                      ),
                      label: 'Baixando',
                      variant: TrButtonVariant.primary,
                      isLoading: true,
                      onPressed: () {},
                    ),
                    SizedBox(width: ds.spacing.md),
                    TrButton(
                      icon: TrIcon(
                        TrIcons.refresh,
                        size: 18,
                        color: ds.colors.onPrimary,
                      ),
                      label: 'Sincronizando',
                      variant: TrButtonVariant.secondary,
                      isLoading: true,
                      onPressed: () {},
                    ),
                  ],
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Regras de Estado',
            description: 'Boas práticas para estados de botão.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _RuleItem(
                  icon: TrIcons.checkCircle,
                  title: 'Estado de Carregamento',
                  description:
                      'Use quando a ação demorar mais de 200ms. Nunca mostre spinner sem texto indicando o que está acontecendo.',
                ),
                _RuleItem(
                  icon: TrIcons.cancel,
                  title: 'Estado Desabilitado',
                  description:
                      'Use quando o botão não pode ser clicado. Sempre forneça contexto visual (ex.: cor cinza).',
                ),
                _RuleItem(
                  icon: TrIcons.tune,
                  title: 'Feedback Imediato',
                  description:
                      'Após o clique, mude para loading IMEDIATAMENTE para evitar clique duplo.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Uso em Código',
            description: 'Exemplos de estados.',
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.sm,
              ),
              child: const SelectableText(
                '// Loading state\n'
                'TrButton(\n'
                '  label: "Salvando...",\n'
                '  isLoading: true,\n'
                '  onPressed: () {},\n'
                ')\n\n'
                '// Disabled state\n'
                'TrButton(\n'
                '  label: "Enviar",\n'
                '  onPressed: null,  // ou !isValid\n'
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

class _RuleItem extends StatelessWidget {
  final TrIconData icon;
  final String title;
  final String description;

  const _RuleItem({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TrIcon(icon, size: 20, color: ds.colors.primary),
          SizedBox(width: ds.spacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: ds.typography.labelLarge.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  description,
                  style: ds.typography.bodySmall.copyWith(
                    color: ds.colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
