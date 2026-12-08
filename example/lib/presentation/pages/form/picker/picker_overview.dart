import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrPicker].
class PickerOverviewPage extends StatefulWidget {
  /// Creates a [PickerOverviewPage].
  const PickerOverviewPage({super.key});

  @override
  State<PickerOverviewPage> createState() => _PickerOverviewPageState();
}

class _PickerOverviewPageState extends State<PickerOverviewPage> {
  static const _months = <String>[
    'Janeiro',
    'Fevereiro',
    'Março',
    'Abril',
    'Maio',
    'Junho',
  ];

  final _controller = TrPickerController();
  bool _loop = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrPicker',
      description:
          'Seletor por rodas com uma ou várias colunas, loop contínuo e '
          'rótulos semânticos por coluna. Herda tokens de TrTheme.',
      componentPath: 'lib/src/components/picker/tr_picker.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description: 'Alterne o loop e observe o valor selecionado.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Loop contínuo'),
                    value: _loop,
                    onChanged: (value) => setState(() => _loop = value),
                  ),
                  SizedBox(height: ds.spacing.sm),
                  TrPicker(
                    controller: _controller,
                    wheels: <TrPickerWheel>[
                      TrPickerWheel(
                        loop: _loop,
                        semanticsLabel: 'Mês',
                        children: <Widget>[for (final m in _months) Text(m)],
                      ),
                    ],
                    onChanged: (_) => setState(() {}),
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Onde usar e onde não usar',
            description: 'Diretrizes de aplicação do seletor de rodas.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use para coleções pequenas e ordenadas',
                  description:
                      'Meses, anos, horas e minutos são candidatos naturais para seletores de roda.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Combine múltiplas rodas para valores compostos',
                  description:
                      'Ano/mês ou hora/minuto podem ser selecionados em colunas adjacentes.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use para dados dinâmicos extensos',
                  description:
                      'Listas longas ou carregadas remotamente devem usar busca (TrSelect).',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
