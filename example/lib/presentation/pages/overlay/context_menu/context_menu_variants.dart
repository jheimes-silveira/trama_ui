import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrContextMenu].
class ContextMenuVariantsPage extends StatelessWidget {
  /// Creates a [ContextMenuVariantsPage].
  const ContextMenuVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'Variantes de TrContextMenu',
      description: 'Controle individual de gatilhos (apenas botão direito ou apenas long-press).',
      componentPath:
          'lib/src/components/context_menu/tr_context_menu_style.dart',
      child: ComponentSection(
        title: 'Gatilhos Configuráveis',
        description: 'Habilite ou desabilite enableSecondaryTap e enableLongPress conforme a plataforma.',
        child: TrCard(
          child: TrContextMenu(
            enableLongPress: true,
            enableSecondaryTap: true,
            menu: <Widget>[
              TrItemGroup(
                children: <Widget>[
                  TrItem(title: const Text('Inspecionar'), onPress: () {}),
                  TrItem(title: const Text('Exportar'), onPress: () {}),
                ],
              ),
            ],
            child: Padding(
              padding: EdgeInsets.all(ds.spacing.md),
              child: const Text('Alvo com botão direito e long-press ativos'),
            ),
          ),
        ),
      ),
    );
  }
}
