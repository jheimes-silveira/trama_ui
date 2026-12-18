import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview documentation for [TrGridView] with interactive playground,
/// Do & Don't guidelines and real-world product examples.
class GridViewOverviewPage extends StatefulWidget {
  /// Creates a [GridViewOverviewPage].
  const GridViewOverviewPage({super.key});

  @override
  State<GridViewOverviewPage> createState() => _GridViewOverviewPageState();
}

enum _LayoutMode { rows, masonry }

enum _ColumnsMode { fixed, minExtent, maxExtent }

class _GridViewOverviewPageState extends State<GridViewOverviewPage> {
  _LayoutMode _layoutMode = _LayoutMode.rows;
  TrGridRowFit _rowFit = TrGridRowFit.stretch;
  _ColumnsMode _columnsMode = _ColumnsMode.fixed;
  int _crossAxisCount = 3;
  double _crossAxisSpacing = 12;
  double _mainAxisSpacing = 12;
  int _itemCount = 6;
  bool _spanFeatured = false;
  bool _reverse = false;

  // State for the paged + jump-to-item demo
  final TrGridController _pagedController = TrGridController();
  int _pagedCount = 12;
  bool _isLoadingMore = false;
  int? _highlightedIndex;

  static const _catalogProducts =
      <({String name, String price, String tag, bool featured, String desc})>[
        (
          name: 'Cadeira Ergonômica Pro',
          price: 'R\$ 1.290',
          tag: 'Destaque',
          featured: true,
          desc: 'Apoio lombar ajustável, tela mesh respirável e braços 4D.',
        ),
        (
          name: 'Luminária Mesa LED',
          price: 'R\$ 249',
          tag: 'Novo',
          featured: false,
          desc: 'Temperatura de cor regulável.',
        ),
        (
          name: 'Teclado Mecânico Compacto',
          price: 'R\$ 480',
          tag: 'Promo',
          featured: false,
          desc: 'Switches táteis silenciosos, conexão tri-mode e layout ABNT2.',
        ),
        (
          name: 'Suporte Notebook',
          price: 'R\$ 165',
          tag: 'Top',
          featured: false,
          desc: 'Alumínio anodizado.',
        ),
        (
          name: 'Mouse Sem Fio',
          price: 'R\$ 219',
          tag: 'Novo',
          featured: false,
          desc: 'Sensor óptico 4000 DPI com bateria recarregável USB-C.',
        ),
      ];

  static const _masonryNotes = <({String title, String body, String tag})>[
    (
      title: 'Checklist de Release',
      body: 'Rodar flutter analyze, validar testes de regressão e revisar changelog.',
      tag: 'Produto',
    ),
    (
      title: 'Ideia Rápida',
      body: 'Usar TrGridLayout.masonry() para notas de tamanhos livres.',
      tag: 'UI',
    ),
    (
      title: 'Pesquisa com Usuários',
      body: 'Entrevistamos 12 clientes sobre o novo catálogo responsivo. O principal elogio foi que os textos não cortam mais quando a fonte do sistema aumenta para 150%.',
      tag: 'UX',
    ),
    (
      title: 'Tokens de Espaçamento',
      body: 'Manter 12px entre colunas e linhas.',
      tag: 'Design',
    ),
    (
      title: 'Atalho de Teclado',
      body: 'Adicionar busca rápida com Ctrl+K e salto direto para o item com TrGridController.animateToIndex.',
      tag: 'Engenharia',
    ),
    (
      title: 'Métrica da Semana',
      body: 'Tempo médio de build por frame: ~1.0 ms.',
      tag: 'Perf',
    ),
  ];

  void _loadMorePagedItems() {
    if (_isLoadingMore || _pagedCount >= 36) return;
    setState(() => _isLoadingMore = true);
    Future<void>.delayed(const Duration(milliseconds: 500), () {
      if (!mounted) return;
      setState(() {
        _pagedCount = (_pagedCount + 12).clamp(0, 36);
        _isLoadingMore = false;
      });
    });
  }

