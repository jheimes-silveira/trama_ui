import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrContextMenu].
class ContextMenuOverviewPage extends StatefulWidget {
  /// Creates a [ContextMenuOverviewPage].
  const ContextMenuOverviewPage({super.key});

  @override
  State<ContextMenuOverviewPage> createState() =>
      _ContextMenuOverviewPageState();
}

class _ContextMenuOverviewPageState extends State<ContextMenuOverviewPage> {
  String _lastAction = 'Nenhuma aÃ§Ã£o executada';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrContextMenu',
      description:
          'Menu contextual acionado por clique direito (kSecondaryMouseButton) em Web/Desktop e long-press em mobile, ancorado via TrPortal na posiÃ§Ã£o exata do gesto.',
      componentPath: 'lib/src/components/context_menu/tr_context_menu.dart',
      child: ComponentSection(
        title: 'Playground Interativo',
        description:
            'Clique com o botÃ£o direito ou pressione e segure na Ã¡rea abaixo.',
        child: TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              TrContextMenu(
                menu: <Widget>[
                  TrItemGroup(
                    children: <Widget>[
                      TrItem(
                        prefix: TrIcon(TrIcons.copy),
                        title: const Text('Copiar texto'),
                        onPress: () =>
                            setState(() => _lastAction = 'Copiar texto'),
                      ),
                      TrItem(
                        prefix: TrIcon(TrIcons.fileText),
                        title: const Text('Renomear'),
                        onPress: () => setState(() => _lastAction = 'Renomear'),
                      ),
                    ],
                  ),
                ],
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(ds.spacing.lg),
                  decoration: BoxDecoration(
                    color: ds.colors.surfaceVariant,
                    borderRadius: ds.borderRadius.md,
                    border: Border.all(color: ds.colors.outlineVariant),
                  ),
                  child: const Text(
                    'Ãrea Contexto â€” clique com o botÃ£o direito ou segure aqui',
                  ),
                ),
              ),
              SizedBox(height: ds.spacing.sm),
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
