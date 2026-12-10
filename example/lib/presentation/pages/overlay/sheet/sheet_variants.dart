import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrSheet].
class SheetVariantsPage extends StatelessWidget {
  /// Creates a [SheetVariantsPage].
  const SheetVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrSheet — Variantes',
      description:
          'Ancoragens suportadas pelo enum TrSheetSide e exemplos interativos.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Abrir em Qualquer Borda',
            description: 'Dispare cada lado diretamente para validar transição e alinhamento.',
            child: Wrap(
              spacing: ds.spacing.sm,
              runSpacing: ds.spacing.sm,
              children: <Widget>[
                for (final side in TrSheetSide.values)
                  TrButton(
                    label: 'Lado: ${side.name}',
                    variant: TrButtonVariant.outline,
                    onPressed: () {
                      showTrSheet<void>(
                        context: context,
                        side: side,
                        builder: (sheetContext) => Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              'Sheet ${side.name}',
                              style: ds.typography.titleMedium,
                            ),
                            SizedBox(height: ds.spacing.sm),
                            Text(
                              'Conteúdo ancorado na borda ${side.name}.',
                              style: ds.typography.bodyMedium,
                            ),
                            SizedBox(height: ds.spacing.md),
                            TrButton(
                              label: 'Fechar',
                              onPressed: () => Navigator.of(sheetContext).pop(),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Lados Suportados (TrSheetSide)',
            description: 'Cada lado ajusta direção do slide, alça e bordas arredondadas.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'top',
                  description:
                      'Desliza do topo para baixo; arraste para cima fecha.',
                ),
                VariantItem(
                  name: 'bottom',
                  description:
                      'Desliza de baixo para cima; arraste para baixo fecha.',
                ),
                VariantItem(
                  name: 'left',
                  description: 'Desliza da esquerda para direita; arraste à esquerda fecha.',
                ),
                VariantItem(
                  name: 'right',
                  description: 'Desliza da direita para esquerda; arraste à direita fecha.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
