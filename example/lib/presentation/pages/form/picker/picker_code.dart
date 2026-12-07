import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

/// Code examples tab for [TrPicker].
class PickerCodePage extends StatelessWidget {
  const PickerCodePage({super.key});

  static const String _snippet = '''
TrPicker.items(
  controller: pickerController,
  items: const ['Janeiro', 'Fevereiro', 'Março'],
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
