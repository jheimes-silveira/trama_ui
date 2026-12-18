import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

Widget _skeletonCardPlaceholder(BuildContext context) {
  final ds = TrTheme.of(context);
  return Container(
    padding: EdgeInsets.all(ds.spacing.md),
    decoration: BoxDecoration(
      color: ds.colors.surface,
      borderRadius: ds.borderRadius.md,
      border: Border.all(color: ds.colors.outlineVariant),
    ),
    child: Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: ds.colors.surfaceContainerHighest,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: ds.spacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Pedido #4821 — Ana Paula Silva',
                style: ds.typography.titleSmall.copyWith(
                  color: ds.colors.onSurface,
                ),
              ),
              SizedBox(height: ds.spacing.xxs),
              Text(
                'R\$ 1.240,00 • Aguardando faturamento',
                style: ds.typography.bodySmall.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

/// Aba Visão Geral da documentação de `TrSkeleton`.
final class SkeletonOverview extends ComponentOverviewTab<TrSkeleton> {
  /// Cria uma [SkeletonOverview].
  const SkeletonOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _SkeletonPlayground();

  @override
  List<DocumentationDoAndDont<TrSkeleton>> get usageDoAndDont => [
    DocumentationDoAndDont<TrSkeleton>(
      type: DoAndDontType.do_,
      title: 'Espelhe a geometria real do conteúdo que será carregado',
      description:
          'Envolver o próprio card ou layout real com dados fictícios evita '
          'saltos visuais (layout shift) quando enabled passa para false.',
      example: DocumentationExample<TrSkeleton>(
        title: 'Card de pedido em carregamento',
        description: 'Preserva avatar, título e subtítulo no mesmo espaço.',
        componentBuilder: (context) =>
            TrSkeleton(enabled: true, child: _skeletonCardPlaceholder(context)),
      ),
    ),
    DocumentationDoAndDont<TrSkeleton>(
      type: DoAndDontType.do_,
      title: 'Use TrSkeleton.sliver dentro de CustomScrollView',
      description:
          'O construtor nomeado aplica SliverIgnorePointer e SliverOpacity '
          'pulsante sem exigir conversão de sliver para box.',
      code: '''
CustomScrollView(
  slivers: [
    TrSkeleton.sliver(
      enabled: isLoading,
      child: SliverList.builder(
        itemCount: 6,
        itemBuilder: (context, index) => const OrderTilePlaceholder(),
      ),
    ),
  ],
)''',
    ),
    DocumentationDoAndDont<TrSkeleton>(
      type: DoAndDontType.do_,
      title: 'Desative enabled assim que os dados chegarem',
      description:
          'Quando enabled é false, TrSkeleton retorna child diretamente sem '
          'ShaderMask, animação ou sobrecarga de pintura.',
      example: DocumentationExample<TrSkeleton>(
        title: 'Conteúdo carregado (enabled: false)',
        description: 'Renderiza o widget real sem custo adicional.',
        componentBuilder: (context) => TrSkeleton(
          enabled: false,
          child: _skeletonCardPlaceholder(context),
        ),
      ),
    ),
    DocumentationDoAndDont<TrSkeleton>(
      type: DoAndDontType.dont_,
      title: 'Não use TrSkeleton para ações curtas de botão ou upload',
      description:
          'Para feedback de submissão ou envio com percentual, prefira '
          'TrProgress (linear ou circular).',
      code: '''
// Para progresso de upload, prefira TrProgress:
const TrProgress.linear(value: 0.45, semanticsLabel: 'Enviando arquivo')''',
    ),
    DocumentationDoAndDont<TrSkeleton>(
      type: DoAndDontType.dont_,
      title: 'Não envolva a página inteira em um único TrSkeleton gigante',
      description:
          'Aplique skeleton apenas às regiões que dependem da requisição, '
          'mantendo cabeçalhos, navegação e filtros estáticos visíveis.',
      code: '''
// Evite: TrSkeleton(child: Scaffold(...))
// Prefira envolver apenas a lista ou os cards de métricas.''',
    ),
    DocumentationDoAndDont<TrSkeleton>(
      type: DoAndDontType.dont_,
      title: 'Não use TrSkeleton (box) diretamente dentro de slivers',
      description:
          'Dentro de CustomScrollView, utilize sempre TrSkeleton.sliver para '
          'evitar erros de protocolo RenderSliver/RenderBox.',
      code: '''
// Incorreto dentro de CustomScrollView.slivers:
TrSkeleton(child: SliverList(...)) // use TrSkeleton.sliver!''',
    ),
  ];

  @override
  List<DocumentationExample<TrSkeleton>> get realExamples => [
    DocumentationExample<TrSkeleton>(
      title: 'Listagem de Pedidos — Carregamento inicial',
      description: 'Card de pedido com shimmer enquanto a API responde.',
      componentBuilder: (context) =>
          TrSkeleton(enabled: true, child: _skeletonCardPlaceholder(context)),
    ),
    DocumentationExample<TrSkeleton>(
      title: 'KPI de Dashboard — Card de Métrica',
      description: 'Placeholder estruturado para cartão de faturamento.',
      componentBuilder: (context) {
        final ds = TrTheme.of(context);
        return TrSkeleton(
          enabled: true,
          child: Container(
            padding: EdgeInsets.all(ds.spacing.md),
            decoration: BoxDecoration(
              color: ds.colors.surface,
              borderRadius: ds.borderRadius.md,
              border: Border.all(color: ds.colors.outlineVariant),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Faturamento do mês',
                  style: ds.typography.labelMedium.copyWith(
                    color: ds.colors.onSurfaceVariant,
                  ),
                ),
                SizedBox(height: ds.spacing.xs),
                Text(
                  'R\$ 128.450,00',
                  style: ds.typography.headlineSmall.copyWith(
                    color: ds.colors.onSurface,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ),
    DocumentationExample<TrSkeleton>(
      title: 'Perfil do Cliente — Transição concluída',
      description: 'Mesmo card com enabled: false exibindo dados reais.',
      componentBuilder: (context) =>
          TrSkeleton(enabled: false, child: _skeletonCardPlaceholder(context)),
    ),
  ];
}

class _SkeletonPlayground extends StatefulWidget {
  const _SkeletonPlayground();

  @override
  State<_SkeletonPlayground> createState() => _SkeletonPlaygroundState();
}

class _SkeletonPlaygroundState extends State<_SkeletonPlayground> {
  bool _enabled = true;
  int _durationMs = 1400;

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
            FilterChip(
              label: const Text('Carregando (enabled)'),
              selected: _enabled,
              onSelected: (value) => setState(() => _enabled = value),
            ),
            ChoiceChip(
              label: const Text('1400ms (padrão)'),
              selected: _durationMs == 1400,
              onSelected: (_) => setState(() => _durationMs = 1400),
            ),
            ChoiceChip(
              label: const Text('900ms (rápido)'),
              selected: _durationMs == 900,
              onSelected: (_) => setState(() => _durationMs = 900),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.md),
        TrSkeleton(
          enabled: _enabled,
          duration: Duration(milliseconds: _durationMs),
          child: _skeletonCardPlaceholder(context),
        ),
      ],
    );
  }
}
