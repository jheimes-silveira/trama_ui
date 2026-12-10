import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrPopoverMenu].
class PopoverMenuVariantsPage extends StatelessWidget {
  /// Creates a [PopoverMenuVariantsPage].
  const PopoverMenuVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'Variantes de TrPopoverMenu',
      description: 'Menu com múltiplos grupos e menu persistente (closeOnSelect: false).',
      componentPath:
          'lib/src/components/popover_menu/tr_popover_menu_style.dart',
      child: ComponentSection(
        title: 'Múltiplos Grupos',
        description: 'Agrupamento semântico de ações com TrItemGroup.',
        child: TrCard(
          child: Wrap(
            spacing: ds.spacing.md,
            children: <Widget>[
              TrPopoverMenu(
                menu: <Widget>[
                  TrItemGroup(
                    children: <Widget>[
                      TrItem(title: const Text('Perfil'), onPress: () {}),
                      TrItem(title: const Text('Preferências'), onPress: () {}),
                    ],
                  ),
                  TrItemGroup(
                    children: <Widget>[
                      TrItem(title: const Text('Sair'), onPress: () {}),
                    ],
                  ),
                ],
                builder: (context, controller, _) => TrButton(
                  label: 'Menu com 2 grupos',
                  onPressed: controller.toggle,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
