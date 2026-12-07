import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code snippets for [TrPopover].
class PopoverCodePage extends StatelessWidget {
  /// Creates a [PopoverCodePage].
  const PopoverCodePage({super.key});

  static const String _snippet = '''TrPopover(
  popoverBuilder: (context, controller) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text('Detalhes do Popover'),
        TrButton(label: 'Fechar', onPressed: controller.hide),
      ],
    );
  },
  builder: (context, controller, _) {
    return TrButton(
      label: 'Abrir Popover',
      onPressed: controller.toggle,
    );
  },
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return DocumentationPage(
      title: 'Código — TrPopover',
      description: 'Exemplo de uso com TrPopoverController e TrPopoverStyle.',
      componentPath: 'lib/src/components/popover/tr_popover.dart',
      child: ComponentSection(
        title: 'Uso Básico',
        description:
            'Controle a abertura do popover pelo builder ou por um TrPopoverController externo.',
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
