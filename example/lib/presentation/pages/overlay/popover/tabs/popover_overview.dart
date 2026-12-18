import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Visão Geral da documentação de `TrPopover`.
final class PopoverOverview extends ComponentOverviewTab<TrPopover> {
  /// Cria uma [PopoverOverview].
  const PopoverOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _PopoverPlayground();

  @override
  List<DocumentationDoAndDont<TrPopover>> get usageDoAndDont => [
    DocumentationDoAndDont<TrPopover>(
      type: DoAndDontType.do_,
      title: 'Use builder para receber o TrPopoverController sem estado extra',
      description:
          'O callback builder expõe diretamente controller.toggle(), '
          'simplificando gatilhos de abertura e fechamento.',
      example: DocumentationExample<TrPopover>(
        title: 'Gatilho com builder integrado',
        description: 'Clique no botão para abrir ou fechar o popover.',
        componentBuilder: (context) => TrPopover(
          popoverBuilder: (ctx, ctrl) => Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Filtro rápido de status'),
              const SizedBox(height: 8),
              TrButton(
                variant: TrButtonVariant.outline,
                onPressed: ctrl.hide,
                child: const Text('Aplicar'),
              ),
            ],
          ),
          builder: (ctx, ctrl, child) => TrButton(
            variant: TrButtonVariant.outline,
            onPressed: ctrl.toggle,
            child: const Text('Filtrar status'),
          ),
        ),
        contextBuilder: (context, component) => component,
      ),
    ),
    DocumentationDoAndDont<TrPopover>(
      type: DoAndDontType.do_,
      title: 'Mantenha o conteúdo conciso e focado em uma tarefa auxiliar',
      description:
          'Popovers funcionam melhor para filtros rápidos, cartões de resumo '
          'e seletores curtos ancorados ao elemento de origem.',
      code: '''
TrPopover(
  popoverBuilder: (ctx, ctrl) => QuickFilterForm(onApply: ctrl.hide),
  builder: (ctx, ctrl, _) => TrButton(variant: TrButtonVariant.outline, 
    onPressed: ctrl.toggle,
    child: const Text('Filtros'),
  ),
)''',
    ),
    DocumentationDoAndDont<TrPopover>(
      type: DoAndDontType.do_,
      title: 'Use targetAnchor e followerAnchor alinhados à direção de leitura',
      description:
          'Prefira AlignmentDirectional (bottomStart/topStart) para suportar '
          'automaticamente layouts LTR e RTL.',
      code: '''
TrPopover(
  targetAnchor: AlignmentDirectional.bottomStart,
  followerAnchor: AlignmentDirectional.topStart,
  popoverBuilder: _buildContent,
  builder: _buildTrigger,
)''',
    ),
    DocumentationDoAndDont<TrPopover>(
      type: DoAndDontType.dont_,
      title: 'Não omita tanto builder quanto child',
      description: 'TrPopover exige ao menos builder ou child como alvo de ancoragem (assert).',
      code: '''
// Incorreto: dispara assert
TrPopover(popoverBuilder: (ctx, ctrl) => const Text('Conteúdo'))''',
    ),
    DocumentationDoAndDont<TrPopover>(
      type: DoAndDontType.dont_,
      title: 'Não use TrPopover para dicas curtas de hover (prefira TrTooltip)',
      description:
          'Para textos breves exibidos ao passar o mouse ou focar, TrTooltip '
          'já implementa atraso de espera e semântica de tooltip.',
      code: '''
// Para dicas curtas, prefira TrTooltip.''',
    ),
    DocumentationDoAndDont<TrPopover>(
      type: DoAndDontType.dont_,
      title: 'Não coloque fluxos críticos ou longos dentro de um popover',
      description:
          'Popovers fecham ao clicar fora; formulários extensos correm risco '
          'de perda de dados. Prefira TrDialog ou TrSheet.',
      code: '''
// Para formulários longos, prefira showTrSheet.''',
    ),
  ];

  @override
  List<DocumentationExample<TrPopover>> get realExamples => [
    DocumentationExample<TrPopover>(
      title: 'Barra de filtros — Filtro de período',
      description: 'Abre opções de intervalo ancoradas ao botão de filtro.',
      componentBuilder: (context) => TrPopover(
        popoverBuilder: (ctx, ctrl) => Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Período do relatório'),
            const SizedBox(height: 8),
            TrButton(
              variant: TrButtonVariant.primary,
              onPressed: ctrl.hide,
              child: const Text('Últimos 30 dias'),
            ),
          ],
        ),
        builder: (ctx, ctrl, _) => TrButton(
          variant: TrButtonVariant.outline,
          onPressed: ctrl.toggle,
          child: const Text('Período: 30d'),
        ),
      ),
      contextBuilder: (context, component) => component,
    ),
    DocumentationExample<TrPopover>(
      title: 'Cartão de resumo — Detalhes da cota',
      description: 'Exibe consumo de recursos sem sair da página atual.',
      componentBuilder: (context) => TrPopover(
        popoverBuilder: (ctx, ctrl) => const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Armazenamento utilizado'),
            SizedBox(height: 4),
            Text('7,4 GB de 10 GB disponíveis no plano atual.'),
          ],
        ),
        builder: (ctx, ctrl, _) => TrButton(
          variant: TrButtonVariant.ghost,
          onPressed: ctrl.toggle,
          child: const Text('Ver cota (74%)'),
        ),
      ),
      contextBuilder: (context, component) => component,
    ),
    DocumentationExample<TrPopover>(
      title: 'Compartilhamento rápido — Copiar link',
      description: 'Superfície leve para copiar URL de convite.',
      componentBuilder: (context) => TrPopover(
        targetAnchor: AlignmentDirectional.bottomEnd,
        followerAnchor: AlignmentDirectional.topEnd,
        popoverBuilder: (ctx, ctrl) => Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Link público de visualização'),
            const SizedBox(height: 8),
            TrButton(
              variant: TrButtonVariant.primary,
              onPressed: ctrl.hide,
              child: const Text('Copiar link'),
            ),
          ],
        ),
        builder: (ctx, ctrl, _) => TrButton(
          variant: TrButtonVariant.outline,
          onPressed: ctrl.toggle,
          child: const Text('Compartilhar'),
        ),
      ),
      contextBuilder: (context, component) => component,
    ),
  ];
}

