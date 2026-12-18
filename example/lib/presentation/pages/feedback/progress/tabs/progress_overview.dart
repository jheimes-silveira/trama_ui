import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Visão Geral da documentação de `TrProgress`.
final class ProgressOverview extends ComponentOverviewTab<TrProgress> {
  /// Cria uma [ProgressOverview].
  const ProgressOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _ProgressPlayground();

  @override
  List<DocumentationDoAndDont<TrProgress>> get usageDoAndDont => [
    DocumentationDoAndDont<TrProgress>(
      type: DoAndDontType.do_,
      title: 'Use modo determinado quando souber a porcentagem real',
      description:
          'Passar value entre 0.0 e 1.0 reduz a ansiedade do usuário em '
          'uploads, importações e fluxos com etapas conhecidas.',
      example: DocumentationExample<TrProgress>(
        title: 'Progresso determinado (65%)',
        description: 'Barra linear exibindo avanço real da importação.',
        componentBuilder: (_) => const TrProgress.linear(
          value: 0.65,
          semanticsLabel: 'Importação de catálogo',
        ),
      ),
    ),
    DocumentationDoAndDont<TrProgress>(
      type: DoAndDontType.do_,
      title: 'Use modo indeterminado apenas quando o tempo for desconhecido',
      description:
          'Deixe value como null em consultas rápidas ou operações de backend '
          'sem previsão de etapas.',
      example: DocumentationExample<TrProgress>(
        title: 'Carregamento indeterminado',
        description: 'Anel circular enquanto aguarda resposta do servidor.',
        componentBuilder: (_) => const TrProgress.circular(
          size: 28,
          semanticsLabel: 'Consultando disponibilidade',
        ),
      ),
    ),
    DocumentationDoAndDont<TrProgress>(
      type: DoAndDontType.do_,
      title: 'Prefira TrProgress.linear em cabeçalhos e cards de progresso',
      description:
          'A barra horizontal comunica melhor o progresso contínuo em etapas '
          'de formulário, cotas de armazenamento e envio de arquivos.',
      code: '''
const TrProgress.linear(
  value: 0.78,
  semanticsLabel: 'Uso de armazenamento',
)''',
    ),
    DocumentationDoAndDont<TrProgress>(
      type: DoAndDontType.dont_,
      title: 'Não use TrProgress para simular carregamento de layout completo',
      description:
          'Para telas com lista ou cards carregando, prefira TrSkeleton para '
          'preservar a estrutura visual e evitar saltos de layout.',
      code: '''
// Para listas em carregamento, prefira TrSkeleton em vez de vários spinners:
TrSkeleton(enabled: isLoading, child: OrderListTile(order: order))''',
    ),
    DocumentationDoAndDont<TrProgress>(
      type: DoAndDontType.dont_,
      title: 'Não passe size ou strokeWidth menores ou iguais a zero',
      description:
          'TrProgress valida com assert que size e strokeWidth devem ser '
          'estritamente positivos quando fornecidos.',
      code: '''
// Incorreto: dispara assert
TrProgress.circular(size: 0, strokeWidth: -1)''',
    ),
    DocumentationDoAndDont<TrProgress>(
      type: DoAndDontType.dont_,
      title: 'Não exiba progresso determinado sem contexto textual por perto',
      description:
          'Acompanhe a barra com um rótulo e o percentual ou etapa atual '
          'para deixar claro o que está em andamento.',
      example: DocumentationExample<TrProgress>(
        title: 'Barra isolada sem contexto',
        description:
            'Sem texto adjacente, o usuário não sabe o que está avançando.',
        componentBuilder: (_) => const TrProgress.linear(value: 0.4),
      ),
    ),
  ];

