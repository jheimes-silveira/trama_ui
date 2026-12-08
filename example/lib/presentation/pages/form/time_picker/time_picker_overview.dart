import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrTimePicker].
class TimePickerOverviewPage extends StatefulWidget {
  /// Creates a [TimePickerOverviewPage].
  const TimePickerOverviewPage({super.key});

  @override
  State<TimePickerOverviewPage> createState() => _TimePickerOverviewPageState();
}

class _TimePickerOverviewPageState extends State<TimePickerOverviewPage> {
  final _controller24 = TrTimePickerController(
    initialTime: TrLocalTime(14, 30),
  );
  final _controller12 = TrTimePickerController(
    initialTime: TrLocalTime(14, 30),
  );

  @override
  void dispose() {
    _controller24.dispose();
    _controller12.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrTimePicker',
      description:
          'Seletor de horário por rodas com formatos 24h/12h, intervalos '
          'configuráveis e rótulos semânticos localizados.',
      componentPath: 'lib/src/components/time_picker/tr_time_picker.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description: 'Compare os modos 24h e 12h.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text('Modo 24h', style: ds.typography.labelLarge),
                  SizedBox(height: ds.spacing.sm),
                  TrTimePicker(
                    controller: _controller24,
                    hour24: true,
                    onChanged: (_) => setState(() {}),
                  ),
                  SizedBox(height: ds.spacing.lg),
                  Text('Modo 12h (AM/PM)', style: ds.typography.labelLarge),
                  SizedBox(height: ds.spacing.sm),
                  TrTimePicker(
                    controller: _controller12,
                    hour24: false,
                    onChanged: (_) => setState(() {}),
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Onde usar e onde não usar',
            description: 'Diretrizes de aplicação do seletor de horário.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use para horários livres',
                  description:
                      'Ideal quando o usuário escolhe qualquer horário do dia.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Configure intervalos coerentes',
                  description:
                      'Passos de 5, 15 ou 30 minutos reduzem esforço de seleção.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use para datas completas',
                  description:
                      'Para data e hora juntos, combine TrDateField com TrTimeField.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
