import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

/// Code examples tab for [TrDateField].
class DateFieldCodePage extends StatelessWidget {
  const DateFieldCodePage({super.key});

  static const String _snippet = '''
TrDateField(
  controller: dateController,
  label: const Text('Data'),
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
