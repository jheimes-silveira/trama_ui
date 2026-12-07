import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrPopoverMenu].
class PopoverMenuOverviewPage extends StatefulWidget {
  /// Creates a [PopoverMenuOverviewPage].
  const PopoverMenuOverviewPage({super.key});

  @override
  State<PopoverMenuOverviewPage> createState() =>
      _PopoverMenuOverviewPageState();
}

class _PopoverMenuOverviewPageState extends State<PopoverMenuOverviewPage> {
  String _lastAction = 'Nenhuma aÃ§Ã£o selecionada';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrPopoverMenu',
      description:
          'Menu suspenso ancorado que compÃµe TrPopover com TrItemGroup e TrItem, fechando automaticamente ao selecionar um item, clicar fora ou pressionar Escape.',
      componentPath: 'lib/src/components/popover_menu/tr_popover_menu.dart',
      child: ComponentSection(
        title: 'Playground Interativo',
        description: 'Abra o menu e selecione uma aÃ§Ã£o para ver o feedback.',
        child: TrCard(
          child: Wrap(
            spacing: ds.spacing.md,
            runSpacing: ds.spacing.sm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: <Widget>[
              TrPopoverMenu(
                menu: <Widget>[
                  TrItemGroup(
                    children: <Widget>[
                      TrItem(
                        prefix: TrIcon(TrIcons.fileText),
                        title: const Text('Editar registro'),
                        onPress: () => setState(
                          () => _lastAction = 'Editar registro',
                        ),
                      ),
                      TrItem(
                        prefix: TrIcon(TrIcons.copy),
                        title: const Text('Duplicar'),
                        onPress: () => setState(() => _lastAction = 'Duplicar'),
                      ),
                    ],
                  ),
                ],
                builder: (context, controller, _) => TrButton(
                  label: 'Abrir Menu',
                  onPressed: controller.toggle,
                ),
              ),
              Text(
                'Ãšltima aÃ§Ã£o: $_lastAction',
                style: ds.typography.bodySmall.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
