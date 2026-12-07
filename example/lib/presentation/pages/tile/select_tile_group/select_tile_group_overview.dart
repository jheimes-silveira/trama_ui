import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrSelectTileGroup].
class SelectTileGroupOverviewPage extends StatefulWidget {
  /// Creates a [SelectTileGroupOverviewPage].
  const SelectTileGroupOverviewPage({super.key});

  @override
  State<SelectTileGroupOverviewPage> createState() =>
      _SelectTileGroupOverviewPageState();
}

class _SelectTileGroupOverviewPageState
    extends State<SelectTileGroupOverviewPage> {
  final _controller = TrSelectTileGroupController<String>.radio(
    initialValue: 'Claro',
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrSelectTileGroup',
      description:
          'Grupo de tiles selecionáveis com suporte a seleção única (radio) e múltipla, controller reativo, bloqueio por item e integração com FormField.',
      componentPath:
          'lib/src/components/select_tile_group/tr_select_tile_group.dart',
      child: ComponentSection(
        title: 'Seleção Única',
        description: 'Toque em uma opção para alternar o tema selecionado.',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            TrSelectTileGroup<String>(
              label: const Text('Aparência'),
              controller: _controller,
              onChange: (_) => setState(() {}),
              children: const <TrSelectTile<String>>[
                TrSelectTile<String>(value: 'Claro', title: Text('Claro')),
                TrSelectTile<String>(value: 'Escuro', title: Text('Escuro')),
                TrSelectTile<String>(value: 'Sistema', title: Text('Sistema')),
              ],
            ),
            SizedBox(height: ds.spacing.sm),
            Text(
              'Selecionado: ${_controller.value.join(', ')}',
              style: ds.typography.bodySmall.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
