import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';
import '../../widgets/documentation_widgets.dart';

class ColorsPage extends StatelessWidget {
  const ColorsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'Cores (TrColors)',
      description:
          'Sistema de cores do Design System baseado em Material 3. Use sempre TrTheme.of(context).colors para acessar.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ComponentSection(
            title: 'Primária',
            description: 'Usada para CTAs principais e ações de destaque.',
            child: Wrap(
              spacing: ds.spacing.md,
              runSpacing: ds.spacing.md,
              children: [
                _ColorSwatch(name: 'primary', color: ds.colors.primary),
                _ColorSwatch(name: 'onPrimary', color: ds.colors.onPrimary),
                _ColorSwatch(
                  name: 'primaryContainer',
                  color: ds.colors.primaryContainer,
                ),
                _ColorSwatch(
                  name: 'onPrimaryContainer',
                  color: ds.colors.onPrimaryContainer,
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Secundária',
            description: 'Usada para ações de menor ênfase, tags e filtros.',
            child: Wrap(
              spacing: ds.spacing.md,
              runSpacing: ds.spacing.md,
              children: [
                _ColorSwatch(name: 'secondary', color: ds.colors.secondary),
                _ColorSwatch(name: 'onSecondary', color: ds.colors.onSecondary),
                _ColorSwatch(
                  name: 'secondaryContainer',
                  color: ds.colors.secondaryContainer,
                ),
                _ColorSwatch(
                  name: 'onSecondaryContainer',
                  color: ds.colors.onSecondaryContainer,
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Terciária',
            description: 'Usada para destaques e badges informativos.',
            child: Wrap(
              spacing: ds.spacing.md,
              runSpacing: ds.spacing.md,
              children: [
                _ColorSwatch(name: 'tertiary', color: ds.colors.tertiary),
                _ColorSwatch(name: 'onTertiary', color: ds.colors.onTertiary),
                _ColorSwatch(
                  name: 'tertiaryContainer',
                  color: ds.colors.tertiaryContainer,
                ),
                _ColorSwatch(
                  name: 'onTertiaryContainer',
                  color: ds.colors.onTertiaryContainer,
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Superfície',
            description: 'Usada para fundos de tela, cards e divisores.',
            child: Wrap(
              spacing: ds.spacing.md,
              runSpacing: ds.spacing.md,
              children: [
                _ColorSwatch(name: 'background', color: ds.colors.background),
                _ColorSwatch(name: 'surface', color: ds.colors.surface),
                _ColorSwatch(
                  name: 'surfaceVariant',
                  color: ds.colors.surfaceVariant,
                ),
                _ColorSwatch(
                  name: 'surfaceContainerHighest',
                  color: ds.colors.surfaceContainerHighest,
                ),
                _ColorSwatch(name: 'onSurface', color: ds.colors.onSurface),
                _ColorSwatch(
                  name: 'onSurfaceVariant',
                  color: ds.colors.onSurfaceVariant,
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Semantic Colors (Estendidas)',
            description: 'Cores semânticas para feedback e estados.',
            child: Wrap(
              spacing: ds.spacing.md,
              runSpacing: ds.spacing.md,
              children: [
                _ColorSwatch(name: 'error', color: ds.colors.error),
                _ColorSwatch(name: 'onError', color: ds.colors.onError),
                _ColorSwatch(
                  name: 'errorContainer',
                  color: ds.colors.errorContainer,
                ),
                _ColorSwatch(
                  name: 'onErrorContainer',
                  color: ds.colors.onErrorContainer,
                ),
                _ColorSwatch(name: 'success', color: ds.colors.success),
                _ColorSwatch(
                  name: 'successContainer',
                  color: ds.colors.successContainer,
                ),
                _ColorSwatch(
                  name: 'onSuccessContainer',
                  color: ds.colors.onSuccessContainer,
                ),
                _ColorSwatch(name: 'warning', color: ds.colors.warning),
                _ColorSwatch(
                  name: 'warningContainer',
                  color: ds.colors.warningContainer,
                ),
                _ColorSwatch(
                  name: 'onWarningContainer',
                  color: ds.colors.onWarningContainer,
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Outline e Estado',
            description: 'Bordas, separadores e estados desabilitados.',
            child: Wrap(
              spacing: ds.spacing.md,
              runSpacing: ds.spacing.md,
              children: [
                _ColorSwatch(name: 'outline', color: ds.colors.outline),
                _ColorSwatch(
                  name: 'outlineVariant',
                  color: ds.colors.outlineVariant,
                ),
                _ColorSwatch(name: 'scrim', color: ds.colors.scrim),
                _ColorSwatch(name: 'disabled', color: ds.colors.disabled),
                _ColorSwatch(
                  name: 'inverseSurface',
                  color: ds.colors.inverseSurface,
                ),
                _ColorSwatch(
                  name: 'onInverseSurface',
                  color: ds.colors.onInverseSurface,
                ),
                _ColorSwatch(
                  name: 'inversePrimary',
                  color: ds.colors.inversePrimary,
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Uso em Código',
            description:
                'Sempre use TrTheme.of(context).colors para acessar as cores.',
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.sm,
              ),
              child: SelectableText.rich(
                TextSpan(
                  style: ds.typography.bodyMedium.copyWith(
                    fontFamily: 'monospace',
                    color: ds.colors.onSurface,
                  ),
                  children: [
                    const TextSpan(text: 'final ds = TrTheme.of(context);\n'),
                    const TextSpan(text: '\n'),
                    TextSpan(
                      text: 'Container(',
                      style: TextStyle(color: ds.colors.secondary),
                    ),
                    TextSpan(
                      text: 'color',
                      style: TextStyle(color: ds.colors.tertiary),
                    ),
                    const TextSpan(text: ': '),
                    TextSpan(
                      text: 'ds.colors.primary',
                      style: TextStyle(color: ds.colors.success),
                    ),
                    const TextSpan(text: ');'),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ColorSwatch extends StatelessWidget {
  final String name;
  final Color color;

  const _ColorSwatch({required this.name, required this.color});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Container(
      width: 100,
      margin: EdgeInsets.only(right: ds.spacing.sm, bottom: ds.spacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 60,
            decoration: BoxDecoration(
              color: color,
              borderRadius: ds.borderRadius.sm,
              border: Border.all(color: ds.colors.outlineVariant),
            ),
          ),
          SizedBox(height: ds.spacing.xs),
          Text(
            name,
            style: ds.typography.labelSmall.copyWith(
              fontWeight: FontWeight.bold,
              color: ds.colors.onSurface,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
