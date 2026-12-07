import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrProgress].
class ProgressOverviewPage extends StatefulWidget {
  /// Creates a [ProgressOverviewPage].
  const ProgressOverviewPage({super.key});

  @override
  State<ProgressOverviewPage> createState() => _ProgressOverviewPageState();
}

class _ProgressOverviewPageState extends State<ProgressOverviewPage> {
  double _value = 0.5;
  bool _indeterminate = false;
  TrProgressVariant _variant = TrProgressVariant.linear;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrProgress',
      description:
          'Indicador de progresso linear ou circular nos modos determinado (com clamp determinístico em [0.0, 1.0]) e indeterminado.',
      componentPath: 'lib/src/components/progress/tr_progress.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Alterne entre linear/circular, determinado/indeterminado e ajuste o percentual.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: <Widget>[
                      TrButton(
                        label: _variant == TrProgressVariant.linear
                            ? 'Forma: Linear'
                            : 'Forma: Circular',
                        onPressed: () {
                          setState(() {
                            _variant = _variant == TrProgressVariant.linear
                                ? TrProgressVariant.circular
                                : TrProgressVariant.linear;
                          });
                        },
                      ),
                      TrButton(
                        label: _indeterminate
                            ? 'Modo: Indeterminado'
                            : 'Modo: Determinado',
                        variant: TrButtonVariant.outline,
                        onPressed: () {
                          setState(() => _indeterminate = !_indeterminate);
                        },
                      ),
                    ],
                  ),
                  if (!_indeterminate) ...<Widget>[
                    SizedBox(height: ds.spacing.md),
                    Row(
                      children: <Widget>[
                        Text(
                          'Valor: ${(_value * 100).round()}%',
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
                  ],
                  SizedBox(height: ds.spacing.md),
                  Center(
                    child: _variant == TrProgressVariant.linear
                        ? TrProgress(
                            value: _indeterminate ? null : _value,
                            semanticsLabel: 'Progresso da tarefa',
                          )
                        : TrProgress.circular(
                            value: _indeterminate ? null : _value,
                            size: 40,
                            strokeWidth: 4,
                            semanticsLabel: 'Progresso circular da tarefa',
                          ),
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
