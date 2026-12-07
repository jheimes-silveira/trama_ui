import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrButton].
class ButtonVariantsPage extends StatelessWidget {
  /// Creates a [ButtonVariantsPage].
  const ButtonVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrButton — Variantes',
      description: 'Todas as 6 variantes semânticas e estado de carregamento.',
      child: ComponentSection(
        title: 'Variantes Semânticas',
        description: 'primary, secondary, destructive, outline, ghost e text.',
        child: Wrap(
          spacing: ds.spacing.md,
          runSpacing: ds.spacing.md,
          children: <Widget>[
            for (final variant in TrButtonVariant.values)
              TrButton(
                label: variant.name,
                variant: variant,
                onPressed: () {},
              ),
            TrButton(
              label: 'Carregando',
              isLoading: true,
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
