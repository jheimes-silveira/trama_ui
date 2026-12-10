import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

/// Accessibility guidelines tab for `TrAutocomplete`.
class AutocompleteAccessibilityPage extends StatelessWidget {
  const AutocompleteAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    return ListView(
      padding: EdgeInsets.all(theme.spacing.lg),
      children: <Widget>[
        Text(
          'Acessibilidade em TrAutocomplete',
          style: theme.typography.titleMedium,
        ),
        SizedBox(height: theme.spacing.sm),
        Text(
          '• Suporte completo a teclado: ArrowDown/ArrowUp destacam sugestões, Enter seleciona e Escape fecha o popover.\n'
          '• O popover não rouba o foco do campo de texto durante a digitação.\n'
          '• Estado vazio localizado via TrLocalizations.emptySearchResults.',
          style: theme.typography.bodyMedium,
        ),
      ],
    );
  }
}
