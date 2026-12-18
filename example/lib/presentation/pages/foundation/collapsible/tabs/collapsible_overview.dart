import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

Widget _collapsibleContentBox(
  BuildContext context, {
  required String title,
  required String body,
}) {
  final ds = TrTheme.of(context);
  return Container(
    width: double.infinity,
    padding: EdgeInsets.all(ds.spacing.sm),
    decoration: BoxDecoration(
      color: ds.colors.surface,
      borderRadius: ds.borderRadius.sm,
      border: Border.all(color: ds.colors.outlineVariant),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          style: ds.typography.labelLarge.copyWith(color: ds.colors.onSurface),
        ),
        SizedBox(height: ds.spacing.xxs),
        Text(
          body,
          style: ds.typography.bodySmall.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
      ],
    ),
  );
}

/// Aba Visão Geral da documentação de `TrCollapsible`.
final class CollapsibleOverview extends ComponentOverviewTab<TrCollapsible> {
  /// Cria uma [CollapsibleOverview].
  const CollapsibleOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) =>
      const _CollapsiblePlayground();

  @override
  List<DocumentationDoAndDont<TrCollapsible>> get usageDoAndDont => [
    DocumentationDoAndDont<TrCollapsible>(
      type: DoAndDontType.do_,
      title: 'Use value entre 0.0 e 1.0 para controlar a abertura',
      description:
          'Permite transições binárias (0.0/1.0) ou parciais (ex.: 0.5) '
          'sincronizadas com gestos ou controllers.',
      example: DocumentationExample<TrCollapsible>(
        title: 'Painel expandido (value: 1.0)',
        description: 'Conteúdo integralmente visível sem overflow.',
        componentBuilder: (context) => TrCollapsible(
          value: 1.0,
          child: _collapsibleContentBox(
            context,
            title: 'Detalhes do pedido #4821',
            body: 'Entrega prevista para sexta-feira, 14h.',
          ),
        ),
      ),
    ),
    DocumentationDoAndDont<TrCollapsible>(
      type: DoAndDontType.do_,
      title: 'Defina axis: Axis.horizontal para painéis laterais',
      description:
          'Permite revelar ou ocultar sidebars e filtros laterais animando '
          'o widthFactor em vez da altura.',
      example: DocumentationExample<TrCollapsible>(
        title: 'Expansão horizontal',
        description: 'Barra lateral revelada horizontalmente.',
        componentBuilder: (context) => TrCollapsible(
          value: 1.0,
          axis: Axis.horizontal,
          child: SizedBox(
            width: 180,
            child: _collapsibleContentBox(
              context,
              title: 'Filtros',
              body: 'Status: Ativo',
            ),
          ),
        ),
      ),
    ),
    DocumentationDoAndDont<TrCollapsible>(
      type: DoAndDontType.do_,
      title: 'Personalize curva e duração via TrCollapsibleStyle',
      description:
          'Use TrCollapsibleStyle para ajustar duration e curve quando o '
          'fluxo exigir resposta mais rápida ou mais suave.',
      code: '''
TrCollapsible(
  value: isExpanded ? 1.0 : 0.0,
  style: const TrCollapsibleStyle(
    duration: Duration(milliseconds: 250),
    curve: Curves.easeOutCubic,
  ),
  child: const DetailsPanel(),
)''',
    ),
    DocumentationDoAndDont<TrCollapsible>(
      type: DoAndDontType.dont_,
      title: 'Não passe value fora do intervalo 0.0..1.0',
      description:
          'O construtor valida value >= 0.0 && value <= 1.0 com assert. '
          'Sempre faça clamp quando derivar o valor de um gesto.',
      code: '''
// Incorreto: dispara assert
TrCollapsible(
  value: 1.5,
  child: const Text('Conteúdo'),
)''',
    ),
    DocumentationDoAndDont<TrCollapsible>(
      type: DoAndDontType.dont_,
      title: 'Não use TrCollapsible para alternar telas inteiras',
      description:
          'Para troca de rotas ou abas completas, use navegação ou '
          'AnimatedSwitcher em vez de recortar uma árvore inteira.',
      code: '''
// Prefira TrTabs ou roteamento para conteúdo de página inteira.
// TrCollapsible é ideal para seções, accordions e detalhes auxiliares.''',
    ),
    DocumentationDoAndDont<TrCollapsible>(
      type: DoAndDontType.dont_,
      title: 'Não deixe o gatilho sem indicação visual de estado',
      description:
          'Combine sempre TrCollapsible com um cabeçalho ou botão que '
          'indique claramente se a seção está recolhida ou expandida.',
      code: '''
// Combine um botão de alternância com o TrCollapsible:
TrButton(
  onPressed: () => setState(() => expanded = !expanded),
  child: Text(expanded ? 'Ocultar detalhes' : 'Ver detalhes'),
)''',
    ),
  ];

  @override
  List<DocumentationExample<TrCollapsible>> get realExamples => [
    DocumentationExample<TrCollapsible>(
      title: 'Resumo de Fatura — Seção Expansível',
      description:
          'Revela itens detalhados de cobrança sob demanda em uma tela de '
          'faturamento.',
      componentBuilder: (context) => TrCollapsible(
        value: 1.0,
        child: _collapsibleContentBox(
          context,
          title: 'Detalhamento da Fatura #1092',
          body: 'Plano Pro (R\$ 189,00) + 2 assentos extras (R\$ 58,00).',
        ),
      ),
    ),
    DocumentationExample<TrCollapsible>(
      title: 'Filtros Avançados — Recolhimento Lateral',
      description:
          'Painel de filtros que se expande horizontalmente ao lado de uma '
          'tabela de pedidos.',
      componentBuilder: (context) => TrCollapsible(
        value: 1.0,
        axis: Axis.horizontal,
        child: SizedBox(
          width: 220,
          child: _collapsibleContentBox(
            context,
            title: 'Filtros do Relatório',
            body: 'Período: últimos 30 dias • Região: Sudeste',
          ),
        ),
      ),
    ),
    DocumentationExample<TrCollapsible>(
      title: 'Notas Técnicas — Abertura Parcial',
      description:
          'Uso de alinhamento topCenter para revelar gradualmente notas de '
          'versão sem deslocar o cabeçalho.',
      componentBuilder: (context) => TrCollapsible(
        value: 1.0,
        alignment: AlignmentDirectional.topCenter,
        child: _collapsibleContentBox(
          context,
          title: 'Release v2.4.0',
          body: 'Suporte a temas white-label e melhorias de foco por teclado.',
        ),
      ),
    ),
  ];
}

