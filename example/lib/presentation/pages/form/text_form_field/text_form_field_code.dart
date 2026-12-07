import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

/// Code examples tab for [TrTextFormField].
class TextFormFieldCodePage extends StatelessWidget {
  const TextFormFieldCodePage({super.key});

  static const String _snippet = '''
Form(
  key: formKey,
  child: TrTextFormField(
    label: const Text('Nome'),
    validator: (v) => (v == null || v.isEmpty) ? 'Obrigatório' : null,
  ),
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
