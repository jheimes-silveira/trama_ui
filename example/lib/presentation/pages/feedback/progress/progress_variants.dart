import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrProgress].
class ProgressVariantsPage extends StatelessWidget {
  /// Creates a [ProgressVariantsPage].
  const ProgressVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrProgress — Variantes',
      description:
          'Variantes linear e circular em estados determinados, indeterminados e com cores semânticas.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Linear',
            description: 'Barra horizontal determinada (0%..100%) e indeterminada.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text('Determinado (25%)', style: ds.typography.labelMedium),
                  SizedBox(height: ds.spacing.xs),
                  const TrProgress(value: 0.25),
                  SizedBox(height: ds.spacing.md),
                  Text('Determinado (75%)', style: ds.typography.labelMedium),
                  SizedBox(height: ds.spacing.xs),
                  TrProgress(
                    value: 0.75,
                    style: TrProgressStyle.inherit(ds).copyWith(
                      fillColor: ds.colors.success,
                    ),
                  ),
                  SizedBox(height: ds.spacing.md),
                  Text('Indeterminado', style: ds.typography.labelMedium),
                  SizedBox(height: ds.spacing.xs),
                  const TrProgress(),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Circular',
            description: 'Indicador circular compacto para cards, botões e cabeçalhos.',
            child: TrCard(
              child: Wrap(
                spacing: ds.spacing.xl,
                runSpacing: ds.spacing.md,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: <Widget>[
                  Column(
                    children: <Widget>[
                      const TrProgress.circular(value: 0.35, size: 32),
                      SizedBox(height: ds.spacing.xs),
                      Text('35%', style: ds.typography.bodySmall),
                    ],
                  ),
                  Column(
                    children: <Widget>[
                      const TrProgress.circular(value: 0.85, size: 32),
                      SizedBox(height: ds.spacing.xs),
                      Text('85%', style: ds.typography.bodySmall),
                    ],
                  ),
                  Column(
                    children: <Widget>[
                      const TrProgress.circular(size: 32),
                      SizedBox(height: ds.spacing.xs),
                      Text('Indeterminado', style: ds.typography.bodySmall),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Estados Suportados',
            description: 'Comportamento de faixa e animação em TrProgress.',
            child: StateList(
              states: <StateItem>[
                StateItem(
                  name: 'value: 0..1',
                  description: 'Modo determinado sem ticker contínuo.',
                ),
                StateItem(
                  name: 'clamp',
                  description: 'Valores < 0.0 viram 0.0 e > 1.0 viram 1.0.',
                ),
                StateItem(
                  name: 'value: null',
                  description: 'Modo indeterminado respeitando disableAnimations.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
