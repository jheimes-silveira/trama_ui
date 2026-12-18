import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba **Acessibilidade** do [TrTable].
final class TrTableAccessibility
    extends ComponentAccessibilityTab<TrTable<Object>> {
  /// Cria uma [TrTableAccessibility].
  const TrTableAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const <DocumentationWcagRule>[
    DocumentationWcagRule(
      criterion: '1.3.1',
      title: 'Informações e Relações',
      description:
          'Quando caption ou semanticLabel é informado, a tabela é envolvida '
          'em Semantics(container: true, label: ...). No modo cards, cada '
          'campo exibe o rótulo da coluna (semanticLabel ?? label) ao lado do '
          'valor, preservando a relação rótulo-valor.',
    ),
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'O nome acessível vem de semanticLabel ?? caption. Linhas com '
          'onRowTap são envolvidas por InkWell (papel de botão) e '
          'FocusableActionDetector, e cada linha do modo scroll é agrupada em '
          'Semantics(container: true).',
    ),
    DocumentationWcagRule(
      criterion: '2.1.1',
      title: 'Teclado',
      description:
          'Linhas acionáveis respondem a Enter e Espaço por meio de '
          'FocusableActionDetector com ActivateIntent, sem depender apenas de '
          'toque ou ponteiro.',
    ),
    DocumentationWcagRule(
      criterion: '1.4.3',
      title: 'Contraste Mínimo',
      description:
          'Textos, bordas e fundos derivam de TrTheme via '
          'TrTableStyle.inherit(theme) (onSurface, onSurfaceVariant, outline, '
          'surface), acompanhando os temas claro e escuro.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrTable<Object>>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrTable<Object>>(
      type: DoAndDontType.do_,
      title: 'Dê um nome acessível à tabela com caption ou semanticLabel',
      description:
          'O caption já serve como título visível e rótulo semântico. Quando '
          'o título visível for curto demais, informe semanticLabel para '
          'complementar a descrição anunciada por leitores de tela.',
      code:
          '// Caption curto + descrição completa para leitor de tela:\n'
          'TrTable<Pedido>(\n'
          '  caption: \'Pedidos\',\n'
          '  semanticLabel: \'Pedidos recentes da filial São Paulo\',\n'
          '  columns: columns,\n'
          '  rows: pedidos,\n'
          ')',
    ),
    DocumentationDoAndDont<TrTable<Object>>(
      type: DoAndDontType.do_,
      title:
          'Use semanticLabel na coluna quando o rótulo visível for abreviado',
      description:
          'No modo cards, semanticLabel ?? label vira o rótulo do campo. '
          'Abreviaturas como "Qtd." ficam mais claras para leitores de tela '
          'quando a coluna declara semanticLabel: "Quantidade em estoque".',
      example: DocumentationExample<TrTable<Object>>(
        title: 'Coluna abreviada com rótulo semântico completo',
        description:
            'O título visível é "Qtd.", mas o campo do card anuncia '
            '"Quantidade em estoque".',
        componentBuilder: (_) => TrTable<_ItemEstoque>(
          responsive: TrTableResponsive.cards,
          columns: <TrTableColumn<_ItemEstoque>>[
            TrTableColumn(
              label: 'Produto',
              primary: true,
              cellBuilder: (_, item) => Text(item.produto),
            ),
            TrTableColumn(
              label: 'Qtd.',
              semanticLabel: 'Quantidade em estoque',
              cellBuilder: (_, item) => Text('${item.quantidade} un.'),
            ),
          ],
          rows: const <_ItemEstoque>[
            _ItemEstoque(produto: 'Mouse sem fio', quantidade: 142),
            _ItemEstoque(produto: 'Teclado mecânico 75%', quantidade: 38),
          ],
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
    DocumentationDoAndDont<TrTable<Object>>(
      type: DoAndDontType.do_,
      title: 'Expressa status com texto, não apenas cor ou ícone',
      description:
          'Use TrBadge ou texto na célula para que a informação de status '
          'continue disponível para pessoas com daltonismo ou que usam leitor '
          'de tela.',
      example: DocumentationExample<TrTable<Object>>(
        title: 'Status com rótulo textual',
        description:
            'Entregue, Em separação e Aguardando pagamento são anunciados por '
            'texto, com cor apenas como reforço visual.',
        componentBuilder: (_) => TrTable<_PedidoStatus>(
          responsive: TrTableResponsive.scroll,
          compactBreakpoint: 0,
          columns: <TrTableColumn<_PedidoStatus>>[
            TrTableColumn(
              label: 'Pedido',
              primary: true,
              flex: 2,
              minWidth: 140,
              cellBuilder: (_, pedido) => Text(pedido.id),
            ),
            TrTableColumn(
              label: 'Status',
              width: 170,
              cellBuilder: (context, pedido) {
                return switch (pedido.status) {
                  'Entregue' => TrBadge.secondary(child: Text(pedido.status)),
                  _ => TrBadge.destructive(child: Text(pedido.status)),
                };
              },
            ),
          ],
          rows: const <_PedidoStatus>[
            _PedidoStatus(id: 'PED-2026-1041', status: 'Entregue'),
            _PedidoStatus(id: 'PED-2026-1043', status: 'Aguardando pagamento'),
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
    DocumentationDoAndDont<TrTable<Object>>(
      type: DoAndDontType.dont_,
      title: 'Não indique status apenas com cor ou um ponto colorido',
      description:
          'Uma célula que só muda de cor (ou exibe um círculo) sem texto não '
          'comunica o estado para leitores de tela nem para quem não '
          'distingue cores. Sempre acompanhe com um rótulo textual.',
      example: DocumentationExample<TrTable<Object>>(
        title: 'Evite: ponto colorido sem texto',
        description:
            'A coluna Status mostra apenas um círculo colorido; o significado '
            'não existe fora da cor.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrTable<_PedidoStatus>(
            responsive: TrTableResponsive.scroll,
            compactBreakpoint: 0,
            columns: <TrTableColumn<_PedidoStatus>>[
              TrTableColumn(
                label: 'Pedido',
                primary: true,
                flex: 2,
                minWidth: 140,
                cellBuilder: (_, pedido) => Text(pedido.id),
              ),
              TrTableColumn(
                label: 'Status',
                width: 90,
                cellBuilder: (_, pedido) => Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: pedido.id.endsWith('1041')
                        ? ds.colors.success
                        : ds.colors.warning,
                  ),
                ),
              ),
            ],
            rows: const <_PedidoStatus>[
              _PedidoStatus(id: 'PED-2026-1041', status: 'Entregue'),
              _PedidoStatus(
                id: 'PED-2026-1043',
                status: 'Aguardando pagamento',
              ),
            ],
          );
        },
        contextBuilder: (context, component) {
          final ds = TrTheme.of(context);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                'Evite: cor sem texto alternativo',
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
      title: 'Não repita caption e semanticLabel com o mesmo texto',
      description:
          'Se o caption já descreve bem a tabela, deixe semanticLabel nulo. '
          'Um rótulo semântico idêntico ao título visível apenas duplica o '
          'anúncio sem agregar contexto.',
      code:
          '// Evite duplicação desnecessária:\n'
          'TrTable<Pedido>(\n'
          '  caption: \'Pedidos recentes\',\n'
          '  semanticLabel: \'Pedidos recentes\', // redundante\n'
          '  columns: columns,\n'
          '  rows: pedidos,\n'
          ')',
    ),
    DocumentationDoAndDont<TrTable<Object>>(
      type: DoAndDontType.dont_,
      title: 'Não use cores fixas de baixo contraste nas células',
      description:
          'Textos com cores hardcoded (ex.: cinza claro fixo) podem desaparecer '
          'no tema escuro. Derive as cores de TrTheme no cellBuilder ou em '
          'TrTableStyle.cellTextStyle.',
      code:
          '// Evite cor fixa fora do tema:\n'
          'TrTableColumn<Pedido>(\n'
          '  label: \'Cliente\',\n'
          '  cellBuilder: (context, pedido) => Text(\n'
          '    pedido.cliente,\n'
          '    style: const TextStyle(color: Colors.grey), // baixo contraste\n'
          '  ),\n'
          ')',
    ),
  ];

  @override
  Widget? buildDemo(BuildContext context) {
    final ds = TrTheme.of(context);
    return TrCard(
      child: Padding(
        padding: EdgeInsets.all(ds.spacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'Escala de texto ampliada (1.5x) em modo cards',
              style: ds.typography.titleSmall.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: ds.spacing.xs),
            Text(
              'Os campos do card quebram em linhas quando o texto cresce, '
              'mantendo rótulo e valor legíveis.',
              style: ds.typography.bodySmall.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
            SizedBox(height: ds.spacing.md),
            MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: const TextScaler.linear(1.5)),
              child: TrTable<_ItemEstoque>(
                caption: 'Estoque baixo',
                responsive: TrTableResponsive.cards,
                columns: <TrTableColumn<_ItemEstoque>>[
                  TrTableColumn(
                    label: 'Produto',
                    primary: true,
                    cellBuilder: (_, item) => Text(item.produto),
                  ),
                  TrTableColumn(
                    label: 'Qtd.',
                    semanticLabel: 'Quantidade em estoque',
                    cellBuilder: (_, item) => Text('${item.quantidade} un.'),
                  ),
                ],
                rows: const <_ItemEstoque>[
                  _ItemEstoque(produto: 'Teclado mecânico 75%', quantidade: 38),
                  _ItemEstoque(produto: 'Monitor 27" 4K', quantidade: 12),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ItemEstoque {
  const _ItemEstoque({required this.produto, required this.quantidade});

  final String produto;
  final int quantidade;
}

class _PedidoStatus {
  const _PedidoStatus({required this.id, required this.status});

  final String id;
  final String status;
}
