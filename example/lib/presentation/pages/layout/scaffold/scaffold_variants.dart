import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrScaffold], [TrFixedBottomBar], and TrLegacyScaffold.
class ScaffoldVariantsPage extends StatelessWidget {
  /// Creates a [ScaffoldVariantsPage].
  const ScaffoldVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrScaffold — Variantes',
      description: 'Disposições de TrFixedBottomBar (row e column), modo childPad e compatibilidade com TrLegacyScaffold.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'TrFixedBottomBar — Row vs Column',
            description: 'Modos de disposição e bloqueio automático quando isLoadingPositive ou isLoadingNegative está ativo.',
            child: Column(
              children: <Widget>[
                TrFixedBottomBar(
                  style: TrFixedBottomBarStyle.row,
                  textNegative: 'Voltar',
                  onPressedNegative: () {},
                  textPositive: 'Confirmar',
                  onPressedPositive: () {},
                ),
                SizedBox(height: ds.spacing.md),
                TrFixedBottomBar(
                  style: TrFixedBottomBarStyle.column,
                  text: 'Revise antes de enviar.',
                  textPositive: 'Processando...',
                  isLoadingPositive: true,
                  onPressedPositive: () {},
                  textNegative: 'Cancelar',
                  onPressedNegative: () {},
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Transição Segura (TrLegacyScaffold)',
            description: 'Implementação anterior preservada em _legacy/ com @Deprecated durante a migração.',
            child: Container(
              height: 120,
              decoration: BoxDecoration(
                border: Border.all(color: ds.colors.outline),
                borderRadius: ds.borderRadius.sm,
              ),
              clipBehavior: Clip.antiAlias,
              // ignore: deprecated_member_use
              child: const TrLegacyScaffold(
                body: Center(
                  child: Text('TrLegacyScaffold operando em modo legado'),
                ),
              ),
            ),
          ),
          const ComponentSection(
            title: 'Slots e Modos',
            description: 'Principais variações estruturais de TrScaffold.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'header + child + footer',
                  description:
                      'Composição estrutural vertical padrão do Trama UI.',
                ),
                VariantItem(
                  name: 'sidebar + mainArea',
                  description:
                      'Barra lateral persistente com divisor direcional.',
                ),
                VariantItem(
                  name: 'appBars + TrScrollController',
                  description: 'Cabeçalhos sincronizados com o scroll.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
