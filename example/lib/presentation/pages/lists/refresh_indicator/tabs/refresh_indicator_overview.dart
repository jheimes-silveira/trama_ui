import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

Widget _sampleList(BuildContext context, List<String> rows) {
  final ds = TrTheme.of(context);
  return ListView.separated(
    physics: const AlwaysScrollableScrollPhysics(),
    padding: EdgeInsets.all(ds.spacing.sm),
    itemCount: rows.length,
    separatorBuilder: (_, _) => SizedBox(height: ds.spacing.xs),
    itemBuilder: (context, index) {
      return TrCard(
        padding: EdgeInsets.all(ds.spacing.sm),
        child: Text(
          rows[index],
          style: ds.typography.bodyMedium.copyWith(color: ds.colors.onSurface),
        ),
      );
    },
  );
}

/// Aba Visão Geral da documentação de `TrRefreshIndicator`.
final class RefreshIndicatorOverview
    extends ComponentOverviewTab<TrRefreshIndicator> {
  /// Cria uma [RefreshIndicatorOverview].
  const RefreshIndicatorOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) =>
      const _RefreshIndicatorPlayground();

  @override
  List<DocumentationDoAndDont<TrRefreshIndicator>> get usageDoAndDont => [
    DocumentationDoAndDont<TrRefreshIndicator>(
      type: DoAndDontType.do_,
      title: 'Use AlwaysScrollableScrollPhysics em listas curtas',
      description:
          'Garante que o gesto de puxar para atualizar funcione mesmo quando '
          'os itens ainda não preenchem toda a altura da tela.',
      example: DocumentationExample<TrRefreshIndicator>(
        title: 'Lista curta sempre rolável',
        description:
            'Puxe para baixo sobre os pedidos para simular atualização.',
        componentBuilder: (context) => TrRefreshIndicator(
          onRefresh: () async =>
              Future<void>.delayed(const Duration(milliseconds: 600)),
          child: _sampleList(context, const [
            'Pedido #4821 — Em transporte',
            'Pedido #4819 — Entregue',
          ]),
        ),
        contextBuilder: (context, component) =>
            SizedBox(height: 150, child: component),
      ),
    ),
    DocumentationDoAndDont<TrRefreshIndicator>(
      type: DoAndDontType.do_,
      title:
          'Ajuste edgeOffset quando houver cabeçalho flutuante ou SliverAppBar',
      description:
          'Define a distância inicial a partir do topo para que o indicador '
          'apareça abaixo da barra superior, sem ficar encoberto.',
      code: '''
TrRefreshIndicator(
  edgeOffset: 56,
  displacement: 40,
  onRefresh: () => controller.reload(),
  child: CustomScrollView(slivers: slivers),
)''',
    ),
    DocumentationDoAndDont<TrRefreshIndicator>(
      type: DoAndDontType.do_,
      title: 'Retorne o Future real da requisição em onRefresh',
      description:
          'O spinner permanece visível enquanto o Future não completa, dando '
          'feedback fiel de carregamento ao usuário.',
      code: '''
TrRefreshIndicator(
  onRefresh: () async {
    await repository.fetchOrders();
  },
  child: ordersListView,
)''',
    ),
    DocumentationDoAndDont<TrRefreshIndicator>(
      type: DoAndDontType.dont_,
      title: 'Não envolva widgets não-roláveis diretamente em child',
      description:
          'RefreshIndicator depende de ScrollNotification. Sem um Scrollable '
          '(ListView, GridView, CustomScrollView ou SingleChildScrollView), '
          'o gesto nunca será disparado.',
      code: '''
// Incorreto: Column não emite ScrollNotification
TrRefreshIndicator(
  onRefresh: reload,
  child: Column(children: items),
)''',
    ),
    DocumentationDoAndDont<TrRefreshIndicator>(
      type: DoAndDontType.dont_,
      title: 'Não use para ações destrutivas ou envio de formulários',
      description:
          'Pull-to-refresh é um gesto de leitura/sincronização idempotente. '
          'Nunca dispare criação de pedidos ou exclusões a partir de onRefresh.',
      code: '''
// Mantenha onRefresh restrito a recarregar dados da tela.''',
    ),
    DocumentationDoAndDont<TrRefreshIndicator>(
      type: DoAndDontType.dont_,
      title: 'Não resolva onRefresh antes da conclusão real dos dados',
      description:
          'Fechar o indicador instantaneamente enquanto a rede ainda busca '
          'dados gera sensação de travamento ou lista desatualizada.',
      code: '''
// Evite disparar async sem await:
onRefresh: () async {
  await fetchFeed(); // aguarde a conclusão real
}''',
    ),
  ];

  @override
  List<DocumentationExample<TrRefreshIndicator>> get realExamples => [
    DocumentationExample<TrRefreshIndicator>(
      title: 'Feed de pedidos recentes',
      description: 'Lista padrão com pull-to-refresh na borda superior.',
      componentBuilder: (context) => TrRefreshIndicator(
        onRefresh: () async =>
            Future<void>.delayed(const Duration(milliseconds: 500)),
        child: _sampleList(context, const [
          'Pedido #9021 • Confirmado',
          'Pedido #9018 • Em separação',
          'Pedido #9012 • Entregue',
        ]),
      ),
      contextBuilder: (context, component) =>
          SizedBox(height: 160, child: component),
    ),
    DocumentationExample<TrRefreshIndicator>(
      title: 'Extrato financeiro com edgeOffset',
      description: 'Deslocamento superior para conviver com barra de filtros.',
      componentBuilder: (context) => TrRefreshIndicator(
        edgeOffset: 12,
        displacement: 32,
        onRefresh: () async =>
            Future<void>.delayed(const Duration(milliseconds: 500)),
        child: _sampleList(context, const [
          'Pix recebido • +R\$ 350,00',
          'Assinatura Trama+ • -R\$ 29,90',
        ]),
      ),
      contextBuilder: (context, component) =>
          SizedBox(height: 150, child: component),
    ),
    DocumentationExample<TrRefreshIndicator>(
      title: 'Caixa de notificações (triggerMode.anywhere)',
      description: 'Permite puxar para atualizar a partir de qualquer ponto.',
      componentBuilder: (context) => TrRefreshIndicator(
        triggerMode: RefreshIndicatorTriggerMode.anywhere,
        onRefresh: () async =>
            Future<void>.delayed(const Duration(milliseconds: 500)),
        child: _sampleList(context, const [
          'Seu pedido saiu para entrega',
          'Cupom de 15% disponível até 23h59',
        ]),
      ),
      contextBuilder: (context, component) =>
          SizedBox(height: 150, child: component),
    ),
  ];
}

class _RefreshIndicatorPlayground extends StatefulWidget {
  const _RefreshIndicatorPlayground();

  @override
  State<_RefreshIndicatorPlayground> createState() =>
      _RefreshIndicatorPlaygroundState();
}

class _RefreshIndicatorPlaygroundState
    extends State<_RefreshIndicatorPlayground> {
  int _refreshCount = 0;

  Future<void> _handleRefresh() async {
    await Future<void>.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    setState(() => _refreshCount++);
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Atualizações realizadas: $_refreshCount (puxe a lista abaixo)',
          style: ds.typography.labelMedium.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
        SizedBox(height: ds.spacing.sm),
        Container(
          height: 170,
          decoration: BoxDecoration(
            border: Border.all(color: ds.colors.outlineVariant),
            borderRadius: ds.borderRadius.md,
          ),
          clipBehavior: Clip.antiAlias,
          child: TrRefreshIndicator(
            onRefresh: _handleRefresh,
            child: _sampleList(context, [
              'Sincronização #${_refreshCount + 1} — Pedidos',
              'Sincronização #${_refreshCount + 1} — Entregas',
              'Sincronização #${_refreshCount + 1} — Mensagens',
            ]),
          ),
        ),
      ],
    );
  }
}
