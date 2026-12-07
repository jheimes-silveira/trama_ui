import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrItemGroup].
class ItemGroupVariantsPage extends StatelessWidget {
  /// Creates an [ItemGroupVariantsPage].
  const ItemGroupVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrItemGroup â€” Variantes',
      description:
          'Grupos com scroll lazy (maxHeight), sem divisores e estado vazio seguro.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Grupo ScrollÃ¡vel (maxHeight: 160)',
            description:
                'Quando maxHeight Ã© definido, utiliza ListView.separated internamente.',
            child: TrItemGroup(
              maxHeight: 160,
              children: <Widget>[
                for (var i = 1; i <= 6; i++)
                  TrItem(
                    title: Text('OpÃ§Ã£o $i'),
                    onPress: () {},
                  ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Grupo Vazio (0 divisores)',
            description:
                'TrItemGroup(children: const []) renderiza sem divisores Ã³rfÃ£os nem erros de layout.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const TrItemGroup(
                  label: Text('Grupo sem itens'),
                  description: Text('Nenhum divisor renderizado.'),
                  children: <Widget>[],
                ),
                SizedBox(height: ds.spacing.md),
                const VariantList(
                  variants: <VariantItem>[
                    VariantItem(
                      name: 'N filhos',
                      description: 'Insere exatamente N-1 divisores TrDivider entre itens.',
                    ),
                    VariantItem(
                      name: '0 ou 1 filho',
                      description: 'Renderiza exatamente 0 divisores.',
                    ),
                    VariantItem(
                      name: 'Com maxHeight',
                      description: 'Ativa scroll lazy via ListView.separated.',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
