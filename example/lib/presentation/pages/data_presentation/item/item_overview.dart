import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrItem].
class ItemOverviewPage extends StatefulWidget {
  /// Creates an [ItemOverviewPage].
  const ItemOverviewPage({super.key});

  @override
  State<ItemOverviewPage> createState() => _ItemOverviewPageState();
}

class _ItemOverviewPageState extends State<ItemOverviewPage> {
  bool _selected = false;
  bool _enabled = true;
  int _clicks = 0;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrItem',
      description:
          'Linha estruturada para listas e menus com prefix, title, subtitle, details e suffix, respondendo a estados hover, pressed, selected e disabled.',
      componentPath: 'lib/src/components/item/tr_item.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Alterne seleÃ§Ã£o e habilitaÃ§Ã£o ou clique no item para inspecionar feedback tÃ¡til.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Selecionado (selected)'),
                    value: _selected,
                    onChanged: (value) => setState(() => _selected = value),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Habilitado (enabled)'),
                    value: _enabled,
                    onChanged: (value) => setState(() => _enabled = value),
                  ),
                  SizedBox(height: ds.spacing.sm),
                  TrItem(
                    enabled: _enabled,
                    selected: _selected,
                    prefix: TrIcon(TrIcons.notifications),
                    title: const Text('NotificaÃ§Ãµes do sistema'),
                    subtitle: const Text('Alertas de pedidos e faturamento'),
                    details: Text('$_clicks cliques'),
                    suffix: TrIcon(TrIcons.chevronRight),
                    onPress: () => setState(() => _clicks++),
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
