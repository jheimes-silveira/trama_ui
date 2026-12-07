import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

/// Overview tab for [TrDateField].
class DateFieldOverviewPage extends StatefulWidget {
  const DateFieldOverviewPage({super.key});

  @override
  State<DateFieldOverviewPage> createState() => _DateFieldOverviewPageState();
}

class _DateFieldOverviewPageState extends State<DateFieldOverviewPage> {
  final _controller = TrDateFieldController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    return ListView(
      padding: EdgeInsets.all(theme.spacing.lg),
      children: <Widget>[
        TrDateField(
          controller: _controller,
          label: const Text('Data de nascimento'),
          description: const Text('Digite dd/MM/yyyy ou selecione no calendário.'),
          clearable: true,
        ),
      ],
    );
  }
}
