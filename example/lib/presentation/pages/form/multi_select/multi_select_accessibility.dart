import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

/// Accessibility guidelines tab for `TrMultiSelect`.
class MultiSelectAccessibilityPage extends StatelessWidget {
  const MultiSelectAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    return ListView(
      padding: EdgeInsets.all(theme.spacing.lg),
      children: <Widget>[
        Text(
          'Acessibilidade em TrMultiSelect',
          style: theme.typography.titleMedium,
        ),
        SizedBox(height: theme.spacing.sm),
        Text(
          '• Cada chip removível expõe Semantics(button: true, label: "Remover <item>").\n'
          '• Limites min/max desabilitam opções excedentes sem perda de foco.\n'
          '• Busca sem resultados exibe mensagem localizada via TrLocalizations.',
          style: theme.typography.bodyMedium,
        ),
      ],
    );
  }
}
