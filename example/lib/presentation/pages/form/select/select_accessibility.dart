import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

/// Accessibility guidelines tab for `TrSelect`.
class SelectAccessibilityPage extends StatelessWidget {
  const SelectAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    return ListView(
      padding: EdgeInsets.all(theme.spacing.lg),
      children: <Widget>[
        Text(
          'Acessibilidade em TrSelect',
          style: theme.typography.titleMedium,
        ),
        SizedBox(height: theme.spacing.sm),
        Text(
          '• O gatilho expõe Semantics(button: true, expanded, value) para leitores de tela.\n'
          '• Cada opção anuncia estado selecionado e habilitado.\n'
          '• O estado vazio de busca utiliza TrLocalizations.emptySearchResults.',
          style: theme.typography.bodyMedium,
        ),
      ],
    );
  }
}
