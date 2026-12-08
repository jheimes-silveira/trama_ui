import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrListHorizontal].
class ListHorizontalVariantsPage extends StatelessWidget {
  /// Creates a [ListHorizontalVariantsPage].
  const ListHorizontalVariantsPage({super.key});

  Widget _tile(TrTheme ds, int index) {
    return Container(
      padding: EdgeInsets.all(ds.spacing.sm),
      decoration: BoxDecoration(
        color: ds.colors.secondaryContainer,
        borderRadius: ds.borderRadius.sm,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          TrIcon(
            TrIcons.bell,
            size: 24,
            color: ds.colors.onSecondaryContainer,
          ),
          SizedBox(height: ds.spacing.xs),
          Text(
            'Item ${index + 1}',
            style: ds.typography.labelSmall.copyWith(
              color: ds.colors.onSecondaryContainer,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrListHorizontal — Variantes',
      description: 'Tamanhos small, medium, large e productTile.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'CardSize.small',
            description: 'Itens compactos para navegação rápida (altura 96px).',
            child: TrCard(
              child: TrListHorizontal(
                title: 'Categorias',
                size: CardSize.small,
                onPressedShowAll: () {},
                items: List.generate(5, (i) => _tile(ds, i)),
              ),
            ),
          ),
          ComponentSection(
            title: 'CardSize.medium',
            description: 'Itens em cards com borda (altura 160px).',
            child: TrCard(
              child: TrListHorizontal(
                title: 'Produtos',
                size: CardSize.medium,
                onPressedShowAll: () {},
                items: List.generate(4, (i) => _tile(ds, i)),
              ),
            ),
          ),
          ComponentSection(
            title: 'CardSize.large',
            description: 'Itens maiores com mais detalhes (altura 200px).',
            child: TrCard(
              child: TrListHorizontal(
                title: 'Clientes',
                size: CardSize.large,
                onPressedShowAll: () {},
                items: List.generate(3, (i) => _tile(ds, i)),
              ),
            ),
          ),
          ComponentSection(
            title: 'Sem Título e Lista Vazia',
            description:
                'Sem título/ver tudo a lista não exibe cabeçalho; sem itens não renderiza conteúdo.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  TrListHorizontal(
                    size: CardSize.small,
                    items: List.generate(4, (i) => _tile(ds, i)),
                  ),
                  SizedBox(height: ds.spacing.md),
                  TrListHorizontal(title: 'Sem items', items: const []),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
