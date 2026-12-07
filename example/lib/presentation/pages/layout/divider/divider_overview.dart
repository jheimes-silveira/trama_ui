import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrDivider].
class DividerOverviewPage extends StatefulWidget {
  /// Creates a [DividerOverviewPage].
  const DividerOverviewPage({super.key});

  @override
  State<DividerOverviewPage> createState() => _DividerOverviewPageState();
}

class _DividerOverviewPageState extends State<DividerOverviewPage> {
  Axis _axis = Axis.horizontal;
  double _thickness = 1.0;
  bool _compactPadding = false;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final baseStyle = TrDividerStyle.inherit(ds, axis: _axis);
    final customStyle = baseStyle.copyWith(
      width: _thickness,
      padding: _compactPadding
          ? EdgeInsets.zero
          : (_axis == Axis.horizontal
              ? EdgeInsets.symmetric(vertical: ds.spacing.sm)
              : EdgeInsets.symmetric(horizontal: ds.spacing.sm)),
    );

    return DocumentationPage(
      title: 'TrDivider',
      description:
          'Separador visual horizontal ou vertical derivado de TrTheme.colors.outlineVariant e TrTheme.spacing.',
      componentPath: 'lib/src/components/divider/tr_divider.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Alterne orientação, espessura e espaçamento ao redor da linha.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: <Widget>[
                      TrButton(
                        label: _axis == Axis.horizontal
                            ? 'Orientação: Horizontal'
                            : 'Orientação: Vertical',
                        onPressed: () {
                          setState(() {
                            _axis = _axis == Axis.horizontal
                                ? Axis.vertical
                                : Axis.horizontal;
                          });
                        },
                      ),
                      TrButton(
                        label: _compactPadding
                            ? 'Padding: Zero'
                            : 'Padding: Padrão (sm)',
                        variant: TrButtonVariant.outline,
                        onPressed: () {
                          setState(() => _compactPadding = !_compactPadding);
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.md),
                  Row(
                    children: <Widget>[
                      Text(
                        'Espessura: ${_thickness.toStringAsFixed(1)}px',
                        style: ds.typography.labelMedium,
                      ),
                      Expanded(
                        child: Slider(
                          min: 1.0,
                          max: 4.0,
                          divisions: 6,
                          value: _thickness,
                          onChanged: (value) =>
                              setState(() => _thickness = value),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.sm),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(ds.spacing.md),
                    decoration: BoxDecoration(
                      color: ds.colors.surfaceVariant,
                      borderRadius: ds.borderRadius.sm,
                      border: Border.all(color: ds.colors.outlineVariant),
                    ),
                    child: _axis == Axis.horizontal
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                'Seção superior',
                                style: ds.typography.bodyMedium,
                              ),
                              TrDivider(
                                axis: Axis.horizontal,
                                style: customStyle,
                              ),
                              Text(
                                'Seção inferior',
                                style: ds.typography.bodyMedium,
                              ),
                            ],
                          )
                        : SizedBox(
                            height: 48,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: <Widget>[
                                Text('Esquerda', style: ds.typography.bodyMedium),
                                TrDivider(
                                  axis: Axis.vertical,
                                  style: customStyle,
                                ),
                                Text('Direita', style: ds.typography.bodyMedium),
                              ],
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Em Contexto',
            description:
                'Divisores organizando grupos de informações sem ruído visual.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text('Resumo do Pedido', style: ds.typography.titleSmall),
                  const TrDivider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Text('Subtotal', style: ds.typography.bodyMedium),
                      Text('R\$ 240,00', style: ds.typography.bodyMedium),
                    ],
                  ),
                  const TrDivider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Text('Total', style: ds.typography.titleSmall),
                      Text('R\$ 240,00', style: ds.typography.titleSmall),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
