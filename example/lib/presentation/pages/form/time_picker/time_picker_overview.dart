import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

/// Overview tab for [TrTimePicker].
class TimePickerOverviewPage extends StatefulWidget {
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
    final theme = TrTheme.of(context);
    return ListView(
      padding: EdgeInsets.all(theme.spacing.lg),
      children: <Widget>[
        Text('Modo 24h', style: theme.typography.titleSmall),
        TrTimePicker(
          controller: _controller24,
          hour24: true,
          onChanged: (_) => setState(() {}),
        ),
        SizedBox(height: theme.spacing.md),
        Text('Modo 12h (AM/PM)', style: theme.typography.titleSmall),
        TrTimePicker(
          controller: _controller12,
          hour24: false,
          onChanged: (_) => setState(() {}),
        ),
      ],
    );
  }
}