  @override
  List<DocumentationExample<TrProgress>> get realExamples => [
    DocumentationExample<TrProgress>(
      title: 'Upload de Certificado A1 — 72%',
      description: 'Barra linear acompanhada de rótulo e percentual.',
      componentBuilder: (_) => const TrProgress.linear(
        value: 0.72,
        semanticsLabel: 'Enviando certificado digital',
      ),
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Enviando certificado_2026.pfx',
                  style: ds.typography.labelLarge.copyWith(
                    color: ds.colors.onSurface,
                  ),
                ),
                Text(
                  '72%',
                  style: ds.typography.labelMedium.copyWith(
                    color: ds.colors.primary,
                  ),
                ),
              ],
            ),
            SizedBox(height: ds.spacing.xs),
            component,
          ],
        );
      },
    ),
    DocumentationExample<TrProgress>(
      title: 'Sincronização em Segundo Plano',
      description: 'Indicador circular compacto ao lado de status.',
      componentBuilder: (_) => const TrProgress.circular(
        size: 20,
        strokeWidth: 2.5,
        semanticsLabel: 'Sincronizando pedidos',
      ),
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            component,
            SizedBox(width: ds.spacing.sm),
            Text(
              'Sincronizando pedidos com o ERP...',
              style: ds.typography.bodyMedium.copyWith(
                color: ds.colors.onSurface,
              ),
            ),
          ],
        );
      },
    ),
    DocumentationExample<TrProgress>(
      title: 'Meta Mensal de Faturamento — 85%',
      description: 'Indicador circular determinado com tamanho ampliado.',
      componentBuilder: (_) => const TrProgress.circular(
        value: 0.85,
        size: 48,
        strokeWidth: 5,
        semanticsLabel: 'Meta mensal atingida em 85%',
      ),
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            component,
            SizedBox(width: ds.spacing.md),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '85% da meta mensal',
                  style: ds.typography.titleSmall.copyWith(
                    color: ds.colors.onSurface,
                  ),
                ),
                Text(
                  'R\$ 42.500 de R\$ 50.000',
                  style: ds.typography.bodySmall.copyWith(
                    color: ds.colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ],
        );
      },
    ),
  ];
}

class _ProgressPlayground extends StatefulWidget {
  const _ProgressPlayground();

  @override
  State<_ProgressPlayground> createState() => _ProgressPlaygroundState();
}

class _ProgressPlaygroundState extends State<_ProgressPlayground> {
  TrProgressVariant _variant = TrProgressVariant.linear;
  bool _indeterminate = false;
  double _value = 0.6;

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
            ChoiceChip(
              label: const Text('Linear'),
              selected: _variant == TrProgressVariant.linear,
              onSelected: (_) =>
                  setState(() => _variant = TrProgressVariant.linear),
            ),
            ChoiceChip(
              label: const Text('Circular'),
              selected: _variant == TrProgressVariant.circular,
              onSelected: (_) =>
                  setState(() => _variant = TrProgressVariant.circular),
            ),
            FilterChip(
              label: const Text('Indeterminado'),
              selected: _indeterminate,
              onSelected: (v) => setState(() => _indeterminate = v),
            ),
          ],
        ),
        if (!_indeterminate) ...[
          SizedBox(height: ds.spacing.sm),
          Row(
            children: [
              Text(
                '${(_value * 100).round()}%',
                style: ds.typography.labelLarge.copyWith(
                  color: ds.colors.onSurface,
                ),
              ),
              Expanded(
                child: Slider(
                  value: _value,
                  onChanged: (v) => setState(() => _value = v),
                ),
              ),
            ],
          ),
        ],
        SizedBox(height: ds.spacing.md),
        if (_variant == TrProgressVariant.linear)
          TrProgress.linear(
            value: _indeterminate ? null : _value,
            semanticsLabel: 'Progresso da demonstração',
          )
        else
          TrProgress.circular(
            value: _indeterminate ? null : _value,
            size: 40,
            strokeWidth: 4,
            semanticsLabel: 'Progresso circular da demonstração',
          ),
      ],
    );
  }
}
