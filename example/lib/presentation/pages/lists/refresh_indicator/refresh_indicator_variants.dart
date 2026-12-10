import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrRefreshIndicator].
class RefreshIndicatorVariantsPage extends StatelessWidget {
  /// Creates a [RefreshIndicatorVariantsPage].
  const RefreshIndicatorVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrRefreshIndicator — Variantes',
      description:
          'Aplicação sobre ListView e sobre TrGridView, com e sem feedback.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Sobre ListView',
            description: 'Lista vertical com pull-to-refresh.',
            child: TrCard(
              child: SizedBox(
                height: 280,
                child: TrRefreshIndicator(
                  onRefresh: () async {
                    await Future<void>.delayed(const Duration(seconds: 1));
                  },
                  child: ListView.builder(
                    padding: EdgeInsets.all(ds.spacing.md),
                    itemCount: 6,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.only(bottom: ds.spacing.sm),
                        child: Text(
                          'Registro ${index + 1}',
                          style: ds.typography.bodyMedium,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'Sobre Grid',
            description: 'TrGridView com pull-to-refresh.',
            child: TrCard(
              child: SizedBox(
                height: 280,
                child: TrRefreshIndicator(
                  onRefresh: () async {
                    await Future<void>.delayed(const Duration(seconds: 1));
                  },
                  child: TrGridView(
                    itemCount: 9,
                    crossAxisCount: 3,
                    itemBuilder: (context, index) {
                      return Container(
                        decoration: BoxDecoration(
                          color: ds.colors.primaryContainer,
                          borderRadius: ds.borderRadius.sm,
                        ),
                        child: Center(
                          child: TrIcon(
                            TrIcons.image,
                            size: 24,
                            color: ds.colors.onPrimaryContainer,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'Com Feedback',
            description:
                'Dispara um toast de sucesso após concluir a atualização.',
            child: TrCard(
              child: TrButton(
                label: 'Testar refresh com feedback',
                variant: TrButtonVariant.outline,
                onPressed: () {
                  showTrToast(
                    context: context,
                    title: const Text('Dados atualizados com sucesso!'),
                    variant: TrToastVariant.success,
                  );
                },
              ),
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Variantes',
            description: 'Contextos suportados.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'ListView',
                  description: 'Rolagem vertical de itens.',
                ),
                VariantItem(
                  name: 'TrGridView',
                  description: 'Grade rolável de cards.',
                ),
                VariantItem(
                  name: 'Com feedback',
                  description: 'Toast de confirmação após atualizar.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
