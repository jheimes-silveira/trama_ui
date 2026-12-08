import 'package:flutter/material.dart';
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

class _GridViewOverviewPageState extends State<GridViewOverviewPage> {
  int _crossAxisCount = 3;
  double _crossAxisSpacing = 12;
  double _mainAxisSpacing = 12;
  int _itemCount = 6;
  bool _reverse = false;

  static const _catalogProducts = <({String name, String price, String tag})>[
    (name: 'Cadeira Ergonômica', price: 'R\$ 1.290', tag: 'Destaque'),
    (name: 'Luminária Mesa LED', price: 'R\$ 249', tag: 'Novo'),
    (name: 'Teclado Mecânico', price: 'R\$ 480', tag: 'Promo'),
    (name: 'Suporte Notebook', price: 'R\$ 165', tag: 'Top'),
    (name: 'Mouse Sem Fio', price: 'R\$ 219', tag: 'Novo'),
    (name: 'Hub USB-C 7 em 1', price: 'R\$ 189', tag: 'Oferta'),
  ];

  static const _shortcutCategories = <({String label, TrIconData icon})>[
    (label: 'Catálogo', icon: TrIcons.gridFour),
    (label: 'Clientes', icon: TrIcons.users),
    (label: 'Relatórios', icon: TrIcons.fileText),
    (label: 'Temas', icon: TrIcons.palette),
    (label: 'Guias', icon: TrIcons.bookOpen),
    (label: 'Visão', icon: TrIcons.visibility),
  ];

