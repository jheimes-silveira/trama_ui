import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

/// Overview tab for [TrSelectGroup].
class SelectGroupOverviewPage extends StatefulWidget {
  const SelectGroupOverviewPage({super.key});

  @override
  State<SelectGroupOverviewPage> createState() =>
      _SelectGroupOverviewPageState();
}

class _SelectGroupOverviewPageState extends State<SelectGroupOverviewPage> {
  final TrSelectGroupController<String> _planController =
      TrSelectGroupController<String>.radio(value: 'Mensal');

  @override
  void dispose() {
    _planController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    return ListView(
      padding: EdgeInsets.all(theme.spacing.lg),
      children: <Widget>[
        TrSelectGroup<String>.radio(
          controller: _planController,
          label: const Text('Plano de assinatura'),
          description: const Text('Escolha a periodicidade de cobrança.'),
          items: const <TrSelectGroupItem<String>>[
            TrSelectGroupItem<String>(
              value: 'Mensal',
              label: Text('Mensal'),
              description: Text('Cobrança todo mês.'),
            ),
            TrSelectGroupItem<String>(
              value: 'Anual',
              label: Text('Anual'),
              description: Text('20% de desconto.'),
            ),
          ],
        ),
      ],
    );
  }
}
