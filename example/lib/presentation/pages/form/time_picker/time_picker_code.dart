import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

/// Code examples tab for [TrTimePicker].
class TimePickerCodePage extends StatelessWidget {
  const TimePickerCodePage({super.key});

  static const String _snippet = '''
TrTimePicker(
  controller: timePickerController,
  hour24: true,
)
''';

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    return ListView(
      padding: EdgeInsets.all(theme.spacing.lg),
      children: <Widget>[
        SelectableText(_snippet, style: theme.typography.bodySmall),
      ],
    );
  }
}
