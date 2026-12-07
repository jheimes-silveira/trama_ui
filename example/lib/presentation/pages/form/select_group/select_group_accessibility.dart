import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

/// Accessibility guidelines tab for `TrSelectGroup`.
class SelectGroupAccessibilityPage extends StatelessWidget {
  const SelectGroupAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    return ListView(
      padding: EdgeInsets.all(theme.spacing.lg),
      children: <Widget>[
        Text(
          'Acessibilidade em TrSelectGroup',
          style: theme.typography.titleMedium,
        ),
        SizedBox(height: theme.spacing.sm),
        Text(
          '• Modo rádio usa TrRadio com inMutuallyExclusiveGroup: true.\n'
          '• Modo checkbox usa TrCheckbox com estado checked anunciado.\n'
          '• Mensagens de erro de validação usam Semantics(liveRegion: true) via TrLabel.',
          style: theme.typography.bodyMedium,
        ),
      ],
    );
  }
}
