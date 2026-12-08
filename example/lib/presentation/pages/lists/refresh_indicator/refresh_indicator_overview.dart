import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrRefreshIndicator].
class RefreshIndicatorOverviewPage extends StatelessWidget {
  /// Creates a [RefreshIndicatorOverviewPage].
  const RefreshIndicatorOverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrRefreshIndicator',
      description:
          'Pull-to-refresh customizado (CustomRefreshIndicator) com indicador '
          'circular estilizado pelo TrTheme. Arraste para baixo para atualizar.',
      componentPath: 'lib/src/components/tr_refresh_indicator.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Lista com pull-to-refresh; ao soltar, um toast confirma a atualização.',
            child: TrCard(
              child: SizedBox(
                height: 320,
                child: TrRefreshIndicator(
                  onRefresh: () async {
                    await Future<void>.delayed(const Duration(seconds: 1));
                    if (context.mounted) {
                      showTrToast(
                        context: context,
                        title: const Text('Dados atualizados'),
                        description: const Text('A lista foi recarregada.'),
                        variant: TrToastVariant.success,
                      );
                    }
                  },
                  child: ListView.separated(
                    padding: EdgeInsets.all(ds.spacing.md),
                    itemCount: 8,
                    separatorBuilder: (_, _) => SizedBox(height: ds.spacing.sm),
                    itemBuilder: (context, index) {
                      return Container(
                        padding: EdgeInsets.all(ds.spacing.md),
                        decoration: BoxDecoration(
                          color: ds.colors.surface,
                          borderRadius: ds.borderRadius.sm,
                          border: Border.all(color: ds.colors.outlineVariant),
                        ),
                        child: Row(
                          children: <Widget>[
                            TrIcon(
                              TrIcons.receipt,
                              size: 20,
                              color: ds.colors.primary,
                            ),
                            SizedBox(width: ds.spacing.md),
                            Expanded(
                              child: Text(
                                'Item ${index + 1}',
                                style: ds.typography.titleSmall,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
          const ComponentSection(
            title: 'Onde usar e onde não usar',
            description:
                'Diretrizes para atualização por gesto sem frustração.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use em listas e grids que carregam dados remotos',
                  description:
                      'O gesto de puxar para atualizar é intuitivo para conteúdos que mudam com frequência.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Confirme o término com um feedback não intrusivo',
                  description:
                      'Um toast de sucesso comunica que a atualização concluiu, especialmente quando nada muda visualmente.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use como única forma de atualizar',
                  description:
                      'Ofereça também um botão de atualizar para usuários de teclado e leitores de tela.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não aplique em conteúdo que não muda',
                  description:
                      'Atualizações sem efeito real frustram o usuário; reserve para dados dinâmicos.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
