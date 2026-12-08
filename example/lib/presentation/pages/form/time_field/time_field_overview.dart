import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrTimeField].
class TimeFieldOverviewPage extends StatefulWidget {
  /// Creates a [TimeFieldOverviewPage].
  const TimeFieldOverviewPage({super.key});

  @override
  State<TimeFieldOverviewPage> createState() => _TimeFieldOverviewPageState();
}

class _TimeFieldOverviewPageState extends State<TimeFieldOverviewPage> {
  final _controller = TrTimeFieldController();
  bool _hour24 = true;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrTimeField',
      description:
          'Campo de horário com digitação mascarada (HH:mm) e popover de '
          'seleção. Suporta formatos 24h/12h localizados e herda TrTheme.',
      componentPath: 'lib/src/components/time_field/tr_time_field.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description: 'Alterne o formato e observe o valor selecionado.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Formato 24h'),
                    value: _hour24,
                    onChanged: (value) => setState(() => _hour24 = value),
                  ),
                  SizedBox(height: ds.spacing.sm),
                  TrTimeField(
                    controller: _controller,
                    label: const Text('Horário da reunião'),
                    description:
                        const Text('Digite HH:mm ou selecione no popover.'),
                    hour24: _hour24,
                    clearable: true,
                    onChanged: (_) => setState(() {}),
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Onde usar e onde não usar',
            description: 'Diretrizes de aplicação do campo de horário.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use para horários exatos',
                  description:
                      'Ideal para agendamentos, prazos e janelas de atendimento.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Restrinja intervalos quando fizer sentido',
                  description:
                      'Use minuteInterval para limitar os minutos a múltiplos úteis.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use para intervalos de tempo',
                  description:
                      'Para durações ou períodos com data, combine com TrDateField ou componentes dedicados.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
