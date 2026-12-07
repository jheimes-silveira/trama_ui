import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrLabel].
class LabelOverviewPage extends StatefulWidget {
  /// Creates a [LabelOverviewPage].
  const LabelOverviewPage({super.key});

  @override
  State<LabelOverviewPage> createState() => _LabelOverviewPageState();
}

class _LabelOverviewPageState extends State<LabelOverviewPage> {
  TrLabelAxis _axis = TrLabelAxis.vertical;
  TrLabelState _state = TrLabelState.normal;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrLabel',
      description:
          'Primitiva de rótulo, descrição e mensagem de erro para controles de formulário em layout vertical ou horizontal.',
      componentPath: 'lib/src/components/label/tr_label.dart',
      child: ComponentSection(
        title: 'Playground Interativo',
        description: 'Alterne entre orientação e estados semânticos.',
        child: TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Wrap(
                spacing: ds.spacing.sm,
                runSpacing: ds.spacing.sm,
                children: <Widget>[
                  for (final axis in TrLabelAxis.values)
                    TrButton(
                      label: axis.name,
                      variant: _axis == axis
                          ? TrButtonVariant.primary
                          : TrButtonVariant.outline,
                      onPressed: () => setState(() => _axis = axis),
                    ),
                ],
              ),
              SizedBox(height: ds.spacing.sm),
              Wrap(
                spacing: ds.spacing.sm,
                runSpacing: ds.spacing.sm,
                children: <Widget>[
                  for (final state in TrLabelState.values)
                    TrButton(
                      label: state.name,
                      variant: _state == state
                          ? TrButtonVariant.secondary
                          : TrButtonVariant.outline,
                      onPressed: () => setState(() => _state = state),
                    ),
                ],
              ),
              SizedBox(height: ds.spacing.md),
              TrLabel(
                axis: _axis,
                state: _state,
                label: const Text('E-mail corporativo'),
                description: const Text('Usado para notificações da conta.'),
                error: _state == TrLabelState.error
                    ? const Text('Campo obrigatório')
                    : null,
                child: Container(
                  width: _axis == TrLabelAxis.horizontal ? 24 : 240,
                  height: _axis == TrLabelAxis.horizontal ? 24 : 40,
                  decoration: BoxDecoration(
                    color: ds.colors.surfaceVariant,
                    borderRadius: ds.borderRadius.xs,
                    border: Border.all(color: ds.colors.outline),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
