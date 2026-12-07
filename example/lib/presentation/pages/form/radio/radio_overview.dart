import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrRadio].
class RadioOverviewPage extends StatefulWidget {
  /// Creates a [RadioOverviewPage].
  const RadioOverviewPage({super.key});

  @override
  State<RadioOverviewPage> createState() => _RadioOverviewPageState();
}

class _RadioOverviewPageState extends State<RadioOverviewPage> {
  String _selected = 'pix';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrRadio',
      description:
          'Controle de seleção exclusiva tipado (TrRadio<T>) com composição opcional de TrLabel e Semantics.',
      componentPath: 'lib/src/components/radio/tr_radio.dart',
      child: ComponentSection(
        title: 'Playground Interativo',
        description: 'Selecione uma forma de pagamento.',
        child: TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              TrRadio<String>(
                value: 'pix',
                groupValue: _selected,
                label: const Text('Pix'),
                description: const Text('Aprovação instantânea.'),
                onChanged: (next) => setState(() => _selected = next),
              ),
              SizedBox(height: ds.spacing.sm),
              TrRadio<String>(
                value: 'boleto',
                groupValue: _selected,
                label: const Text('Boleto bancário'),
                description: const Text('Compensação em até 2 dias úteis.'),
                onChanged: (next) => setState(() => _selected = next),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
