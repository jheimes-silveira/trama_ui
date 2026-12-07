import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrFocusedOutline].
class FocusedOutlineOverviewPage extends StatefulWidget {
  /// Creates a [FocusedOutlineOverviewPage].
  const FocusedOutlineOverviewPage({super.key});

  @override
  State<FocusedOutlineOverviewPage> createState() =>
      _FocusedOutlineOverviewPageState();
}

class _FocusedOutlineOverviewPageState
    extends State<FocusedOutlineOverviewPage> {
  bool _focused = true;
  double _width = 2.0;
  double _spacing = 2.0;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final style = TrFocusedOutlineStyle.inherit(ds).copyWith(
      width: _width,
      spacing: _spacing,
    );

    return DocumentationPage(
      title: 'TrFocusedOutline',
      description:
          'Desenha um anel de foco acessível derivado de TrTheme.colors.primary e TrTheme.borderRadius sem deslocar o layout do elemento envolvido.',
      componentPath:
          'lib/src/components/focused_outline/tr_focused_outline.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Simule o estado focado e ajuste espessura e espaçamento externo do anel.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Estado focado (focused)'),
                    value: _focused,
                    onChanged: (value) => setState(() => _focused = value),
                  ),
                  Row(
                    children: <Widget>[
                      Text(
                        'Espessura: ${_width.toStringAsFixed(1)}px',
                        style: ds.typography.labelMedium,
                      ),
                      Expanded(
                        child: Slider(
                          min: 1.0,
                          max: 4.0,
                          divisions: 6,
                          value: _width,
                          onChanged: (next) => setState(() => _width = next),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: <Widget>[
                      Text(
                        'Outset: ${_spacing.toStringAsFixed(1)}px',
                        style: ds.typography.labelMedium,
                      ),
                      Expanded(
                        child: Slider(
                          min: 0.0,
                          max: 6.0,
                          divisions: 6,
                          value: _spacing,
                          onChanged: (next) => setState(() => _spacing = next),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.md),
                  Center(
                    child: TrFocusedOutline(
                      focused: _focused,
                      style: style,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: ds.spacing.lg,
                          vertical: ds.spacing.md,
                        ),
                        decoration: BoxDecoration(
                          color: ds.colors.surface,
                          borderRadius: ds.borderRadius.sm,
                          border: Border.all(color: ds.colors.outline),
                        ),
                        child: Text(
                          _focused ? 'Elemento Focado' : 'Elemento Sem Foco',
                          style: ds.typography.titleSmall,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Estados',
            description:
                'Comportamento visual conforme o foco e o modo de destaque.',
            child: StateList(
              states: <StateItem>[
                StateItem(
                  name: 'focused: false',
                  description: 'Renderiza apenas o child sem anel externo.',
                ),
                StateItem(
                  name: 'focused: true',
                  description:
                      'Exibe contorno concêntrico com TrTheme.colors.primary.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
