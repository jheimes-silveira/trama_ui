// ignore_for_file: deprecated_member_use

import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

List<TrSelectionItem<String>> _periodItems() => [
  TrSelectionItem<String>(value: '7d', label: '7 dias'),
  TrSelectionItem<String>(value: '30d', label: '30 dias'),
  TrSelectionItem<String>(value: '90d', label: '90 dias'),
];

List<TrSelectionItem<String>> _billingItems() => [
  TrSelectionItem<String>(value: 'monthly', label: 'Mensal'),
  TrSelectionItem<String>(value: 'yearly', label: 'Anual'),
];

List<TrSelectionItem<String>> _deliveryItems() => [
  TrSelectionItem<String>(value: 'delivery', label: 'Entrega'),
  TrSelectionItem<String>(value: 'pickup', label: 'Retirada'),
];

/// Aba Visão Geral da documentação de `TrSelectionGroup`.
final class SelectionGroupOverview
    extends ComponentOverviewTab<TrSelectionGroup<String>> {
  /// Cria uma [SelectionGroupOverview].
  const SelectionGroupOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) =>
      const _SelectionGroupPlayground();

  @override
  List<DocumentationDoAndDont<TrSelectionGroup<String>>> get usageDoAndDont => [
    DocumentationDoAndDont<TrSelectionGroup<String>>(
      type: DoAndDontType.do_,
      title: 'Use para 2 a 4 opções curtas e mutuamente exclusivas',
      description:
          'Cada item ocupa Expanded em uma única Row. Rótulos breves (1 a 2 '
          'palavras) mantêm alinhamento limpo em telas móveis.',
      example: DocumentationExample<TrSelectionGroup<String>>(
        title: 'Alternância de período',
        description: 'Três opções curtas distribuídas igualmente.',
        componentBuilder: (_) => TrSelectionGroup<String>(
          items: _periodItems(),
          selectedValue: '30d',
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationDoAndDont<TrSelectionGroup<String>>(
      type: DoAndDontType.do_,
      title: 'Pré-selecione um valor padrão quando houver estado inicial óbvio',
      description:
          'Informar selectedValue evita ambiguidade e mostra imediatamente '
          'qual filtro ou modo está ativo na tela.',
      example: DocumentationExample<TrSelectionGroup<String>>(
        title: 'Plano com padrão ativo',
        description: 'Ciclo mensal selecionado inicialmente.',
        componentBuilder: (_) => TrSelectionGroup<String>(
          items: _billingItems(),
          selectedValue: 'monthly',
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationDoAndDont<TrSelectionGroup<String>>(
      type: DoAndDontType.do_,
      title: 'Avalie migrar para TrSelectGroup em novos fluxos',
      description:
          'TrSelectionGroup está marcado como @Deprecated. Para novas telas, '
          'prefira TrSelectGroup com suporte completo a acessibilidade e tema.',
      code: '''
// Em novos formulários, prefira TrSelectGroup:
// TrSelectGroup<String>(...)''',
    ),
    DocumentationDoAndDont<TrSelectionGroup<String>>(
      type: DoAndDontType.dont_,
      title: 'Não adicione 5 ou mais opções na mesma linha',
      description:
          'Como todos os itens dividem a largura igualmente via Expanded, '
          'muitos itens comprimem os rótulos e quebram o layout.',
      code: '''
// Evite excesso de itens no controle segmentado:
TrSelectionGroup<String>(
  items: [
    TrSelectionItem(value: '1', label: 'Segunda'),
    TrSelectionItem(value: '2', label: 'Terça'),
    TrSelectionItem(value: '3', label: 'Quarta'),
    TrSelectionItem(value: '4', label: 'Quinta'),
    TrSelectionItem(value: '5', label: 'Sexta'),
  ],
  onChanged: (_) {},
)''',
    ),
    DocumentationDoAndDont<TrSelectionGroup<String>>(
      type: DoAndDontType.dont_,
      title: 'Não use rótulos longos que precisem quebrar linha',
      description:
          'Textos extensos em segmentos estreitos causam quebra desigual entre '
          'botões vizinhos. Prefira TrSelect ou TrRadio para descrições longas.',
      code: '''
// Evite rótulos longos:
TrSelectionItem(
  value: 'express',
  label: 'Entrega expressa no mesmo dia útil',
)''',
    ),
    DocumentationDoAndDont<TrSelectionGroup<String>>(
      type: DoAndDontType.dont_,
      title: 'Não use para navegação entre páginas independentes',
      description:
          'O componente alterna um valor de estado/filtro no mesmo contexto. '
          'Para navegação entre abas de conteúdo, utilize TrTabs.',
      code: '''
// Para alternar seções completas da tela, use TrTabs.''',
    ),
  ];

  @override
  List<DocumentationExample<TrSelectionGroup<String>>> get realExamples => [
    DocumentationExample<TrSelectionGroup<String>>(
      title: 'Dashboard Financeiro — Janela de Período',
      description:
          'Alterna o intervalo de métricas exibido no painel entre 7, 30 e '
          '90 dias.',
      componentBuilder: (_) => TrSelectionGroup<String>(
        items: _periodItems(),
        selectedValue: '30d',
        onChanged: (_) {},
      ),
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Receita líquida',
                    style: ds.typography.titleSmall.copyWith(
                      color: ds.colors.onSurface,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(
                  'R\$ 48.290,00',
                  style: ds.typography.titleSmall.copyWith(
                    color: ds.colors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            SizedBox(height: ds.spacing.sm),
            component,
          ],
        );
      },
    ),
    DocumentationExample<TrSelectionGroup<String>>(
      title: 'Assinatura — Ciclo de Cobrança',
      description:
          'Alternância entre cobrança mensal e anual na tela de planos.',
      componentBuilder: (_) => TrSelectionGroup<String>(
        items: _billingItems(),
        selectedValue: 'yearly',
        onChanged: (_) {},
      ),
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Frequência de pagamento',
              style: ds.typography.titleSmall.copyWith(
                color: ds.colors.onSurface,
              ),
            ),
            SizedBox(height: ds.spacing.xxs),
            Text(
              'Economize 20% no plano anual',
              style: ds.typography.bodySmall.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
            SizedBox(height: ds.spacing.sm),
            component,
          ],
        );
      },
    ),
    DocumentationExample<TrSelectionGroup<String>>(
      title: 'Checkout — Modalidade de Recebimento',
      description:
          'Escolha rápida entre entrega no endereço ou retirada na loja.',
      componentBuilder: (_) => TrSelectionGroup<String>(
        items: _deliveryItems(),
        selectedValue: 'delivery',
        onChanged: (_) {},
      ),
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Como deseja receber seu pedido?',
              style: ds.typography.titleSmall.copyWith(
                color: ds.colors.onSurface,
              ),
            ),
            SizedBox(height: ds.spacing.sm),
            component,
          ],
        );
      },
    ),
  ];
}

class _SelectionGroupPlayground extends StatefulWidget {
  const _SelectionGroupPlayground();

  @override
  State<_SelectionGroupPlayground> createState() =>
      _SelectionGroupPlaygroundState();
}

class _SelectionGroupPlaygroundState extends State<_SelectionGroupPlayground> {
  String? _selected = '30d';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TrSelectionGroup<String>(
          items: _periodItems(),
          selectedValue: _selected,
          onChanged: (value) => setState(() => _selected = value),
        ),
        SizedBox(height: ds.spacing.sm),
        Text(
          'Selecionado: ${_selected ?? 'nenhum'}',
          style: ds.typography.bodySmall.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
