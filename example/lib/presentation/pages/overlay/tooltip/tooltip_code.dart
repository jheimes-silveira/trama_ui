import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code snippets for [TrTooltip].
class TooltipCodePage extends StatelessWidget {
  /// Creates a [TooltipCodePage].
  const TooltipCodePage({super.key});

  static const String _snippet = '''TrTooltip(
  hoverEnterDuration: const Duration(milliseconds: 500),
  semanticsTooltip: 'Atalho Ctrl+K',
  tip: const Text('Atalho Ctrl+K'),
  child: TrButton(
    label: 'Buscar',
    onPressed: () {},
  ),
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return DocumentationPage(
      title: 'Código — TrTooltip',
      description:
          'Exemplo de uso de TrTooltip com hoverEnterDuration e semanticsTooltip.',
      componentPath: 'lib/src/components/tooltip/tr_tooltip.dart',
      child: ComponentSection(
        title: 'Uso Básico',
        description: 'Forneça tip ou tipBuilder e envolva o widget alvo.',
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(ds.spacing.md),
          decoration: BoxDecoration(
            color: ds.colors.surfaceContainerHighest,
            borderRadius: ds.borderRadius.sm,
          ),
          child: SelectableText(
            _snippet,
            style: ds.typography.bodySmall.copyWith(fontFamily: 'monospace'),
          ),
        ),
      ),
    );
  }
}
