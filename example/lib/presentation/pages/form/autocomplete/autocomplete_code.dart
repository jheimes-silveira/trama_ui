import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

/// Code snippets tab for `TrAutocomplete`.
class AutocompleteCodePage extends StatelessWidget {
  const AutocompleteCodePage({super.key});

  static const String _snippet = '''
TrAutocomplete(
  label: const Text('Cidade'),
  hint: 'Digite o nome da cidade',
  options: const ['Brasília', 'Belo Horizonte', 'Curitiba'],
  onSelected: (value) => debugPrint(value),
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
