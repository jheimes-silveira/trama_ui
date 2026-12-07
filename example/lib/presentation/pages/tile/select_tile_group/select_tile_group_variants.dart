import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrSelectTileGroup].
class SelectTileGroupVariantsPage extends StatefulWidget {
  /// Creates a [SelectTileGroupVariantsPage].
  const SelectTileGroupVariantsPage({super.key});

  @override
  State<SelectTileGroupVariantsPage> createState() =>
      _SelectTileGroupVariantsPageState();
}

class _SelectTileGroupVariantsPageState
    extends State<SelectTileGroupVariantsPage> {
  final _multiController = TrSelectTileGroupController<String>.multi(
    initialValue: <String>{'Wi-Fi'},
  );

  @override
  void dispose() {
    _multiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'Variantes de TrSelectTileGroup',
      description: 'SeleÃ§Ã£o mÃºltipla e bloqueio de opÃ§Ãµes desabilitadas.',
      componentPath:
          'lib/src/components/select_tile_group/tr_select_tile_group.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          ComponentSection(
            title: 'SeleÃ§Ã£o MÃºltipla',
            description: 'Permite marcar e desmarcar vÃ¡rias opÃ§Ãµes.',
            child: TrSelectTileGroup<String>(
              label: const Text('Conectividade'),
              controller: _multiController,
              children: const <TrSelectTile<String>>[
                TrSelectTile<String>(value: 'Wi-Fi', title: Text('Wi-Fi')),
                TrSelectTile<String>(
                  value: 'Bluetooth',
                  title: Text('Bluetooth'),
                ),
                TrSelectTile<String>(
                  value: 'Corporativo',
                  title: Text('Corporativo (desabilitado)'),
                  enabled: false,
                ),
              ],
            ),
          ),
          SizedBox(height: ds.spacing.sm),
        ],
      ),
    );
  }
}
