import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrPersistentSheet].
class PersistentSheetOverviewPage extends StatefulWidget {
  /// Creates a [PersistentSheetOverviewPage].
  const PersistentSheetOverviewPage({super.key});

  @override
  State<PersistentSheetOverviewPage> createState() =>
      _PersistentSheetOverviewPageState();
}

class _PersistentSheetOverviewPageState
    extends State<PersistentSheetOverviewPage> {
  final TrPersistentSheetController _controller = TrPersistentSheetController(
    initialOpen: true,
  );
  int _bodyActionCount = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrPersistentSheet',
      description:
          'Folha persistente nÃ£o-modal integrada ao TrScaffold que mantÃ©m o conteÃºdo subjacente interativo enquanto aberta e suporta close() idempotente via TrPersistentSheetController.',
      componentPath:
          'lib/src/components/persistent_sheet/tr_persistent_sheet.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo com TrScaffold',
            description:
                'Abra e feche o sheet persistente enquanto interage com o botÃ£o no body do TrScaffold.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  ListenableBuilder(
                    listenable: _controller,
                    builder: (context, _) {
                      return Wrap(
                        spacing: ds.spacing.sm,
                        runSpacing: ds.spacing.sm,
                        children: <Widget>[
                          TrButton(
                            label: _controller.isOpen
                                ? 'Fechar Sheet'
                                : 'Abrir Sheet',
                            onPressed: _controller.toggle,
                          ),
                          TrButton(
                            label: 'close() idempotente',
                            variant: TrButtonVariant.outline,
                            onPressed: _controller.close,
                          ),
                        ],
                      );
                    },
                  ),
                  SizedBox(height: ds.spacing.md),
                  Container(
                    height: 360,
                    decoration: BoxDecoration(
                      borderRadius: ds.borderRadius.sm,
                      border: Border.all(color: ds.colors.outline),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: TrScaffold(
                      body: ListView(
                        padding: EdgeInsets.all(ds.spacing.md),
                        children: <Widget>[
                          Text(
                            'ConteÃºdo do TrScaffold',
                            style: ds.typography.titleMedium,
                          ),
                          SizedBox(height: ds.spacing.xs),
                          Text(
                            'Cliques no body com sheet aberto: $_bodyActionCount',
                            style: ds.typography.bodySmall.copyWith(
                              color: ds.colors.onSurfaceVariant,
                            ),
                          ),
                          SizedBox(height: ds.spacing.sm),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: TrButton(
                              label: 'AÃ§Ã£o no Body',
                              onPressed: () =>
                                  setState(() => _bodyActionCount++),
                            ),
                          ),
                        ],
                      ),
                      bottomSheet: TrPersistentSheet(
                        controller: _controller,
                        builder: (sheetContext, controller) {
                          return Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                'Resumo do Carrinho',
                                style: ds.typography.titleSmall,
                              ),
                              SizedBox(height: ds.spacing.xxs),
                              Text(
                                'O body permanece clicÃ¡vel mesmo com este painel visÃ­vel.',
                                style: ds.typography.bodySmall.copyWith(
                                  color: ds.colors.onSurfaceVariant,
                                ),
                              ),
                              SizedBox(height: ds.spacing.sm),
                              TrButton(
                                label: 'Fechar via controller',
                                variant: TrButtonVariant.outline,
                                height: 36,
                                onPressed: controller.close,
                              ),
                            ],
                          );
                        },
                      ),
                    ),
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
