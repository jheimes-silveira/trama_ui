import 'package:material_ui/material_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Accessibility guidelines for [TrPopoverMenu].
class PopoverMenuAccessibilityPage extends StatelessWidget {
  /// Creates a [PopoverMenuAccessibilityPage].
  const PopoverMenuAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const DocumentationPage(
      title: 'Acessibilidade — TrPopoverMenu',
      description: 'Navegação por teclado e descarte seguro em TrPopoverMenu.',
      componentPath: 'lib/src/components/popover_menu/tr_popover_menu.dart',
      child: ComponentSection(
        title: 'Contrato Acessível',
        description: 'Garantias de interação acessível.',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              '• Cada TrItem possui área de toque mínima e suporte a Enter/Space.',
            ),
            SizedBox(height: 8),
            Text(
              '• Tecla Escape fecha o menu sem disparar callbacks dos itens.',
            ),
            SizedBox(height: 8),
            Text('• Clique fora fecha o menu sem acionar nenhum item.'),
          ],
        ),
      ),
    );
  }
}
