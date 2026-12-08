import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrPagedGridView].
class PagedGridViewOverviewPage extends StatefulWidget {
  /// Creates a [PagedGridViewOverviewPage].
  const PagedGridViewOverviewPage({super.key});

  @override
  State<PagedGridViewOverviewPage> createState() =>
      _PagedGridViewOverviewPageState();
}

class _PagedGridViewOverviewPageState extends State<PagedGridViewOverviewPage> {
  int _crossAxisCount = 2;

  static const List<String> _products = <String>[
    'Fone Bluetooth X2',
    'Camiseta Algodão',
    'Tênis Corrida Pro',
    'Mochila Urbana',
    'Relógio Smart',
    'Óculos Solar',
  ];

  static Future<void> _loadMore(TrPaginationLoadRequest request) async {}

  Widget _tile(BuildContext context, int index) {
    final ds = TrTheme.of(context);
    return Container(
      padding: EdgeInsets.all(ds.spacing.sm),
      decoration: BoxDecoration(
        color: ds.colors.surface,
        borderRadius: ds.borderRadius.sm,
        border: Border.all(color: ds.colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            height: 72,
            decoration: BoxDecoration(
              color: ds.colors.surfaceContainerHighest,
              borderRadius: ds.borderRadius.xs,
            ),
            alignment: Alignment.center,
            child: TrIcon(
              TrIcons.bag,
              color: ds.colors.onSurfaceVariant,
            ),
          ),
          SizedBox(height: ds.spacing.xs),
          Text(
            _products[index % _products.length],
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: ds.typography.bodySmall.copyWith(
              color: ds.colors.onSurface,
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
      title: 'TrPagedGridView',
      description:
          'Grade alinhada com carregamento incremental (scroll infinito). '
          'Dispara onLoadMore ao se aproximar do fim, exibindo esqueletos '
          'sobrepostos durante o carregamento.',
      componentPath: 'lib/src/components/paged_grid_view/tr_paged_grid_view.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description: 'Altere o número de colunas da grade.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: <Widget>[
                      for (final count in const <int>[2, 3, 4])
                        TrButton(
                          label: '$count colunas',
                          variant: _crossAxisCount == count
                              ? TrButtonVariant.primary
                              : TrButtonVariant.outline,
                          onPressed: () =>
                              setState(() => _crossAxisCount = count),
                        ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.md),
                  SizedBox(
                    height: 360,
                    child: TrPagedGridView(
                      itemCount: 12,
                      perPage: 12,
                      hasMore: true,
                      crossAxisCount: _crossAxisCount,
                      mainAxisSpacing: ds.spacing.sm,
                      crossAxisSpacing: ds.spacing.sm,
                      onLoadMore: _loadMore,
                      itemBuilder: _tile,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Onde usar e onde não usar',
            description:
                'Diretrizes para grades com paginação incremental.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use para catálogos grandes com paginação',
                  description:
                      'Ideal para grades de produtos que carregam mais itens ao rolar.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Respeite perPage da API',
                  description:
                      'perPage deve espelhar o parâmetro da requisição (ex.: até 200 na Nuvemshop).',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use TrPaginationLoadDropped ao descartar requisições',
                  description:
                      'Quando o filtro muda durante o request, sinalize para não avançar a página.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use para poucos itens estáticos',
                  description:
                      'Para listas curtas e fixas, uma grade simples é suficiente.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não esqueça de definir hasMore corretamente',
                  description:
                      'hasMore: false evita requisições repetidas ao fim da lista.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Exemplos em Situações Reais',
            description: 'Grade de produtos do catálogo com carregamento.',
            child: TrCard(
              child: SizedBox(
                height: 300,
                child: TrPagedGridView(
                  itemCount: 6,
                  perPage: 6,
                  hasMore: false,
                  crossAxisCount: 3,
                  mainAxisSpacing: ds.spacing.sm,
                  crossAxisSpacing: ds.spacing.sm,
                  onLoadMore: _loadMore,
                  itemBuilder: _tile,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
