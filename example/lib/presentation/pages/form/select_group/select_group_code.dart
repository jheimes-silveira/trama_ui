import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

/// Code snippets tab for `TrSelectGroup`.
class SelectGroupCodePage extends StatelessWidget {
  const SelectGroupCodePage({super.key});

  static const String _snippet = '''
TrSelectGroup<String>.checkbox(
  label: const Text('Canais'),
  validator: (value) =>
      (value == null || value.isEmpty) ? 'Selecione ao menos uma opção' : null,
  items: const [
    TrSelectGroupItem(value: 'Email', label: Text('Email')),
    TrSelectGroupItem(value: 'Push', label: Text('Push')),
  ],
);''';

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    return ListView(
      padding: EdgeInsets.all(theme.spacing.lg),
      children: <Widget>[
        SelectableText(
          _snippet,
          style: theme.typography.bodyMedium.copyWith(fontFamily: 'monospace'),
        ),
      ],
    );
  }
}
