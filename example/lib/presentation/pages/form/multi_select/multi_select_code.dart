import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

/// Code snippets tab for `TrMultiSelect`.
class MultiSelectCodePage extends StatelessWidget {
  const MultiSelectCodePage({super.key});

  static const String _snippet = '''
TrMultiSelect<String>.search(
  label: const Text('Stack'),
  max: 3,
  sections: const [
    TrSelectSection(
      label: 'Linguagens',
      options: [
        TrSelectOption(value: 'Dart', label: 'Dart'),
        TrSelectOption(value: 'Kotlin', label: 'Kotlin'),
      ],
    ),
  ],
  onChanged: (values) => debugPrint(values.toString()),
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