  Future<void> _jumpToDemoItem(int index) async {
    if (index >= _pagedCount) return;
    setState(() => _highlightedIndex = index);
    await _pagedController.animateToIndex(
      index,
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeInOutCubic,
      alignment: 0.3,
    );
  }

  TrGridLayout get _resolvedLayout => _layoutMode == _LayoutMode.rows
      ? TrGridLayout.rows(fit: _rowFit)
      : const TrGridLayout.masonry();

  TrGridColumns get _resolvedColumns => switch (_columnsMode) {
    _ColumnsMode.fixed => TrGridColumns.count(_crossAxisCount),
    _ColumnsMode.minExtent => const TrGridColumns.minExtent(160, maxCount: 4),
    _ColumnsMode.maxExtent => const TrGridColumns.maxExtent(220),
  };

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrGridView',
      description: 'Como o GridView do Flutter, mas cada item define sua própria altura — em linhas alinhadas (TrGridLayout.rows) ou estilo Pinterest/masonry (TrGridLayout.masonry). As linhas crescem conforme o card mais alto, itens podem ocupar múltiplas colunas (columnSpan), colunas se adaptam automaticamente (TrGridColumns) e paginação (header, footer, onEndReached) e salto para item (TrGridController) já vêm integrados, sem dependências externas.',
      componentPath: 'lib/src/components/tr_grid_view.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description: 'Alterne entre linhas alinhadas e masonry, ajuste o alinhamento da linha (TrGridRowFit), estratégia de colunas, span de destaque, espaçamentos e ordem reversa.',
            child: TrCard(
              padding: EdgeInsets.all(ds.spacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.md,
                    runSpacing: ds.spacing.sm,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: <Widget>[
                      _EnumSelector<_LayoutMode>(
                        label: 'Layout',
                        value: _layoutMode,
                        options: const <(_LayoutMode, String)>[
                          (_LayoutMode.rows, 'Rows'),
                          (_LayoutMode.masonry, 'Masonry'),
                        ],
                        onChanged: (v) => setState(() => _layoutMode = v),
                      ),
                      if (_layoutMode == _LayoutMode.rows)
                        _EnumSelector<TrGridRowFit>(
                          label: 'RowFit',
                          value: _rowFit,
                          options: const <(TrGridRowFit, String)>[
                            (TrGridRowFit.stretch, 'stretch'),
                            (TrGridRowFit.start, 'start'),
                            (TrGridRowFit.center, 'center'),
                            (TrGridRowFit.end, 'end'),
                          ],
                          onChanged: (v) => setState(() => _rowFit = v),
                        ),
                      _EnumSelector<_ColumnsMode>(
                        label: 'Colunas',
                        value: _columnsMode,
                        options: const <(_ColumnsMode, String)>[
                          (_ColumnsMode.fixed, 'Fixo'),
                          (_ColumnsMode.minExtent, 'minExtent(160)'),
                          (_ColumnsMode.maxExtent, 'maxExtent(220)'),
                        ],
                        onChanged: (v) => setState(() => _columnsMode = v),
                      ),
                      if (_columnsMode == _ColumnsMode.fixed)
                        _ColumnSelector(
                          label: 'Qtd',
                          value: _crossAxisCount,
                          options: const <int>[2, 3, 4],
                          onChanged: (v) => setState(() => _crossAxisCount = v),
                        ),
                      _ColumnSelector(
                        label: 'Itens',
                        value: _itemCount,
                        options: const <int>[4, 6, 8, 9],
                        onChanged: (v) => setState(() => _itemCount = v),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Text(
                            'Destaque 2 col',
                            style: ds.typography.labelMedium.copyWith(
                              color: ds.colors.onSurfaceVariant,
                            ),
                          ),
                          SizedBox(width: ds.spacing.xs),
                          Switch.adaptive(
                            value: _spanFeatured,
                            onChanged: (v) => setState(() => _spanFeatured = v),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Text(
                            'Reverso',
                            style: ds.typography.labelMedium.copyWith(
                              color: ds.colors.onSurfaceVariant,
                            ),
                          ),
                          SizedBox(width: ds.spacing.xs),
                          Switch.adaptive(
                            value: _reverse,
                            onChanged: (v) => setState(() => _reverse = v),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.sm),
                  _SpacingSlider(
                    label:
                        'crossAxisSpacing: ${_crossAxisSpacing.toStringAsFixed(0)}px',
                    value: _crossAxisSpacing,
                    onChanged: (v) => setState(() => _crossAxisSpacing = v),
                  ),
                  _SpacingSlider(
                    label:
                        'mainAxisSpacing: ${_mainAxisSpacing.toStringAsFixed(0)}px',
                    value: _mainAxisSpacing,
                    onChanged: (v) => setState(() => _mainAxisSpacing = v),
                  ),
                  SizedBox(height: ds.spacing.md),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(ds.spacing.sm),
                    decoration: BoxDecoration(
                      color: ds.colors.background,
                      borderRadius: ds.borderRadius.md,
                      border: Border.all(color: ds.colors.outlineVariant),
                    ),
                    child: TrGridView(
                      columns: _resolvedColumns,
                      layout: _resolvedLayout,
                      crossAxisSpacing: _crossAxisSpacing,
                      mainAxisSpacing: _mainAxisSpacing,
                      itemCount: _itemCount,
                      columnSpan: _spanFeatured ? (i) => i == 0 ? 2 : 1 : null,
                      reverse: _reverse,
                      itemBuilder: (context, index) {
                        final isTall = index % 3 == 1;
                        final isFeatured = _spanFeatured && index == 0;
                        return Container(
                          padding: EdgeInsets.all(ds.spacing.sm),
                          decoration: BoxDecoration(
                            color: isFeatured
                                ? ds.colors.primaryContainer
                                : ds.colors.surface,
                            borderRadius: ds.borderRadius.sm,
                            border: Border.all(color: ds.colors.outlineVariant),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              Text(
                                isFeatured
                                    ? 'Item 1 (span: 2)'
                                    : 'Item ${index + 1}',
                                style: ds.typography.labelLarge.copyWith(
                                  color: isFeatured
                                      ? ds.colors.onPrimaryContainer
                                      : ds.colors.onSurface,
                                ),
                              ),
                              SizedBox(height: ds.spacing.xxs),
                              Text(
                                isTall
                                    ? 'Conteúdo mais longo em múltiplas linhas para demonstrar o ajuste automático de altura.'
                                    : 'Altura natural do conteúdo.',
                                style: ds.typography.bodySmall.copyWith(
                                  color: isFeatured
                                      ? ds.colors.onPrimaryContainer
                                      : ds.colors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Onde usar e onde não usar',
            description: 'Diretrizes práticas para escolher entre TrGridView, TrGridView.builder, TrSliverGridView e GridView nativo.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title:
                      'Use quando os cards têm altura variável pelo conteúdo',
                  description: 'Nomes longos, selos de promoção ou fonte do sistema aumentada (150%) nunca cortam ou dão overflow: cada linha cresce até o card mais alto, sem precisar de childAspectRatio.',
                  example: TrGridView(
                    crossAxisCount: 2,
                    itemCount: 2,
                    crossAxisSpacing: ds.spacing.sm,
                    itemBuilder: (_, index) => TrCard.raw(
                      elevation: 0,
                      padding: EdgeInsets.all(ds.spacing.sm),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Text(
                            index == 0 ? 'Card curto' : 'Card com texto mais longo em duas linhas para alinhar a altura da linha',
                            style: ds.typography.bodySmall.copyWith(
                              color: ds.colors.onSurface,
                            ),
                          ),
                          SizedBox(height: ds.spacing.xs),
                          Text(
                            'R\$ 199',
                            style: ds.typography.labelMedium.copyWith(
                              color: ds.colors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use TrGridColumns.minExtent para grades responsivas',
                  description: 'O número de colunas é resolvido a partir da largura real disponível da grade — funciona perfeitamente em painéis laterais e janelas redimensionáveis sem precisar de LayoutBuilder.',
                  code: 'TrGridView.builder(\n  columns: const TrGridColumns.minExtent(180, maxCount: 4),\n  ...\n)',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Fixe o rodapé de cards esticados com MainAxisAlignment.spaceBetween',
                  description: 'A grade mede cada tile com altura ilimitada antes de esticá-lo. Use spaceBetween em vez de Spacer/Expanded no eixo de rolagem.',
                  code: 'Column(\n  crossAxisAlignment: CrossAxisAlignment.stretch,\n  mainAxisAlignment: MainAxisAlignment.spaceBetween,\n  children: [ProductDetails(), PriceRow()],\n)',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title:
                      'Não use Expanded ou Spacer no eixo de rolagem do tile',
                  description: 'Como cada tile é medido inicialmente com altura ilimitada, widgets Flex (Expanded/Spacer) ao longo do eixo principal lançam erro de layout. Dentro de um Row horizontal (eixo transversal), eles funcionam normalmente.',
                  code: '// Evite dentro do tile:\nColumn(children: [Title(), Spacer(), Price()])\n\n// Prefira:\nColumn(\n  mainAxisAlignment: MainAxisAlignment.spaceBetween,\n  children: [Title(), Price()],\n)',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use shrinkWrap: true para listas longas ou infinitas',
                  description: 'Medir uma grade com shrinkWrap: true constrói todos os itens de uma vez. Para listas longas ou paginadas, use TrGridView.builder (lazy por padrão) ou TrSliverGridView em um CustomScrollView.',
                  code: '// Evite para grandes volumes:\nTrGridView(itemCount: 5000, ...)\n\n// Prefira:\nTrGridView.builder(\n  itemCount: 5000,\n  onEndReached: loadNextPage,\n  ...\n)',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title:
                      'Não use TrGridView se todos os itens têm proporção fixa',
                  description: 'Para miniaturas, ícones ou galerias quadradas onde todos os tiles têm exatamente o mesmo tamanho, o GridView/SliverGrid nativo do Flutter calcula posições aritmeticamente sem medir filhos.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Exemplos em Situações Reais',
            description: 'Cenários autênticos de produto usando TrGridView com linhas alinhadas, masonry, columnSpan, paginação e TrGridController.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _buildProductCatalogCard(ds),
                SizedBox(height: ds.spacing.md),
                _buildMasonryNotesCard(ds),
                SizedBox(height: ds.spacing.md),
                _buildPagedJumpCard(ds),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductCatalogCard(TrTheme ds) {
    return TrCard(
      padding: EdgeInsets.all(ds.spacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            'Vitrine de Catálogo com Destaque (columnSpan + minExtent)',
            style: ds.typography.titleSmall.copyWith(
              color: ds.colors.onSurface,
            ),
          ),
          SizedBox(height: ds.spacing.xxs),
          Text(
            'Colunas responsivas (mínimo 170px, até 3 colunas), primeiro produto ocupando 2 colunas e linhas alinhadas com preço fixo no rodapé.',
            style: ds.typography.bodySmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
          SizedBox(height: ds.spacing.md),
          TrGridView(
            columns: const TrGridColumns.minExtent(170, maxCount: 3),
            crossAxisSpacing: ds.spacing.sm,
            mainAxisSpacing: ds.spacing.sm,
            itemCount: _catalogProducts.length,
            columnSpan: (i) => _catalogProducts[i].featured ? 2 : 1,
            itemBuilder: (context, index) {
              final product = _catalogProducts[index];
              return Container(
                padding: EdgeInsets.all(ds.spacing.sm),
                decoration: BoxDecoration(
                  color: product.featured
                      ? ds.colors.primaryContainer.withValues(alpha: 0.35)
                      : ds.colors.background,
                  borderRadius: ds.borderRadius.md,
                  border: Border.all(
                    color: product.featured
                        ? ds.colors.primary
                        : ds.colors.outlineVariant,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: ds.spacing.xs,
                            vertical: ds.spacing.xxs,
                          ),
                          decoration: BoxDecoration(
                            color: ds.colors.primaryContainer,
                            borderRadius: ds.borderRadius.xs,
                          ),
                          child: Text(
                            product.tag,
                            style: ds.typography.labelSmall.copyWith(
                              color: ds.colors.onPrimaryContainer,
                            ),
                          ),
                        ),
                        SizedBox(height: ds.spacing.xs),
                        Text(
                          product.name,
                          style: ds.typography.labelLarge.copyWith(
                            color: ds.colors.onSurface,
                          ),
                        ),
                        SizedBox(height: ds.spacing.xxs),
                        Text(
                          product.desc,
                          style: ds.typography.bodySmall.copyWith(
                            color: ds.colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: ds.spacing.sm),
                      child: Text(
                        product.price,
                        style: ds.typography.titleSmall.copyWith(
                          color: ds.colors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMasonryNotesCard(TrTheme ds) {
    return TrCard(
      padding: EdgeInsets.all(ds.spacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            'Quadro Masonry de Notas (TrGridLayout.masonry)',
            style: ds.typography.titleSmall.copyWith(
              color: ds.colors.onSurface,
            ),
          ),
          SizedBox(height: ds.spacing.xxs),
          Text(
            'Estilo Pinterest: cada nota mantém sua altura natural e entra na coluna mais curta disponível.',
            style: ds.typography.bodySmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
          SizedBox(height: ds.spacing.md),
          TrGridView(
            layout: const TrGridLayout.masonry(),
            columns: const TrGridColumns.minExtent(160, maxCount: 3),
            crossAxisSpacing: ds.spacing.sm,
            mainAxisSpacing: ds.spacing.sm,
            itemCount: _masonryNotes.length,
            itemBuilder: (context, index) {
              final note = _masonryNotes[index];
              return Container(
                padding: EdgeInsets.all(ds.spacing.sm),
                decoration: BoxDecoration(
                  color: ds.colors.background,
                  borderRadius: ds.borderRadius.md,
                  border: Border.all(color: ds.colors.outlineVariant),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      note.tag.toUpperCase(),
                      style: ds.typography.labelSmall.copyWith(
                        color: ds.colors.primary,
                      ),
                    ),
                    SizedBox(height: ds.spacing.xxs),
                    Text(
                      note.title,
                      style: ds.typography.labelLarge.copyWith(
                        color: ds.colors.onSurface,
                      ),
                    ),
                    SizedBox(height: ds.spacing.xs),
                    Text(
                      note.body,
                      style: ds.typography.bodySmall.copyWith(
                        color: ds.colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildPagedJumpCard(TrTheme ds) {
    return TrCard(
      padding: EdgeInsets.all(ds.spacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            'Paginação, Header/Footer e Salto para Item (TrGridView.builder)',
            style: ds.typography.titleSmall.copyWith(
              color: ds.colors.onSurface,
            ),
          ),
          SizedBox(height: ds.spacing.xxs),
          Text(
            'Role até o final para disparar onEndReached ou use os botões para navegar com TrGridController.animateToIndex.',
            style: ds.typography.bodySmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
          SizedBox(height: ds.spacing.sm),
          Wrap(
            spacing: ds.spacing.xs,
            runSpacing: ds.spacing.xs,
            children: <Widget>[
              TrButton(
                label: 'Ir para #1',
                onPressed: () => _jumpToDemoItem(0),
              ),
              TrButton(
                label: 'Ir para #10',
                onPressed: () => _jumpToDemoItem(9),
              ),
              if (_pagedCount >= 20)
                TrButton(
                  label: 'Ir para #20',
                  onPressed: () => _jumpToDemoItem(19),
                ),
            ],
          ),
          SizedBox(height: ds.spacing.md),
          Container(
            height: 280,
            decoration: BoxDecoration(
              color: ds.colors.background,
              borderRadius: ds.borderRadius.md,
              border: Border.all(color: ds.colors.outlineVariant),
            ),
            child: TrGridView.builder(
              gridController: _pagedController,
              columns: const TrGridColumns.minExtent(140, maxCount: 3),
              crossAxisSpacing: ds.spacing.sm,
              mainAxisSpacing: ds.spacing.sm,
              padding: EdgeInsets.all(ds.spacing.sm),
              itemCount: _pagedCount,
              onEndReached: _loadMorePagedItems,
              endReachedThreshold: 120,
              header: Padding(
                padding: EdgeInsets.only(bottom: ds.spacing.sm),
                child: Container(
                  padding: EdgeInsets.all(ds.spacing.sm),
                  decoration: BoxDecoration(
                    color: ds.colors.primaryContainer,
                    borderRadius: ds.borderRadius.sm,
                  ),
                  child: Text(
                    'Header full-width — $_pagedCount de 36 itens carregados',
                    style: ds.typography.labelMedium.copyWith(
                      color: ds.colors.onPrimaryContainer,
                    ),
                  ),
                ),
              ),
              footer: Padding(
                padding: EdgeInsets.only(top: ds.spacing.sm),
                child: Center(
                  child: _isLoadingMore
                      ? const Padding(
                          padding: EdgeInsets.all(8),
                          child: SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        )
                      : Text(
                          _pagedCount >= 36
                              ? 'Fim da lista (36 itens).'
                              : 'Role para carregar mais...',
                          style: ds.typography.bodySmall.copyWith(
                            color: ds.colors.onSurfaceVariant,
                          ),
                        ),
                ),
              ),
              itemBuilder: (context, index) {
                final highlighted = _highlightedIndex == index;
                return Container(
                  padding: EdgeInsets.all(ds.spacing.sm),
                  decoration: BoxDecoration(
                    color: highlighted
                        ? ds.colors.primaryContainer
                        : ds.colors.surface,
                    borderRadius: ds.borderRadius.sm,
                    border: Border.all(
                      color: highlighted
                          ? ds.colors.primary
                          : ds.colors.outlineVariant,
                    ),
                  ),
                  child: Text(
                    'Item #${index + 1}',
                    style: ds.typography.labelMedium.copyWith(
                      color: highlighted
                          ? ds.colors.onPrimaryContainer
                          : ds.colors.onSurface,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _EnumSelector<T> extends StatelessWidget {
  const _EnumSelector({
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
  });

  final String label;
  final T value;
  final List<(T, String)> options;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(
          '$label:',
          style: ds.typography.labelMedium.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
        SizedBox(width: ds.spacing.xs),
        ...options.map((opt) {
          final selected = opt.$1 == value;
          return Padding(
            padding: EdgeInsets.only(right: ds.spacing.xxs),
            child: ChoiceChip(
              label: Text(opt.$2),
              selected: selected,
              onSelected: (_) => onChanged(opt.$1),
            ),
          );
        }),
      ],
    );
  }
}

class _ColumnSelector extends StatelessWidget {
  const _ColumnSelector({
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
  });

  final String label;
  final int value;
  final List<int> options;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(
          '$label:',
          style: ds.typography.labelMedium.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
        SizedBox(width: ds.spacing.xs),
        ...options.map((opt) {
          final selected = opt == value;
          return Padding(
            padding: EdgeInsets.only(right: ds.spacing.xxs),
            child: ChoiceChip(
              label: Text('$opt'),
              selected: selected,
              onSelected: (_) => onChanged(opt),
            ),
          );
        }),
      ],
    );
  }
}

class _SpacingSlider extends StatelessWidget {
  const _SpacingSlider({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final double value;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return Row(
      children: <Widget>[
        SizedBox(
          width: 170,
          child: Text(
            label,
            style: ds.typography.labelSmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
        ),
        Expanded(
          child: Slider(
            value: value,
            min: 0,
            max: 24,
            divisions: 6,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}
