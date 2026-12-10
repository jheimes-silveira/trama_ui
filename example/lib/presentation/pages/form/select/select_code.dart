import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

/// Code snippets tab for `TrSelect`.
class SelectCodePage extends StatelessWidget {
  const SelectCodePage({super.key});

  static const String _snippet = '''
TrSelect<String>.search(
  label: const Text('Tecnologia'),
  sections: const [
    TrSelectSection(
      label: 'Linguagens',
      options: [
        TrSelectOption(value: 'Dart', label: 'Dart'),
        TrSelectOption(value: 'Kotlin', label: 'Kotlin'),
      ],
    ),
  ],
  onChanged: (value) => debugPrint(value),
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