  static const _kpiMetrics = <({String label, String value, String delta})>[
    (label: 'Receita Mensal', value: 'R\$ 84,2k', delta: '+12,4%'),
    (label: 'Pedidos Pagos', value: '1.284', delta: '+8,1%'),
    (label: 'Ticket Médio', value: 'R\$ 65,60', delta: '+3,2%'),
    (label: 'Conversão', value: '4,28%', delta: '+0,6%'),
  ];

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrGridView',
      description:
          'Grade alinhada com animação de entrada escalonada (staggered reveal) baseada em AlignedGridView.count. Ajusta automaticamente a altura de cada linha ao conteúdo mais alto e integra-se a telas roláveis com shrinkWrap ativo e tokens de TrTheme.',
      componentPath: 'lib/src/components/tr_grid_view.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Ajuste colunas, espaçamentos, quantidade de itens e ordem reversa para observar o comportamento da grade e da animação de entrada.',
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
                      _ColumnSelector(
                        label: 'Colunas',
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
                      crossAxisCount: _crossAxisCount,
                      crossAxisSpacing: _crossAxisSpacing,
                      mainAxisSpacing: _mainAxisSpacing,
                      itemCount: _itemCount,
                      reverse: _reverse,
                      itemBuilder: (context, index) {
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
                              Text(
                                'Item ${index + 1}',
                                style: ds.typography.labelLarge.copyWith(
                                  color: ds.colors.onSurface,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              SizedBox(height: ds.spacing.xxs),
                              Text(
                                'Linha ${(index ~/ _crossAxisCount) + 1}',
                                style: ds.typography.bodySmall.copyWith(
                                  color: ds.colors.onSurfaceVariant,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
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
            description:
                'Diretrizes práticas para escolher TrGridView em vez de listas ou grids paginados.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use em coleções finitas dentro de telas roláveis',
                  description:
                      'Ideal para vitrines de produtos, atalhos de categorias e painéis de KPIs dentro de SingleChildScrollView ou ListView, pois já opera com shrinkWrap interno.',
                  example: TrGridView(
                    crossAxisCount: 2,
                    itemCount: 4,
                    crossAxisSpacing: ds.spacing.sm,
                    mainAxisSpacing: ds.spacing.sm,
                    itemBuilder: (_, index) => TrCard.raw(
                      elevation: 0,
                      padding: EdgeInsets.all(ds.spacing.sm),
                      child: Text(
                        'Atalho ${index + 1}',
                        style: ds.typography.labelMedium.copyWith(
                          color: ds.colors.onSurface,
                        ),
                      ),
                    ),
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use quando os cards têm alturas variáveis por linha',
                  description:
                      'AlignedGridView alinha automaticamente a altura de todos os cards de uma mesma linha sem exigir childAspectRatio fixo.',
                  example: TrGridView(
                    crossAxisCount: 2,
                    itemCount: 2,
                    crossAxisSpacing: ds.spacing.sm,
                    itemBuilder: (_, index) => TrCard.raw(
                      elevation: 0,
                      padding: EdgeInsets.all(ds.spacing.sm),
                      child: Text(
                        index == 0
                            ? 'Card curto'
                            : 'Card com texto mais longo em duas linhas para alinhar a linha',
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.onSurface,
                        ),
                      ),
                    ),
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Combine com espaçamentos do TrTheme',
                  description:
                      'Passe ds.spacing.sm ou ds.spacing.md em crossAxisSpacing e mainAxisSpacing para manter ritmo visual consistente.',
                  example: TrGridView(
                    crossAxisCount: 3,
                    itemCount: 3,
                    crossAxisSpacing: ds.spacing.md,
                    mainAxisSpacing: ds.spacing.md,
                    itemBuilder: (_, index) => Container(
                      padding: EdgeInsets.all(ds.spacing.sm),
                      decoration: BoxDecoration(
                        color: ds.colors.background,
                        borderRadius: ds.borderRadius.sm,
                        border: Border.all(color: ds.colors.outlineVariant),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        'KPI ${index + 1}',
                        style: ds.typography.labelSmall.copyWith(
                          color: ds.colors.onSurface,
                        ),
                      ),
                    ),
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use para listas infinitas com centenas de itens',
                  description:
                      'Como usa shrinkWrap: true e NeverScrollableScrollPhysics por padrão, renderiza todos os filhos de uma vez; prefira SliverGrid para grandes volumes.',
                  code:
                      '// Evite:\nTrGridView(itemCount: 5000, ...)\n\n// Prefira:\nSliverGrid.builder(childCount: 5000, ...)',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não exceda 2–3 colunas em viewports mobile estreitas',
                  description:
                      'Colunas em excesso comprimem títulos e preços. Adapte crossAxisCount conforme a largura disponível (LayoutBuilder).',
                  example: TrGridView(
                    crossAxisCount: 5,
                    itemCount: 5,
                    crossAxisSpacing: ds.spacing.xxs,
                    itemBuilder: (_, index) => Container(
                      padding: EdgeInsets.all(ds.spacing.xxs),
                      decoration: BoxDecoration(
                        color: ds.colors.background,
                        borderRadius: ds.borderRadius.xs,
                        border: Border.all(color: ds.colors.outlineVariant),
                      ),
                      child: Text(
                        'Produto ${index + 1}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: ds.typography.labelSmall.copyWith(
                          color: ds.colors.onSurface,
                        ),
                      ),
                    ),
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não misture conteúdos sem relação na mesma grade',
                  description:
                      'Cada item da grade deve compartilhar estrutura visual semelhante para facilitar a varredura ocular.',
                  example: TrGridView(
                    crossAxisCount: 2,
                    itemCount: 2,
                    crossAxisSpacing: ds.spacing.sm,
                    itemBuilder: (_, index) => Container(
                      padding: EdgeInsets.all(ds.spacing.sm),
                      decoration: BoxDecoration(
                        color: ds.colors.background,
                        borderRadius: ds.borderRadius.sm,
                        border: Border.all(color: ds.colors.outlineVariant),
                      ),
                      child: index == 0
                          ? TrButton(
                              label: 'Ação solta',
                              onPressed: () {},
                            )
                          : Text(
                              'Parágrafo de aviso sem relação com o botão ao lado.',
                              style: ds.typography.bodySmall.copyWith(
                                color: ds.colors.onSurfaceVariant,
                              ),
                            ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Exemplos em Situações Reais',
            description:
                'Cenários autênticos de produto usando TrGridView com tokens do TrTheme.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _buildProductCatalogCard(ds),
                SizedBox(height: ds.spacing.md),
                _buildCategoryShortcutsCard(ds),
                SizedBox(height: ds.spacing.md),
                _buildKpiDashboardCard(ds),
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
            'Vitrine de Catálogo de Produtos',
            style: ds.typography.titleSmall.copyWith(
              color: ds.colors.onSurface,
            ),
          ),
          SizedBox(height: ds.spacing.xxs),
          Text(
            'Grade de 2 colunas com altura adaptada ao conteúdo de cada card.',
            style: ds.typography.bodySmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
          SizedBox(height: ds.spacing.md),
          TrGridView(
            crossAxisCount: 2,
            crossAxisSpacing: ds.spacing.sm,
            mainAxisSpacing: ds.spacing.sm,
            itemCount: _catalogProducts.length,
            itemBuilder: (context, index) {
              final product = _catalogProducts[index];
              return Container(
                padding: EdgeInsets.all(ds.spacing.sm),
                decoration: BoxDecoration(
                  color: ds.colors.background,
                  borderRadius: ds.borderRadius.md,
                  border: Border.all(color: ds.colors.outlineVariant),
                ),
                child: Column(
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
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: ds.spacing.xxs),
                    Text(
                      product.price,
                      style: ds.typography.titleSmall.copyWith(
                        color: ds.colors.primary,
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

  Widget _buildCategoryShortcutsCard(TrTheme ds) {
    return TrCard(
      padding: EdgeInsets.all(ds.spacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            'Grade de Categorias e Atalhos',
            style: ds.typography.titleSmall.copyWith(
              color: ds.colors.onSurface,
            ),
          ),
          SizedBox(height: ds.spacing.xxs),
          Text(
            'Grade de 3 colunas para navegação rápida em menus iniciais.',
            style: ds.typography.bodySmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
          SizedBox(height: ds.spacing.md),
          TrGridView(
            crossAxisCount: 3,
            crossAxisSpacing: ds.spacing.sm,
            mainAxisSpacing: ds.spacing.sm,
            itemCount: _shortcutCategories.length,
            itemBuilder: (context, index) {
              final item = _shortcutCategories[index];
              return Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ds.spacing.xs,
                  vertical: ds.spacing.sm,
                ),
                decoration: BoxDecoration(
                  color: ds.colors.background,
                  borderRadius: ds.borderRadius.md,
                  border: Border.all(color: ds.colors.outlineVariant),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    TrIcon(item.icon, size: 22, color: ds.colors.primary),
                    SizedBox(height: ds.spacing.xs),
                    Text(
                      item.label,
                      style: ds.typography.labelMedium.copyWith(
                        color: ds.colors.onSurface,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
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

  Widget _buildKpiDashboardCard(TrTheme ds) {
    return TrCard(
      padding: EdgeInsets.all(ds.spacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            'Painel de Métricas / KPIs',
            style: ds.typography.titleSmall.copyWith(
              color: ds.colors.onSurface,
            ),
          ),
          SizedBox(height: ds.spacing.xxs),
          Text(
            'Indicadores financeiros alinhados em 2 colunas com destaque de variação.',
            style: ds.typography.bodySmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
          SizedBox(height: ds.spacing.md),
          TrGridView(
            crossAxisCount: 2,
            crossAxisSpacing: ds.spacing.md,
            mainAxisSpacing: ds.spacing.md,
            itemCount: _kpiMetrics.length,
            itemBuilder: (context, index) {
              final metric = _kpiMetrics[index];
              return Container(
                padding: EdgeInsets.all(ds.spacing.sm),
                decoration: BoxDecoration(
                  color: ds.colors.background,
                  borderRadius: ds.borderRadius.md,
                  border: Border.all(color: ds.colors.outlineVariant),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      metric.label,
                      style: ds.typography.bodySmall.copyWith(
                        color: ds.colors.onSurfaceVariant,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: ds.spacing.xs),
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: Text(
                            metric.value,
                            style: ds.typography.titleMedium.copyWith(
                              color: ds.colors.onSurface,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        SizedBox(width: ds.spacing.xs),
                        Text(
                          metric.delta,
                          style: ds.typography.labelSmall.copyWith(
                            color: ds.colors.success,
                          ),
                        ),
                      ],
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
