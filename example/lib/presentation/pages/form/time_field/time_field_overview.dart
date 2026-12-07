import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

/// Overview tab for [TrTimeField].
class TimeFieldOverviewPage extends StatefulWidget {
  const TimeFieldOverviewPage({super.key});

  @override
  State<TimeFieldOverviewPage> createState() => _TimeFieldOverviewPageState();
}

class _TimeFieldOverviewPageState extends State<TimeFieldOverviewPage> {
  final _controller = TrTimeFieldController();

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
        TrTimeField(
          controller: _controller,
          label: const Text('Horário da reunião'),
          description: const Text('Digite HH:mm ou selecione no popover.'),
          clearable: true,
        ),
      ],
    );
  }
}
