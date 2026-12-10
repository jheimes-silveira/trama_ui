import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrCollapsible].
class CollapsibleOverviewPage extends StatefulWidget {
  /// Creates a [CollapsibleOverviewPage].
  const CollapsibleOverviewPage({super.key});

  @override
  State<CollapsibleOverviewPage> createState() =>
      _CollapsibleOverviewPageState();
}

class _CollapsibleOverviewPageState extends State<CollapsibleOverviewPage> {
  double _value = 1.0;
  Axis _axis = Axis.vertical;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrCollapsible',
      description: 'Primitiva de colapso animado controlada por fator normalizado (0.0 a 1.0), com recorte seguro contra overflow e respeito automático a movimento reduzido.',
      componentPath: 'lib/src/components/collapsible/tr_collapsible.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description: 'Alterne entre recolhido e expandido ou ajuste o fator contínuo e o eixo de expansão.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: <Widget>[
                      TrButton(
                        label: _value > 0.5
                            ? 'Recolher (0.0)'
                            : 'Expandir (1.0)',
                        onPressed: () {
                          setState(() {
                            _value = _value > 0.5 ? 0.0 : 1.0;
                          });
                        },
                      ),
                      TrButton(
                        label: _axis == Axis.vertical
                            ? 'Eixo: Vertical'
                            : 'Eixo: Horizontal',
                        variant: TrButtonVariant.outline,
                        onPressed: () {
                          setState(() {
                            _axis = _axis == Axis.vertical
                                ? Axis.horizontal
                                : Axis.vertical;
                          });
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.md),
                  Row(
                    children: <Widget>[
                      Text(
                        'Fator: ${_value.toStringAsFixed(2)}',
                        style: ds.typography.labelMedium,
                      ),
                      Expanded(
                        child: Slider(
                          value: _value,
                          onChanged: (next) => setState(() => _value = next),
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
                    child: TrCollapsible(
                      value: _value,
                      axis: _axis,
                      child: Container(
                        width: 260,
                        padding: EdgeInsets.all(ds.spacing.md),
                        decoration: BoxDecoration(
                          color: ds.colors.primaryContainer,
                          borderRadius: ds.borderRadius.sm,
                        ),
                        child: Text(
                          'Conteúdo recolhível sem overflow em frames intermediários.',
                          style: ds.typography.bodyMedium.copyWith(
                            color: ds.colors.onPrimaryContainer,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Variantes & Estados',
            description: 'Suporta eixo vertical ou horizontal e transição suave configurada por TrCollapsibleStyle.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const <Widget>[
                VariantList(
                  variants: <VariantItem>[
                    VariantItem(
                      name: 'Axis.vertical',
                      description: 'Anima altura entre 0 e altura intrínseca.',
                    ),
                    VariantItem(
                      name: 'Axis.horizontal',
                      description:
                          'Anima largura entre 0 e largura intrínseca.',
                    ),
                  ],
                ),
                SizedBox(height: 16),
                StateList(
                  states: <StateItem>[
                    StateItem(
                      name: 'value: 0.0',
                      description:
                          'Conteúdo recolhido com foco e semântica excluídos.',
                    ),
                    StateItem(
                      name: '0.0..1.0',
                      description:
                          'Quadros intermediários recortados por ClipRect.',
                    ),
                    StateItem(
                      name: 'value: 1.0',
                      description: 'Conteúdo totalmente visível e interagível.',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
