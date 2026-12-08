import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrCollapsible].
class CollapsibleVariantsPage extends StatefulWidget {
  /// Creates a [CollapsibleVariantsPage].
  const CollapsibleVariantsPage({super.key});

  @override
  State<CollapsibleVariantsPage> createState() =>
      _CollapsibleVariantsPageState();
}

class _CollapsibleVariantsPageState extends State<CollapsibleVariantsPage> {
  bool _expanded = true;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrCollapsible — Variantes',
      description:
          'Eixos de expansão, fatores intermediários e customização de duração/curva via TrCollapsibleStyle.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Eixo de Expansão',
            description:
                'Vertical anima altura; horizontal anima largura dentro de um contêiner limitado.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text('Axis.vertical (padrão)', style: ds.typography.labelLarge),
                  SizedBox(height: ds.spacing.xs),
                  TrCollapsible(
                    value: _expanded ? 1.0 : 0.0,
                    axis: Axis.vertical,
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(ds.spacing.md),
                      decoration: BoxDecoration(
                        color: ds.colors.primaryContainer,
                        borderRadius: ds.borderRadius.sm,
                      ),
                      child: Text(
                        'Conteúdo vertical',
                        style: ds.typography.bodyMedium.copyWith(
                          color: ds.colors.onPrimaryContainer,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: ds.spacing.lg),
                  Text('Axis.horizontal', style: ds.typography.labelLarge),
                  SizedBox(height: ds.spacing.xs),
                  Row(
                    children: <Widget>[
                      TrCollapsible(
                        value: _expanded ? 1.0 : 0.0,
                        axis: Axis.horizontal,
                        child: Container(
                          padding: EdgeInsets.all(ds.spacing.md),
                          decoration: BoxDecoration(
                            color: ds.colors.secondaryContainer,
                            borderRadius: ds.borderRadius.sm,
                          ),
                          child: Text(
                            'Painel lateral',
                            style: ds.typography.bodyMedium.copyWith(
                              color: ds.colors.onSecondaryContainer,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: ds.spacing.sm),
                      TrButton(
                        label: _expanded ? 'Recolher' : 'Expandir',
                        variant: TrButtonVariant.outline,
                        onPressed: () =>
                            setState(() => _expanded = !_expanded),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Fatores Intermediários',
            description:
                'Qualquer valor entre 0.0 e 1.0 é suportado; o conteúdo é recortado por ClipRect.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  for (final value in const <double>[0.0, 0.5, 1.0])
                    Padding(
                      padding: EdgeInsets.only(bottom: ds.spacing.sm),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          SizedBox(
                            width: 40,
                            child: Text(
                              value.toStringAsFixed(1),
                              style: ds.typography.labelSmall.copyWith(
                                color: ds.colors.onSurfaceVariant,
                              ),
                            ),
                          ),
                          Expanded(
                            child: TrCollapsible(
                              value: value,
                              axis: Axis.vertical,
                              child: Container(
                                width: double.infinity,
                                padding: EdgeInsets.all(ds.spacing.sm),
                                decoration: BoxDecoration(
                                  color: ds.colors.surfaceVariant,
                                  borderRadius: ds.borderRadius.sm,
                                ),
                                child: Text(
                                  'Fator $value',
                                  style: ds.typography.bodySmall,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Variantes',
            description: 'Construtores e eixos disponíveis em TrCollapsible.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'Axis.vertical',
                  description: 'Anima altura entre 0 e a altura intrínseca.',
                ),
                VariantItem(
                  name: 'Axis.horizontal',
                  description: 'Anima largura entre 0 e a largura intrínseca.',
                ),
                VariantItem(
                  name: 'TrCollapsibleStyle.copyWith(duration/curve)',
                  description: 'Personaliza tempo e curva da transição.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