class _PopoverPlayground extends StatefulWidget {
  const _PopoverPlayground();

  @override
  State<_PopoverPlayground> createState() => _PopoverPlaygroundState();
}

class _PopoverPlaygroundState extends State<_PopoverPlayground> {
  bool _dismissOnTapOutside = true;
  bool _dismissOnEscape = true;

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
              label: const Text('dismissOnTapOutside'),
              selected: _dismissOnTapOutside,
              onSelected: (v) => setState(() => _dismissOnTapOutside = v),
            ),
            ChoiceChip(
              label: const Text('dismissOnEscape'),
              selected: _dismissOnEscape,
              onSelected: (v) => setState(() => _dismissOnEscape = v),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.md),
        TrPopover(
          dismissOnTapOutside: _dismissOnTapOutside,
          dismissOnEscape: _dismissOnEscape,
          popoverBuilder: (ctx, ctrl) => Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Popover ativo',
                style: ds.typography.titleSmall.copyWith(
                  color: ds.colors.onSurface,
                ),
              ),
              SizedBox(height: ds.spacing.xs),
              Text(
                'Clique fora, pressione Escape ou use o botão abaixo.',
                style: ds.typography.bodySmall.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
              SizedBox(height: ds.spacing.sm),
              TrButton(
                variant: TrButtonVariant.outline,
                onPressed: ctrl.hide,
                child: const Text('Fechar'),
              ),
            ],
          ),
          builder: (ctx, ctrl, _) => TrButton(
            variant: TrButtonVariant.primary,
            onPressed: ctrl.toggle,
            child: const Text('Alternar Popover'),
          ),
        ),
      ],
    );
  }
}
