import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba **Variantes** do [TrTable].
final class TrTableVariants extends ComponentVariantsTab<TrTable<Object>> {
  /// Cria uma [TrTableVariants].
  const TrTableVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrTable<Object>>> get variants => [
    DocumentationVariant<TrTable<Object>>(
      name: 'Cards (padrão)',
      description:
          'Cada linha vira um card; a coluna primary é o título e as demais '
          'viram pares rótulo/valor. Ideal para painéis estreitos e mobile.',
      example: DocumentationExample<TrTable<Object>>(
        title: 'Cards em painel lateral de pedidos',
        description:
            'Com responsive omitido (padrão cards), a tabela empilha os pedidos '
            'mantendo rótulo e valor legíveis em 340px.',
        componentBuilder: (_) => TrTable<_Pedido>(
          caption: 'Pedidos em separação',
          columns: _orderColumns(),
          rows: _pedidos,
          footer: const <Widget>[
            Text('Total'),
            SizedBox.shrink(),
            SizedBox.shrink(),
            Text('R\$ 4.800,00'),
          ],
        ),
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
                    child: component,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    ),
    DocumentationVariant<TrTable<Object>>(
      name: 'Scroll com cabeçalho e rodapé alinhados',
      description:
          'Mantém header, linhas e footer na mesma largura mínima total e '
          'rola horizontalmente quando falta espaço.',
      example: DocumentationExample<TrTable<Object>>(
        title: 'Relatório financeiro com scroll',
        description:
            'Colunas numéricas alinhadas à direita e rodapé de totais para '
            'fechamento de mês.',
        componentBuilder: (_) => TrTable<_LinhaFinanceira>(
          caption: 'Faturamento por canal',
          responsive: TrTableResponsive.scroll,
          columns: _financeColumns(),
          rows: _linhas,
          footer: const <Widget>[
            Text('TOTAL'),
            Text('1.250'),
            Text('R\$ 128.450,00'),
            Text('R\$ 102,76'),
          ],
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
    DocumentationVariant<TrTable<Object>>(
      name: 'Compacto automático por breakpoint',
      description:
          'Mesmo em responsive: scroll, largura menor que compactBreakpoint '
          '(ou que a soma das larguras mínimas) força o modo cards.',
      example: DocumentationExample<TrTable<Object>>(
        title: 'Tabela de scroll em container estreito',
        description:
            'Em 360px de largura com compactBreakpoint: 600, as linhas são '
            'convertidas automaticamente em cards.',
        componentBuilder: (_) => TrTable<_Pedido>(
          caption: 'Pedidos recentes',
          responsive: TrTableResponsive.scroll,
          compactBreakpoint: 600,
          columns: _orderColumns(),
          rows: _pedidos.take(2).toList(),
        ),
        contextBuilder: (context, component) {
          final ds = TrTheme.of(context);
          return Align(
            alignment: Alignment.centerLeft,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 360),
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
    DocumentationVariant<TrTable<Object>>(
      name: 'Estilo personalizado (TrTableStyle)',
      description:
          'TrTableStyle.inherit(theme).copyWith(...) muda cabeçalho, zebra, '
          'bordas e padding sem quebrar os tokens do tema claro/escuro.',
      example: DocumentationExample<TrTable<Object>>(
        title: 'Cabeçalho com cor da marca',
        description:
            'Header em primaryContainer, zebra mais suave e células com '
            'padding vertical reduzido.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrTable<_Pedido>(
            caption: 'Ranking de vendas — semana 11',
            responsive: TrTableResponsive.scroll,
            style: TrTableStyle.inherit(ds).copyWith(
              headerBackgroundColor: ds.colors.primaryContainer,
              headerTextStyle: ds.typography.labelMedium.copyWith(
                fontWeight: FontWeight.bold,
                color: ds.colors.onPrimaryContainer,
              ),
              zebraColor: ds.colors.surfaceVariant.withValues(alpha: 0.25),
              cellPadding: EdgeInsets.symmetric(
                horizontal: ds.spacing.sm,
                vertical: ds.spacing.xs,
              ),
            ),
            columns: _orderColumns(),
            rows: _pedidos,
          );
        },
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
    DocumentationVariant<TrTable<Object>>(
      name: 'Linha clicável (onRowTap)',
      description:
          'Com onRowTap informado, linha ou card vira área interativa com '
          'InkWell e ativação por Enter/Espaço via teclado.',
      example: DocumentationExample<TrTable<Object>>(
        title: 'Pedidos com detalhe ao tocar',
        description:
            'Cada card responde ao toque e ao teclado; no modo scroll a linha '
            'inteira recebe o ripple do InkWell.',
        componentBuilder: (context) => TrTable<_Pedido>(
          caption: 'Pedidos recentes',
          responsive: TrTableResponsive.scroll,
          columns: _orderColumns(),
          rows: _pedidos.take(3).toList(),
          onRowTap: (pedido) {
            ScaffoldMessenger.maybeOf(context)?.showSnackBar(
              SnackBar(content: Text('Abrir detalhe de ${pedido.id}')),
            );
          },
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
    DocumentationVariant<TrTable<Object>>(
      name: 'Estado vazio com emptyBuilder',
      description:
          'Quando rows está vazio, emptyBuilder recebe o contexto e o TrTheme '
          'ativo para compor uma mensagem específica do filtro.',
      example: DocumentationExample<TrTable<Object>>(
        title: 'Nenhum pedido encontrado',
        description:
            'Mensagem e orientação personalizadas para o filtro aplicado.',
        componentBuilder: (_) => TrTable<_Pedido>(
          caption: 'Pedidos de hoje',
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
                  'Tente ampliar o período de busca.',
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
              child: component,
            ),
          );
        },
      ),
    ),
  ];

  @override
  List<StateItem> get states => const <StateItem>[
    StateItem(
      name: 'data',
      description:
          'Linha padrão com fundo alternado (zebra) no modo scroll ou card no '
          'modo cards.',
    ),
    StateItem(
      name: 'tap',
      description:
          'Ativado quando onRowTap é informado: InkWell com ripple e '
          'FocusableActionDetector para Enter e Espaço.',
    ),
    StateItem(
      name: 'empty',
      description:
          'Exibido quando rows está vazio: emptyBuilder ou ícone e mensagem '
          'padrão.',
    ),
  ];
}

class _Pedido {
  const _Pedido({
    required this.id,
    required this.cliente,
    required this.status,
    required this.valor,
  });

  final String id;
  final String cliente;
  final String status;
  final String valor;
}

const _pedidos = <_Pedido>[
  _Pedido(
    id: 'PED-2026-1041',
    cliente: 'João Silva',
    status: 'Entregue',
    valor: 'R\$ 1.250,00',
  ),
  _Pedido(
    id: 'PED-2026-1042',
    cliente: 'Maria Santos',
    status: 'Em separação',
    valor: 'R\$ 890,00',
  ),
  _Pedido(
    id: 'PED-2026-1043',
    cliente: 'Pedro Oliveira',
    status: 'Aguardando pagamento',
    valor: 'R\$ 2.100,00',
  ),
  _Pedido(
    id: 'PED-2026-1044',
    cliente: 'Ana Costa',
    status: 'Enviado',
    valor: 'R\$ 560,00',
  ),
];

Widget _statusCell(BuildContext context, _Pedido pedido) {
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
      cellBuilder: (_, pedido) => Text(pedido.id),
    ),
    TrTableColumn(
      label: 'Cliente',
      flex: 2,
      minWidth: 130,
      cellBuilder: (_, pedido) => Text(pedido.cliente),
    ),
    TrTableColumn(label: 'Status', width: 170, cellBuilder: _statusCell),
    TrTableColumn(
      label: 'Valor',
      width: 120,
      alignment: TrTableColumnAlignment.end,
      cellBuilder: (_, pedido) => Text(pedido.valor),
    ),
  ];
}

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

const _linhas = <_LinhaFinanceira>[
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

List<TrTableColumn<_LinhaFinanceira>> _financeColumns() {
  return <TrTableColumn<_LinhaFinanceira>>[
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
  ];
}
