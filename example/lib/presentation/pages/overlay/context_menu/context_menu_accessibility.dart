import 'package:material_ui/material_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Accessibility guidelines for [TrContextMenu].
class ContextMenuAccessibilityPage extends StatelessWidget {
  /// Creates a [ContextMenuAccessibilityPage].
  const ContextMenuAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const DocumentationPage(
      title: 'Acessibilidade — TrContextMenu',
      description:
          'Suporte multi-dispositivo e descarte seguro em TrContextMenu.',
      componentPath: 'lib/src/components/context_menu/tr_context_menu.dart',
      child: ComponentSection(
        title: 'Contrato Acessível',
        description: 'Garantias para desktop, web e dispositivos de toque.',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              '• Suporta kSecondaryMouseButton em desktop/web e long-press em mobile.',
            ),
            SizedBox(height: 8),
            Text(
              '• Fechamento seguro via clique fora (TapRegion) e tecla Escape.',
            ),
            SizedBox(height: 8),
            Text(
              '• Reposicionamento automático dentro da viewport via TrPortal.',
            ),
          ],
        ),
      ),
    );
  }
}
