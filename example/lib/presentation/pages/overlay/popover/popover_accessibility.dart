import 'package:material_ui/material_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Accessibility guidelines for [TrPopover].
class PopoverAccessibilityPage extends StatelessWidget {
  /// Creates a [PopoverAccessibilityPage].
  const PopoverAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const DocumentationPage(
      title: 'Acessibilidade — TrPopover',
      description:
          'Diretrizes de foco, teclado e leitores de tela para TrPopover.',
      componentPath: 'lib/src/components/popover/tr_popover.dart',
      child: ComponentSection(
        title: 'Contrato Acessível',
        description: 'Comportamentos garantidos nativamente pelo componente.',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('• FocusScope com autofocus ao abrir o popover.'),
            SizedBox(height: 8),
            Text('• Fechamento via tecla Escape sem disparar ações internas.'),
            SizedBox(height: 8),
            Text('• Fechamento por clique fora via TapRegion compartilhado.'),
            SizedBox(height: 8),
            Text(
              '• Suporte a semanticsLabel para anunciar o contexto do popover.',
            ),
          ],
        ),
      ),
    );
  }
}
