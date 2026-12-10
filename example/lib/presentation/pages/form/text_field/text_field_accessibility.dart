import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

/// Accessibility tab for [TrTextField].
class TextFieldAccessibilityPage extends StatelessWidget {
  const TextFieldAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    return ListView(
      padding: EdgeInsets.all(theme.spacing.lg),
      children: <Widget>[
        Text(
          'TrTextField integra TrLabel com liveRegion para mensagens de erro, '
          'tooltip localizado no botão de limpar e alternância de visibilidade '
          'de senha.',
          style: theme.typography.bodyMedium,
        ),
      ],
    );
  }
}
