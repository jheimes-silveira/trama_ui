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
          'Variantes linear e circular em estados determinados, indeterminados, '
          'diferentes escalas e customizações de estilo via TrProgressStyle.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Linear (TrProgress.linear)',
            description:
                'Barra horizontal determinada (0%..100%) e indeterminada.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Determinado (25%)',
                    style: ds.typography.labelMedium.copyWith(
                      color: ds.colors.onSurface,
                    ),
                  ),
                  SizedBox(height: ds.spacing.xs),
                  const TrProgress.linear(
                    value: 0.25,
                    semanticsLabel: 'Progresso linear em 25%',
                  ),
                  SizedBox(height: ds.spacing.md),
                  Text(
                    'Determinado (75% — Sucesso)',
                    style: ds.typography.labelMedium.copyWith(
                      color: ds.colors.onSurface,
                    ),
                  ),
                  SizedBox(height: ds.spacing.xs),
                  TrProgress.linear(
                    value: 0.75,
                    style: TrProgressStyle.inherit(ds).copyWith(
                      fillColor: ds.colors.success,
                    ),
                    semanticsLabel: 'Progresso linear em 75%',
                  ),
                  SizedBox(height: ds.spacing.md),
                  Text(
                    'Concluído (100%)',
                    style: ds.typography.labelMedium.copyWith(
                      color: ds.colors.onSurface,
                    ),
                  ),
                  SizedBox(height: ds.spacing.xs),
                  const TrProgress.linear(
                    value: 1.0,
                    semanticsLabel: 'Progresso linear concluído',
                  ),
                  SizedBox(height: ds.spacing.md),
                  Text(
                    'Indeterminado (value: null)',
                    style: ds.typography.labelMedium.copyWith(
                      color: ds.colors.onSurface,
                    ),
                  ),
                  SizedBox(height: ds.spacing.xs),
                  const TrProgress.linear(
                    semanticsLabel: 'Carregamento linear indeterminado',
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Circular (TrProgress.circular)',
            description:
                'Indicador circular configurável em diâmetro (size) e espessura (strokeWidth).',
            child: TrCard(
              child: Wrap(
                spacing: ds.spacing.xl,
                runSpacing: ds.spacing.md,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: <Widget>[
                  Column(
                    children: <Widget>[
                      const TrProgress.circular(
                        value: 0.35,
                        size: 24,
                        strokeWidth: 2.5,
                        semanticsLabel: 'Progresso circular em 35%',
                      ),
                      SizedBox(height: ds.spacing.xs),
                      Text(
                        '24px • 35%',
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: <Widget>[
                      TrProgress.circular(
                        value: 0.85,
                        size: 36,
                        strokeWidth: 4,
                        style: TrProgressStyle.inherit(ds).copyWith(
                          fillColor: ds.colors.success,
                        ),
                        semanticsLabel: 'Progresso circular em 85%',
                      ),
                      SizedBox(height: ds.spacing.xs),
                      Text(
                        '36px • 85%',
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: <Widget>[
                      const TrProgress.circular(
                        size: 36,
                        strokeWidth: 3.5,
                        semanticsLabel: 'Carregamento circular indeterminado',
                      ),
                      SizedBox(height: ds.spacing.xs),
                      Text(
                        '36px • Indeterminado',
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Customização via TrProgressStyle',
            description:
                'Ajuste altura, raio de borda e cores semânticas preservando tokens do tema.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Fina (height: 4) — Aviso',
                    style: ds.typography.labelMedium.copyWith(
                      color: ds.colors.onSurface,
                    ),
                  ),
                  SizedBox(height: ds.spacing.xs),
                  TrProgress.linear(
                    value: 0.6,
                    style: TrProgressStyle.inherit(ds).copyWith(
                      height: 4,
                      fillColor: ds.colors.warning,
                    ),
                  ),
                  SizedBox(height: ds.spacing.md),
                  Text(
                    'Espessa com bordas sutis (height: 12, borderRadius.xs) — Erro',
                    style: ds.typography.labelMedium.copyWith(
                      color: ds.colors.onSurface,
                    ),
                  ),
                  SizedBox(height: ds.spacing.xs),
                  TrProgress.linear(
                    value: 0.92,
                    style: TrProgressStyle.inherit(ds).copyWith(
                      height: 12,
                      borderRadius: ds.borderRadius.xs,
                      fillColor: ds.colors.error,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Variantes',
            description: 'Resumo dos construtores e formatos suportados.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'TrProgress(...)',
                  description:
                      'Construtor padrão configurável via TrProgressVariant (linear por padrão).',
                ),
                VariantItem(
                  name: 'TrProgress.linear(...)',
                  description:
                      'Barra horizontal com largura máxima de 200px em restrições soltas e altura herdada do estilo.',
                ),
                VariantItem(
                  name: 'TrProgress.circular(...)',
                  description:
                      'Anel circular desenhado com CustomPaint, aceitando sobrescrita direta de size e strokeWidth.',
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Estados Suportados',
            description: 'Comportamento de faixa e animação em TrProgress.',
            child: StateList(
              states: <StateItem>[
                StateItem(
                  name: 'Determinado (0.0..1.0)',
                  description:
                      'Renderiza progresso exato sem ticker contínuo de animação.',
                ),
                StateItem(
                  name: 'Clamp determinístico',
                  description:
                      'Valores < 0.0 ou NaN viram 0.0; valores > 1.0 ou +∞ viram 1.0.',
                ),
                StateItem(
                  name: 'Indeterminado (value: null)',
                  description:
                      'Loop animado respeitando MediaQuery.disableAnimationsOf(context).',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
