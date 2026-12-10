import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

/// Code examples tab for [TrTextField].
class TextFieldCodePage extends StatelessWidget {
  const TextFieldCodePage({super.key});

  static const String _snippet = '''
TrTextField.cpf(
  label: const Text('CPF'),
  clearable: true,
)

TrTextField.password(
  label: const Text('Senha'),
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
