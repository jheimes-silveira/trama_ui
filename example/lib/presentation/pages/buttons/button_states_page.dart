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
      description: 'Estados de interacao do botao: normal, loading, disabled.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ComponentSection(
            title: 'Estado Normal',
            description: 'Botao pronto para interacao.',
            child: TrButton(
              label: 'Clique aqui',
              variant: TrButtonVariant.primary,
              onPressed: () {},
            ),
          ),
          ComponentSection(
            title: 'Estado Loading',
            description: 'Indica que uma acao esta em progresso.',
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
            title: 'Estado Disabled',
            description: 'Botao nao interativo (onPressed: null).',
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
            title: 'Combinacoes',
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
            description: 'Boas praticas para estados de botao.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _RuleItem(
                  icon: TrIcons.checkCircle,
                  title: 'Loading State',
                  description:
                      'Use quando a acao demorar mais que 200ms. Nunca mostre spinner sem texto indicando o que esta acontecendo.',
                ),
                _RuleItem(
                  icon: TrIcons.cancel,
                  title: 'Disabled State',
                  description:
                      'Use quando o botao nao pode ser clicado. Sempre forneca contexto visual (ex: cor cinza).',
                ),
                _RuleItem(
                  icon: TrIcons.tune,
                  title: 'Feedback Imediato',
                  description:
                      'Apos clique, mude para loading IMEDIATAMENTE para evitar double-tap.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Uso em Codigo',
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