class _CollapsiblePlayground extends StatefulWidget {
  const _CollapsiblePlayground();

  @override
  State<_CollapsiblePlayground> createState() => _CollapsiblePlaygroundState();
}

class _CollapsiblePlaygroundState extends State<_CollapsiblePlayground> {
  bool _expanded = true;
  Axis _axis = Axis.vertical;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: ds.spacing.xs,
          runSpacing: ds.spacing.xs,
          children: [
            TrButton(
              onPressed: () => setState(() => _expanded = !_expanded),
              child: Text(_expanded ? 'Recolher (0.0)' : 'Expandir (1.0)'),
            ),
            ChoiceChip(
              label: const Text('Vertical'),
              selected: _axis == Axis.vertical,
              onSelected: (_) => setState(() => _axis = Axis.vertical),
            ),
            ChoiceChip(
              label: const Text('Horizontal'),
              selected: _axis == Axis.horizontal,
              onSelected: (_) => setState(() => _axis = Axis.horizontal),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.md),
        TrCollapsible(
          value: _expanded ? 1.0 : 0.0,
          axis: _axis,
          child: SizedBox(
            width: _axis == Axis.horizontal ? 240 : double.infinity,
            child: _collapsibleContentBox(
              context,
              title: 'Seção controlada por TrCollapsible',
              body:
                  'Anima suavemente entre 0.0 e 1.0 sem overflow e exclui '
                  'foco/semântica quando recolhido.',
            ),
          ),
        ),
      ],
    );
  }
}
