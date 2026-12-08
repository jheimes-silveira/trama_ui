import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrLayoutGrid].
class LayoutGridVariantsPage extends StatelessWidget {
  /// Creates a [LayoutGridVariantsPage].
  const LayoutGridVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrLayoutGrid — Variantes',
      description:
          'Configurações de minColumnWidth, limite maxColumns e espaçamentos personalizados (columnGap e rowGap).',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Largura Mínima de Coluna (minColumnWidth)',
            description:
                'Valores menores criam mais colunas por linha; valores maiores priorizam cards amplos.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Compacto (minColumnWidth: 140)',
                    style: ds.typography.labelLarge.copyWith(
                      color: ds.colors.onSurface,
                    ),
                  ),
                  SizedBox(height: ds.spacing.sm),
                  TrLayoutGrid(
                    minColumnWidth: 140,
                    children: List<Widget>.generate(
                      6,
                      (index) => _VariantTile(
                        label: 'Item ${index + 1}',
                        accent: _accentFor(ds, index),
                      ),
                    ),
                  ),
                  SizedBox(height: ds.spacing.lg),
                  Text(
                    'Amplo (minColumnWidth: 280)',
                    style: ds.typography.labelLarge.copyWith(
                      color: ds.colors.onSurface,
                    ),
                  ),
                  SizedBox(height: ds.spacing.sm),
                  TrLayoutGrid(
                    minColumnWidth: 280,
                    children: List<Widget>.generate(
                      4,
                      (index) => _VariantTile(
                        label: 'Card ${index + 1}',
                        accent: _accentFor(ds, index),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Limite de Colunas (maxColumns)',
            description:
                'Impede que a grade ultrapasse o número desejado de colunas mesmo em viewports largos.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'minColumnWidth: 150, maxColumns: 3',
                    style: ds.typography.labelLarge.copyWith(
                      color: ds.colors.onSurface,
                    ),
                  ),
                  SizedBox(height: ds.spacing.sm),
                  TrLayoutGrid(
                    minColumnWidth: 150,
                    maxColumns: 3,
                    children: List<Widget>.generate(
                      6,
                      (index) => _VariantTile(
                        label: 'Coluna ${(index % 3) + 1}',
                        accent: _accentFor(ds, index),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Espaçamentos Personalizados (columnGap / rowGap)',
            description:
                'Por padrão ambos herdam TrTheme.spacing.md. Personalize independentemente para grades mais densas ou arejadas.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Denso (columnGap: sm, rowGap: xs)',
                    style: ds.typography.labelLarge.copyWith(
                      color: ds.colors.onSurface,
                    ),
                  ),
                  SizedBox(height: ds.spacing.sm),
                  TrLayoutGrid(
                    minColumnWidth: 160,
                    columnGap: ds.spacing.sm,
                    rowGap: ds.spacing.xs,
                    children: List<Widget>.generate(
                      4,
                      (index) => _VariantTile(
                        label: 'Denso ${index + 1}',
                        accent: _accentFor(ds, index),
                      ),
                    ),
                  ),
                  SizedBox(height: ds.spacing.lg),
                  Text(
                    'Arejado (columnGap: lg, rowGap: lg)',
                    style: ds.typography.labelLarge.copyWith(
                      color: ds.colors.onSurface,
                    ),
                  ),
                  SizedBox(height: ds.spacing.sm),
                  TrLayoutGrid(
                    minColumnWidth: 180,
                    columnGap: ds.spacing.lg,
                    rowGap: ds.spacing.lg,
                    children: List<Widget>.generate(
                      4,
                      (index) => _VariantTile(
                        label: 'Arejado ${index + 1}',
                        accent: _accentFor(ds, index),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Variantes',
            description:
                'Principais modos de configuração disponíveis em TrLayoutGrid.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'Padrão (minColumnWidth: 200)',
                  description:
                      'Calcula colunas automaticamente com espaçamento TrTheme.spacing.md.',
                ),
                VariantItem(
                  name: 'Limitado (maxColumns)',
                  description:
                      'Restringe o teto de colunas em telas largas mantendo o reflow no mobile.',
                ),
                VariantItem(
                  name: 'Espaçamento customizado (columnGap / rowGap)',
                  description:
                      'Controla separação horizontal e vertical de forma independente.',
                ),
                VariantItem(
                  name: 'Altura de linha (rowHeight)',
                  description:
                      'Usa auto por padrão para igualar a altura ao item mais alto da linha.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _VariantTile extends StatelessWidget {
  const _VariantTile({required this.label, required this.accent});

  final String label;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Container(
      height: 68,
      padding: EdgeInsets.all(ds.spacing.sm),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.14),
        borderRadius: ds.borderRadius.sm,
        border: Border.all(color: accent.withValues(alpha: 0.4)),
      ),
      alignment: Alignment.center,
      child: Text(
        label,
        style: ds.typography.labelMedium.copyWith(
          color: ds.colors.onSurface,
          fontWeight: FontWeight.w600,
        ),
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}

Color _accentFor(TrTheme ds, int index) {
  final colors = <Color>[
    ds.colors.primary,
    ds.colors.secondary,
    ds.colors.tertiary,
    ds.colors.success,
    ds.colors.warning,
    ds.colors.error,
  ];
  return colors[index % colors.length];
}
