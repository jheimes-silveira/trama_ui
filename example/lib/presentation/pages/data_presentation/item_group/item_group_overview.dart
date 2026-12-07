import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrItemGroup].
class ItemGroupOverviewPage extends StatefulWidget {
  /// Creates an [ItemGroupOverviewPage].
  const ItemGroupOverviewPage({super.key});

  @override
  State<ItemGroupOverviewPage> createState() => _ItemGroupOverviewPageState();
}

class _ItemGroupOverviewPageState extends State<ItemGroupOverviewPage> {
  String _lastTapped = 'Nenhum item acionado';
  bool _showDividers = true;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrItemGroup',
      description:
          'Container agrupador de itens com borda unificada e inserÃ§Ã£o automÃ¡tica de exatamente N-1 divisores entre N filhos (e 0 quando vazio).',
      componentPath: 'lib/src/components/item_group/tr_item_group.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Toque nos itens agrupados ou alterne a exibiÃ§Ã£o automÃ¡tica de divisores.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Exibir N-1 divisores (showDividers)'),
                    value: _showDividers,
                    onChanged: (value) => setState(() => _showDividers = value),
                  ),
                  SizedBox(height: ds.spacing.sm),
                  TrItemGroup(
                    showDividers: _showDividers,
                    label: const Text('PreferÃªncias da conta'),
                    description: Text('Ãšltima aÃ§Ã£o: $_lastTapped'),
                    children: <Widget>[
                      TrItem(
                        prefix: TrIcon(TrIcons.user),
                        title: const Text('Perfil'),
                        suffix: TrIcon(TrIcons.chevronRight),
                        onPress: () => setState(() => _lastTapped = 'Perfil'),
                      ),
                      TrItem(
                        prefix: TrIcon(TrIcons.notifications),
                        title: const Text('NotificaÃ§Ãµes'),
                        suffix: TrIcon(TrIcons.chevronRight),
                        onPress: () =>
                            setState(() => _lastTapped = 'NotificaÃ§Ãµes'),
                      ),
                      TrItem(
                        prefix: TrIcon(TrIcons.key),
                        title: const Text('SeguranÃ§a'),
                        suffix: TrIcon(TrIcons.chevronRight),
                        onPress: () =>
                            setState(() => _lastTapped = 'SeguranÃ§a'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
