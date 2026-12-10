import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrPagedGridView] and [TrSliverPagedGridView].
class PagedGridViewVariantsPage extends StatelessWidget {
  /// Creates a [PagedGridViewVariantsPage].
  const PagedGridViewVariantsPage({super.key});

  static const List<String> _products = <String>[
    'Fone X2',
    'Camiseta',
    'Tênis Pro',
    'Mochila',
    'Relógio',
    'Óculos',
    'Boné',
    'Cinto',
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
      alignment: Alignment.center,
      child: Text(
        _products[index % _products.length],
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: ds.typography.bodySmall.copyWith(color: ds.colors.onSurface),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrPagedGridView — Variantes',
      description:
          'Quantidade de colunas, carregamento incremental e versão sliver.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          for (final count in const <int>[2, 3, 4])
            ComponentSection(
              title: '$count Colunas',
              description: 'crossAxisCount: $count.',
              child: TrCard(
                child: SizedBox(
                  height: 240,
                  child: TrPagedGridView(
                    itemCount: 8,
                    perPage: 8,
                    hasMore: false,
                    crossAxisCount: count,
                    mainAxisSpacing: ds.spacing.sm,
                    crossAxisSpacing: ds.spacing.sm,
                    onLoadMore: _loadMore,
                    itemBuilder: _tile,
                  ),
                ),
              ),
            ),
          ComponentSection(
            title: 'Sem Overlay de Carregamento',
            description: 'showLoadingOverlay: false oculta os esqueletos.',
            child: TrCard(
              child: SizedBox(
                height: 220,
                child: TrPagedGridView(
                  itemCount: 6,
                  perPage: 6,
                  hasMore: false,
                  crossAxisCount: 2,
                  showLoadingOverlay: false,
                  mainAxisSpacing: ds.spacing.sm,
                  crossAxisSpacing: ds.spacing.sm,
                  onLoadMore: _loadMore,
                  itemBuilder: _tile,
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'Versão Sliver',
            description:
                'TrSliverPagedGridView para uso dentro de CustomScrollView.',
            child: TrCard(
              child: SizedBox(
                height: 260,
                child: _SliverHost(itemBuilder: _tile),
              ),
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Variantes',
            description: 'Configurações suportadas pelas grades.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'TrPagedGridView',
                  description: 'Grade com scroll próprio e overlay.',
                ),
                VariantItem(
                  name: 'TrSliverPagedGridView',
                  description: 'Sliver para CustomScrollView externo.',
                ),
                VariantItem(
                  name: 'hostScrollController',
                  description: 'Detecta o fim via scroll de um ListView pai.',
                ),
                VariantItem(
                  name: 'shrinkWrap',
                  description: 'Para grades dentro de outro scroll.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SliverHost extends StatefulWidget {
  const _SliverHost({required this.itemBuilder});

  final IndexedWidgetBuilder itemBuilder;

  @override
  State<_SliverHost> createState() => _SliverHostState();
}

class _SliverHostState extends State<_SliverHost> {
  final ScrollController _controller = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return CustomScrollView(
      controller: _controller,
      slivers: <Widget>[
        SliverPadding(
          padding: EdgeInsets.all(ds.spacing.sm),
          sliver: TrSliverPagedGridView(
            itemCount: 6,
            perPage: 6,
            hasMore: false,
            crossAxisCount: 2,
            mainAxisSpacing: ds.spacing.sm,
            crossAxisSpacing: ds.spacing.sm,
            hostScrollController: _controller,
            onLoadMore: PagedGridViewVariantsPage._loadMore,
            itemBuilder: widget.itemBuilder,
          ),
        ),
      ],
    );
  }
}
