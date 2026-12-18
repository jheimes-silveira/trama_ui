import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba **Visão Geral** do [TrTable].
final class TrTableOverview extends ComponentOverviewTab<TrTable<Object>> {
  /// Cria uma [TrTableOverview].
  const TrTableOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _TrTablePlayground();

  @override
  List<DocumentationDoAndDont<TrTable<Object>>> get usageDoAndDont => [
    DocumentationDoAndDont<TrTable<Object>>(
      type: DoAndDontType.do_,
      title: 'Use para exibição tabular simples, somente leitura',
      description:
          'TrTable resolve listagens, relatórios e resumos onde o usuário só '
          'precisa ler os dados. Para ordenação, filtros, seleção múltipla ou '
          'grandes volumes, prefira TrDataTable.',
      example: DocumentationExample<TrTable<Object>>(
        title: 'Resumo de pedidos em painel de operação',
        description:
            'Tabela leve com quatro colunas e total no rodapé para acompanhar '
            'a fila de expedição.',
        componentBuilder: (_) => _buildOrdersTable(
          caption: 'Pedidos recentes',
          responsive: TrTableResponsive.scroll,
          footer: const <Widget>[
            Text('Total'),
            SizedBox.shrink(),
            SizedBox.shrink(),
            Text('R\$ 4.800,00'),
          ],
        ),
        contextBuilder: (context, component) {
          final ds = TrTheme.of(context);
          return TrCard(
            child: Padding(
              padding: EdgeInsets.all(ds.spacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Fila de expedição',
                    style: ds.typography.titleSmall.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: ds.spacing.xs),
                  component,
                ],
              ),
            ),
          );
        },
      ),
    ),
    DocumentationDoAndDont<TrTable<Object>>(
      type: DoAndDontType.do_,
      title: 'Identifique visualmente o bloco com caption em dashboards',
      description:
          'O caption aparece como título visível da tabela nos modos scroll e '
          'cards. Em telas com várias tabelas ou relatórios, ele diferencia '
          'cada bloco e evita que o usuário precise inferir o contexto pelas '
          'colunas.',
      example: DocumentationExample<TrTable<Object>>(
        title: 'Faturamento por canal',
        description:
            'Caption visível identifica o recorte do relatório antes das '
            'colunas numéricas.',
        componentBuilder: (_) =>
            _buildFinanceTable(caption: 'Faturamento por canal — março/2026'),
        contextBuilder: (context, component) {
          final ds = TrTheme.of(context);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                'Relatório financeiro',
                style: ds.typography.labelMedium.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
              SizedBox(height: ds.spacing.xs),
              component,
            ],
          );
        },
      ),
    ),
    DocumentationDoAndDont<TrTable<Object>>(
      type: DoAndDontType.do_,
      title: 'Reserve width para colunas curtas e flex para textos longos',
      description:
          'Status, valores e datas têm conteúdo previsível e se beneficiam de '
          'largura fixa. Nomes e descrições devem usar flex e minWidth '
          'realistas para distribuir o espaço restante sem truncar.',
      example: DocumentationExample<TrTable<Object>>(
        title: 'Colunas fixas e flexíveis no mesmo registro',
        description:
            'Produto usa flex: 2 e minWidth: 180; Estoque e Preço usam width '
            'fixa e alinhamento à direita.',
        componentBuilder: (_) =>
            _buildProductsTable(caption: 'Catálogo — Eletrônicos'),
        contextBuilder: (context, component) {
          final ds = TrTheme.of(context);
          return TrCard(
            child: Padding(
              padding: EdgeInsets.all(ds.spacing.md),
              child: component,
            ),
          );
        },
      ),
    ),
    DocumentationDoAndDont<TrTable<Object>>(
      type: DoAndDontType.do_,
      title: 'Use footer para totais alinhados às colunas',
      description:
          'O rodapé recebe uma célula por coluna na mesma ordem de columns, '
          'garantindo que totais e contagens fiquem sob a coluna correta tanto '
          'no modo scroll quanto no rodapé "Resumo" do modo cards.',
      example: DocumentationExample<TrTable<Object>>(
        title: 'Relatório com rodapé de totais',
        description:
            'Soma de pedidos, receita e ticket médio alinhados às colunas '
            'numéricas.',
        componentBuilder: (_) => _buildFinanceTable(
          caption: 'Faturamento por canal',
          showFooter: true,
        ),
        contextBuilder: (context, component) {
          final ds = TrTheme.of(context);
          return TrCard(
            child: Padding(
              padding: EdgeInsets.all(ds.spacing.md),
              child: component,
            ),
          );
        },
      ),
    ),
    DocumentationDoAndDont<TrTable<Object>>(
      type: DoAndDontType.dont_,
      title: 'Não use TrTable para grandes volumes com paginação e ordenação',
      description:
          'TrTable não possui ordenação, paginação, seleção nem virtualização. '
          'Para milhares de registros com essas interações, use TrDataTable.',
      code:
          '// Evite TrTable para tabela operacional completa:\n'
          'TrTable<Pedido>(\n'
          '  columns: columns,\n'
          '  rows: todosOsPedidos, // sem paginação/virtualização\n'
          '  onRowTap: (p) => abrirDetalhe(p),\n'
          ')',
    ),
    DocumentationDoAndDont<TrTable<Object>>(
      type: DoAndDontType.dont_,
      title: 'Não esconda ações essenciais apenas no toque da linha',
      description:
          'onRowTap é um atalho de navegação, não um substituto de ações. Se '
          'a linha tem ações como editar ou cancelar, exponha um botão ou menu '
          'visível na própria linha.',
      code:
          '// Evite deixar ações críticas invisíveis:\n'
          'TrTable<Pedido>(\n'
          '  columns: [\n'
          '    TrTableColumn(label: "Pedido", cellBuilder: ...),\n'
          '    // sem coluna de ações visível\n'
          '  ],\n'
          '  rows: pedidos,\n'
          '  onRowTap: (pedido) => cancelarPedido(pedido),\n'
          ')',
    ),
    DocumentationDoAndDont<TrTable<Object>>(
      type: DoAndDontType.dont_,
      title: 'Não defina larguras fixas menores que o conteúdo esperado',
      description:
          'Colunas com width muito estreito (ou minWidth pequeno em colunas '
          'flexíveis) comprimem textos e números. Em valores monetários e '
          'status, prefira larguras suficientes para o pior caso realista.',
      example: DocumentationExample<TrTable<Object>>(
        title: 'Largura insuficiente em coluna numérica',
        description:
            'A coluna Total com width: 56 não comporta "R\$ 12.450,00" e '
            'força truncamento visual.',
        componentBuilder: (_) {
          return TrTable<_Pedido>(
            responsive: TrTableResponsive.scroll,
            compactBreakpoint: 0,
            columns: <TrTableColumn<_Pedido>>[
              TrTableColumn(
                label: 'Pedido',
                flex: 2,
                minWidth: 160,
                cellBuilder: (_, pedido) => Text(pedido.id),
              ),
              TrTableColumn(
                label: 'Total',
                width: 56,
                alignment: TrTableColumnAlignment.end,
                cellBuilder: (_, pedido) => Text(pedido.valor),
              ),
            ],
            rows: _pedidos.take(2).toList(),
          );
        },
        contextBuilder: (context, component) {
          final ds = TrTheme.of(context);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                'Evite: width pequeno demais para o valor',
                style: ds.typography.labelSmall.copyWith(
                  color: ds.colors.error,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: ds.spacing.xs),
              component,
            ],
          );
        },
      ),
    ),
    DocumentationDoAndDont<TrTable<Object>>(
      type: DoAndDontType.dont_,
      title: 'Não ignore o modo cards em containers estreitos',
      description:
          'Sidebars, diálogos e painéis com menos de compactBreakpoint (ou '
          'menor que a soma das larguras mínimas) caem automaticamente no modo '
          'cards. Projete as colunas com primary e rótulos claros pensando '
          'nessa leitura em cartões.',
      example: DocumentationExample<TrTable<Object>>(
        title: 'Tabela em painel estreito',
        description:
            'Em 320px de largura, cada pedido vira um card com a coluna '
            'primary como título e as demais como pares rótulo/valor.',
        componentBuilder: (_) => _buildOrdersTable(
          caption: 'Pedidos recentes',
          responsive: TrTableResponsive.scroll,
          compactBreakpoint: 600,
          showFooter: false,
        ),
        contextBuilder: (context, component) {
          final ds = TrTheme.of(context);
          return Align(
            alignment: Alignment.centerLeft,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 320),
              child: SizedBox(
                width: double.infinity,
                child: TrCard(
                  child: Padding(
                    padding: EdgeInsets.all(ds.spacing.md),
                    child: component,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    ),
  ];

  @override
  List<DocumentationExample<TrTable<Object>>> get realExamples => [
    DocumentationExample<TrTable<Object>>(
      title: 'Fila de Expedição — Painel de Operações',
      description:
          'Pedidos recentes com caption, status em TrBadge, totais no rodapé '
          'e linhas acionáveis para abrir o detalhe do pedido.',
      componentBuilder: (context) => _buildOrdersTable(
        caption: 'Pedidos recentes',
        responsive: TrTableResponsive.scroll,
        compactBreakpoint: 720,
        footer: const <Widget>[
          Text('Total'),
          SizedBox.shrink(),
          SizedBox.shrink(),
          Text('R\$ 4.800,00'),
        ],
        onRowTap: (pedido) {
          ScaffoldMessenger.maybeOf(context)?.showSnackBar(
            SnackBar(content: Text('Abrindo pedido ${pedido.id}')),
          );
        },
      ),
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return TrCard(
          child: Padding(
            padding: EdgeInsets.all(ds.spacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'Fila de expedição',
                  style: ds.typography.titleSmall.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: ds.spacing.xs),
                const TrBadge.secondary(child: Text('4 pedidos em aberto')),
                SizedBox(height: ds.spacing.md),
                component,
              ],
            ),
          ),
        );
      },
    ),
    DocumentationExample<TrTable<Object>>(
      title: 'Fechamento Financeiro — Relatório por Canal',
      description:
          'Colunas numéricas alinhadas à direita e rodapé com totais para '
          'leitura rápida de faturamento, pedidos e ticket médio.',
      componentBuilder: (_) =>
          _buildFinanceTable(caption: 'Faturamento por canal — março/2026'),
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return TrCard(
          child: Padding(
            padding: EdgeInsets.all(ds.spacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'Fechamento financeiro',
                  style: ds.typography.titleSmall.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: ds.spacing.xs),
                Text(
                  'Consolidado de março de 2026 · atualizado há 12 min',
                  style: ds.typography.bodySmall.copyWith(
                    color: ds.colors.onSurfaceVariant,
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                component,
              ],
            ),
          ),
        );
      },
    ),
    DocumentationExample<TrTable<Object>>(
      title: 'Catálogo de Eletrônicos — Painel Estreito',
      description:
          'Em uma sidebar de 340px, o modo cards assume o layout: o produto '
          'vira título do card e categoria, estoque e preço viram pares '
          'rótulo/valor.',
      componentBuilder: (_) => _buildProductsTable(caption: 'Catálogo'),
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return Align(
          alignment: Alignment.centerLeft,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 340),
            child: SizedBox(
              width: double.infinity,
              child: TrCard(
                child: Padding(
                  padding: EdgeInsets.all(ds.spacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Eletrônicos em estoque',
                        style: ds.typography.titleSmall.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: ds.spacing.xs),
                      Text(
                        'Painel lateral do controle de inventário',
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                      SizedBox(height: ds.spacing.md),
                      component,
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    ),
    DocumentationExample<TrTable<Object>>(
      title: 'Filtro Sem Resultados — Estado Vazio',
      description:
          'Quando rows está vazio, emptyBuilder assume a área da tabela com '
          'mensagem específica do filtro aplicado e ação de suporte.',
      componentBuilder: (_) => TrTable<_Pedido>(
        caption: 'Pedidos de hoje',
        responsive: TrTableResponsive.cards,
        columns: _orderColumns(),
        rows: const <_Pedido>[],
        emptyBuilder: (context, ds) => Padding(
          padding: EdgeInsets.all(ds.spacing.xl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Icon(
                Icons.search_off,
                size: 48,
                color: ds.colors.onSurfaceVariant,
              ),
              SizedBox(height: ds.spacing.sm),
              Text(
                'Nenhum pedido encontrado',
                style: ds.typography.titleSmall.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
              SizedBox(height: ds.spacing.xs),
              Text(
                'Ajuste o período ou remova o filtro "Aguardando pagamento".',
                textAlign: TextAlign.center,
                style: ds.typography.bodySmall.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return TrCard(
          child: Padding(
            padding: EdgeInsets.all(ds.spacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Wrap(
                  spacing: ds.spacing.xs,
                  runSpacing: ds.spacing.xs,
                  children: <Widget>[
                    TrBadge(child: const Text('Hoje')),
                    TrBadge.outline(child: const Text('Aguardando pagamento')),
                  ],
                ),
                SizedBox(height: ds.spacing.md),
                component,
              ],
            ),
          ),
        );
      },
    ),
  ];
}

class _Pedido {
  const _Pedido({
    required this.id,
    required this.cliente,
    required this.status,
    required this.valor,
    required this.data,
  });

  final String id;
  final String cliente;
  final String status;
  final String valor;
  final String data;
}

const _pedidos = <_Pedido>[
  _Pedido(
    id: 'PED-2026-1041',
    cliente: 'João Silva',
    status: 'Entregue',
    valor: 'R\$ 1.250,00',
    data: '15/03/2026',
  ),
  _Pedido(
    id: 'PED-2026-1042',
    cliente: 'Maria Santos',
    status: 'Em separação',
    valor: 'R\$ 890,00',
    data: '16/03/2026',
  ),
  _Pedido(
    id: 'PED-2026-1043',
    cliente: 'Pedro Oliveira',
    status: 'Aguardando pagamento',
    valor: 'R\$ 2.100,00',
    data: '16/03/2026',
  ),
  _Pedido(
    id: 'PED-2026-1044',
    cliente: 'Ana Costa',
    status: 'Enviado',
    valor: 'R\$ 560,00',
    data: '17/03/2026',
  ),
];

class _LinhaFinanceira {
  const _LinhaFinanceira({
    required this.canal,
    required this.pedidos,
    required this.receita,
    required this.ticketMedio,
  });

  final String canal;
  final int pedidos;
  final String receita;
  final String ticketMedio;
}

const _linhasFinanceiras = <_LinhaFinanceira>[
  _LinhaFinanceira(
    canal: 'E-commerce próprio',
    pedidos: 680,
    receita: 'R\$ 72.400,00',
    ticketMedio: 'R\$ 106,47',
  ),
  _LinhaFinanceira(
    canal: 'Marketplace',
    pedidos: 420,
    receita: 'R\$ 38.500,00',
    ticketMedio: 'R\$ 91,67',
  ),
  _LinhaFinanceira(
    canal: 'Loja física',
    pedidos: 150,
    receita: 'R\$ 17.550,00',
    ticketMedio: 'R\$ 117,00',
  ),
];

class _Produto {
  const _Produto({
    required this.sku,
    required this.nome,
    required this.categoria,
    required this.estoque,
    required this.preco,
  });

  final String sku;
  final String nome;
  final String categoria;
  final int estoque;
  final String preco;
}

const _produtos = <_Produto>[
  _Produto(
    sku: 'NB-15-PRO',
    nome: 'Notebook Pro 15"',
    categoria: 'Notebooks',
    estoque: 24,
    preco: 'R\$ 6.499,00',
  ),
  _Produto(
    sku: 'MS-SEM-FIO',
    nome: 'Mouse sem fio',
    categoria: 'Acessórios',
    estoque: 142,
    preco: 'R\$ 129,90',
  ),
  _Produto(
    sku: 'TEC-MEC-75',
    nome: 'Teclado mecânico 75%',
    categoria: 'Periféricos',
    estoque: 38,
    preco: 'R\$ 489,00',
  ),
];

Widget _statusPedidoCell(BuildContext context, _Pedido pedido) {
  return switch (pedido.status) {
    'Entregue' => TrBadge.secondary(child: Text(pedido.status)),
    'Enviado' => TrBadge(child: Text(pedido.status)),
    'Em separação' => TrBadge.outline(child: Text(pedido.status)),
    _ => TrBadge.destructive(child: Text(pedido.status)),
  };
}

List<TrTableColumn<_Pedido>> _orderColumns() {
  return <TrTableColumn<_Pedido>>[
    TrTableColumn(
      label: 'Pedido',
      flex: 2,
      minWidth: 150,
      primary: true,
      cellBuilder: (context, pedido) => Text(
        pedido.id,
        style: TrTheme.of(context).typography.bodyMedium
            .copyWith(fontWeight: FontWeight.w600),
      ),
    ),
    TrTableColumn(
      label: 'Cliente',
      flex: 2,
      minWidth: 130,
      cellBuilder: (_, pedido) => Text(pedido.cliente),
    ),
    TrTableColumn(label: 'Status', width: 170, cellBuilder: _statusPedidoCell),
    TrTableColumn(
      label: 'Valor',
      width: 120,
      alignment: TrTableColumnAlignment.end,
      cellBuilder: (_, pedido) => Text(pedido.valor),
    ),
  ];
}

TrTable<_Pedido> _buildOrdersTable({
  required String caption,
  required TrTableResponsive responsive,
  double compactBreakpoint = 600,
  List<Widget>? footer,
  bool showFooter = true,
  ValueChanged<_Pedido>? onRowTap,
}) {
  return TrTable<_Pedido>(
    caption: caption,
    responsive: responsive,
    compactBreakpoint: compactBreakpoint,
    columns: _orderColumns(),
    rows: _pedidos,
    footer: showFooter ? footer : null,
    onRowTap: onRowTap,
  );
}

TrTable<_LinhaFinanceira> _buildFinanceTable({
  required String caption,
  bool showFooter = true,
}) {
  return TrTable<_LinhaFinanceira>(
    caption: caption,
    responsive: TrTableResponsive.scroll,
    compactBreakpoint: 560,
    columns: <TrTableColumn<_LinhaFinanceira>>[
      TrTableColumn(
        label: 'Canal',
        flex: 2,
        minWidth: 170,
        primary: true,
        cellBuilder: (_, linha) => Text(linha.canal),
      ),
      TrTableColumn(
        label: 'Pedidos',
        width: 100,
        alignment: TrTableColumnAlignment.end,
        cellBuilder: (_, linha) => Text('${linha.pedidos}'),
      ),
      TrTableColumn(
        label: 'Receita',
        width: 130,
        alignment: TrTableColumnAlignment.end,
        cellBuilder: (_, linha) => Text(linha.receita),
      ),
      TrTableColumn(
        label: 'Ticket médio',
        width: 130,
        alignment: TrTableColumnAlignment.end,
        cellBuilder: (_, linha) => Text(linha.ticketMedio),
      ),
    ],
    rows: _linhasFinanceiras,
    footer: showFooter
        ? const <Widget>[
            Text('TOTAL'),
            Text('1.250'),
            Text('R\$ 128.450,00'),
            Text('R\$ 102,76'),
          ]
        : null,
  );
}

TrTable<_Produto> _buildProductsTable({required String caption}) {
  return TrTable<_Produto>(
    caption: caption,
    responsive: TrTableResponsive.scroll,
    compactBreakpoint: 620,
    columns: <TrTableColumn<_Produto>>[
      TrTableColumn(
        label: 'Produto',
        flex: 2,
        minWidth: 180,
        primary: true,
        cellBuilder: (context, produto) {
          final ds = TrTheme.of(context);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                produto.nome,
                overflow: TextOverflow.ellipsis,
                style: ds.typography.bodyMedium.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                produto.sku,
                overflow: TextOverflow.ellipsis,
                style: ds.typography.labelSmall.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
            ],
          );
        },
      ),
      TrTableColumn(
        label: 'Categoria',
        width: 130,
        cellBuilder: (_, produto) => Text(produto.categoria),
      ),
      TrTableColumn(
        label: 'Estoque',
        width: 90,
        alignment: TrTableColumnAlignment.end,
        semanticLabel: 'Quantidade em estoque',
        cellBuilder: (_, produto) => Text('${produto.estoque} un.'),
      ),
      TrTableColumn(
        label: 'Preço',
        width: 120,
        alignment: TrTableColumnAlignment.end,
        cellBuilder: (_, produto) => Text(produto.preco),
      ),
    ],
    rows: _produtos,
  );
}

class _TrTablePlayground extends StatefulWidget {
  const _TrTablePlayground();

  @override
  State<_TrTablePlayground> createState() => _TrTablePlaygroundState();
}

class _TrTablePlaygroundState extends State<_TrTablePlayground> {
  TrTableResponsive _responsive = TrTableResponsive.scroll;
  double _compactBreakpoint = 600;
  bool _tapEnabled = true;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return TrCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Wrap(
            spacing: ds.spacing.sm,
            runSpacing: ds.spacing.sm,
            children: <Widget>[
              TrButton(
                label: _responsive == TrTableResponsive.cards
                    ? 'Modo: Cards'
                    : 'Modo: Scroll',
                onPressed: () {
                  setState(() {
                    _responsive = _responsive == TrTableResponsive.cards
                        ? TrTableResponsive.scroll
                        : TrTableResponsive.cards;
                  });
                },
              ),
              TrButton(
                label: 'Breakpoint: ${_compactBreakpoint.toInt()}px',
                variant: TrButtonVariant.outline,
                onPressed: () {
                  const options = <double>[400, 600, 800, 1000];
                  final current = options.indexOf(_compactBreakpoint);
                  setState(() {
                    _compactBreakpoint =
                        options[(current + 1) % options.length];
                  });
                },
              ),
              TrButton(
                label: _tapEnabled ? 'onRowTap: ativo' : 'onRowTap: nulo',
                variant: TrButtonVariant.outline,
                onPressed: () => setState(() => _tapEnabled = !_tapEnabled),
              ),
            ],
          ),
          SizedBox(height: ds.spacing.sm),
          Text(
            'A tabela ocupa o espaço disponível. Reduza a largura da janela '
            'para ver a troca automática para o modo cards.',
            style: ds.typography.bodySmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
          SizedBox(height: ds.spacing.md),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(ds.spacing.sm),
            decoration: BoxDecoration(
              color: ds.colors.surfaceVariant.withValues(alpha: 0.4),
              borderRadius: ds.borderRadius.sm,
              border: Border.all(color: ds.colors.outlineVariant),
            ),
            child: SizedBox(
              height: 360,
              child: TrTable<_Pedido>(
                caption: 'Pedidos recentes',
                responsive: _responsive,
                compactBreakpoint: _compactBreakpoint,
                columns: _orderColumns(),
                rows: _pedidos,
                footer: const <Widget>[
                  Text('Total'),
                  SizedBox.shrink(),
                  SizedBox.shrink(),
                  Text('R\$ 4.800,00'),
                ],
                onRowTap: _tapEnabled
                    ? (pedido) {
                        ScaffoldMessenger.maybeOf(context)?.showSnackBar(
                          SnackBar(
                            content: Text('Pedido selecionado: ${pedido.id}'),
                          ),
                        );
                      }
                    : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
