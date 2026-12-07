import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrToast] and [TrToaster].
class ToastOverviewPage extends StatefulWidget {
  /// Creates a [ToastOverviewPage].
  const ToastOverviewPage({super.key});

  @override
  State<ToastOverviewPage> createState() => _ToastOverviewPageState();
}

class _ToastOverviewPageState extends State<ToastOverviewPage> {
  AlignmentGeometry _alignment = AlignmentDirectional.bottomEnd;
  int _counter = 1;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return TrToaster(
      alignment: _alignment,
      child: Builder(
        builder: (toasterContext) {
          return DocumentationPage(
            title: 'TrToast / TrToaster',
            description:
                'Sistema de notificaÃ§Ãµes empilhÃ¡veis estilo Sonner substituindo o legado TrTopSnackbar, com alinhamento configurÃ¡vel, auto-dismiss seguro, swipe-to-dismiss e Semantics(liveRegion: true).',
            componentPath: 'lib/src/components/toast/tr_toaster.dart',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                ComponentSection(
                  title: 'Playground Interativo',
                  description:
                      'Dispare mÃºltiplos toasts empilhados e altere o alinhamento na viewport.',
                  child: TrCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Wrap(
                          spacing: ds.spacing.sm,
                          runSpacing: ds.spacing.sm,
                          children: <Widget>[
                            TrButton(
                              label: 'Top Center',
                              variant: _alignment == Alignment.topCenter
                                  ? TrButtonVariant.primary
                                  : TrButtonVariant.outline,
                              onPressed: () => setState(
                                () => _alignment = Alignment.topCenter,
                              ),
                            ),
                            TrButton(
                              label: 'Bottom End',
                              variant:
                                  _alignment == AlignmentDirectional.bottomEnd
                                  ? TrButtonVariant.primary
                                  : TrButtonVariant.outline,
                              onPressed: () => setState(
                                () => _alignment =
                                    AlignmentDirectional.bottomEnd,
                              ),
                            ),
                            TrButton(
                              label: 'Bottom Center',
                              variant: _alignment == Alignment.bottomCenter
                                  ? TrButtonVariant.primary
                                  : TrButtonVariant.outline,
                              onPressed: () => setState(
                                () => _alignment = Alignment.bottomCenter,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: ds.spacing.md),
                        Wrap(
                          spacing: ds.spacing.sm,
                          runSpacing: ds.spacing.sm,
                          children: <Widget>[
                            TrButton(
                              label: 'Disparar Default',
                              onPressed: () {
                                final number = _counter++;
                                showTrToast(
                                  context: toasterContext,
                                  title: Text('AtualizaÃ§Ã£o #$number'),
                                  description: const Text(
                                    'Arraste para o lado para dispensar.',
                                  ),
                                  showCloseButton: true,
                                );
                              },
                            ),
                            TrButton(
                              label: 'Success',
                              variant: TrButtonVariant.outline,
                              onPressed: () {
                                showTrToast(
                                  context: toasterContext,
                                  variant: TrToastVariant.success,
                                  title: const Text('Pedido confirmado'),
                                  description: const Text(
                                    'Comprovante disponÃ­vel no painel.',
                                  ),
                                );
                              },
                            ),
                            TrButton(
                              label: 'Empilhar 2 Toasts',
                              variant: TrButtonVariant.outline,
                              onPressed: () {
                                showTrToast(
                                  context: toasterContext,
                                  variant: TrToastVariant.warning,
                                  title: const Text('Primeiro aviso'),
                                );
                                showTrToast(
                                  context: toasterContext,
                                  variant: TrToastVariant.destructive,
                                  title: const Text('Segundo aviso'),
                                );
                              },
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
        },
      ),
    );
  }
}
