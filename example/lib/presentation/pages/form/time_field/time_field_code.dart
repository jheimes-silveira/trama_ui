import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

/// Code examples tab for [TrTimeField].
class TimeFieldCodePage extends StatelessWidget {
  const TimeFieldCodePage({super.key});

  static const String _snippet = '''
TrTimeField(
  controller: timeController,
  label: const Text('Horário'),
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
