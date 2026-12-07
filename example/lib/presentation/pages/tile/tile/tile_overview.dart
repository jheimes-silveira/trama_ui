import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrTile].
class TileOverviewPage extends StatefulWidget {
  /// Creates a [TileOverviewPage].
  const TileOverviewPage({super.key});

  @override
  State<TileOverviewPage> createState() => _TileOverviewPageState();
}

class _TileOverviewPageState extends State<TileOverviewPage> {
  int _tapCount = 0;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrTile',
      description:
          'Linha interativa reutilizÃ¡vel com prefix, title, subtitle, details e suffix, construÃ­da sobre TrTappable com suporte a teclado, foco e tema claro/escuro.',
      componentPath: 'lib/src/components/tile/tr_tile.dart',
      child: ComponentSection(
        title: 'Playground Interativo',
        description: 'Toque ou ative via teclado para disparar onPress.',
        child: TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              TrTile(
                prefix: TrIcon(TrIcons.notifications),
                title: const Text('NotificaÃ§Ãµes'),
                subtitle: const Text('Alertas de pedidos e mensagens'),
                details: Text('$_tapCount cliques'),
                suffix: TrIcon(TrIcons.chevronRight),
                onPress: () => setState(() => _tapCount++),
              ),
              SizedBox(height: ds.spacing.sm),
              Text(
                'Total de ativaÃ§Ãµes: $_tapCount',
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
