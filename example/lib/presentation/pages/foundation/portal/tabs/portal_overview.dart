import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

Widget _portalCard(
  BuildContext context, {
  required String title,
  required String body,
  VoidCallback? onClose,
}) {
  final ds = TrTheme.of(context);
  return Container(
    width: 220,
    padding: EdgeInsets.all(ds.spacing.sm),
    decoration: BoxDecoration(
      color: ds.colors.surface,
      borderRadius: ds.borderRadius.md,
      border: Border.all(color: ds.colors.outlineVariant),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.14),
          blurRadius: 12,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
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
        if (onClose != null) ...[
          SizedBox(height: ds.spacing.xs),
          TrButton(
            variant: TrButtonVariant.ghost,
            onPressed: onClose,
            child: const Text('Fechar'),
          ),
        ],
      ],
    ),
  );
}

/// Aba Visão Geral da documentação de `TrPortal`.
final class PortalOverview extends ComponentOverviewTab<TrPortal> {
  /// Cria uma [PortalOverview].
  const PortalOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _PortalPlayground();

  @override
  List<DocumentationDoAndDont<TrPortal>> get usageDoAndDont => [
    DocumentationDoAndDont<TrPortal>(
      type: DoAndDontType.do_,
      title: 'Use TrPortalController para abrir, fechar e alternar o overlay',
      description:
          'Mantém o estado de visibilidade previsível e permite fechar o '
          'overlay de dentro do portalBuilder via controller.hide().',
      code: '''
final _controller = TrPortalController();

TrPortal(
  controller: _controller,
  portalBuilder: (context, controller) => MenuCard(
    onSelect: controller.hide,
  ),
  child: TrButton(
    onPressed: _controller.toggle,
    child: const Text('Ações'),
  ),
)''',
    ),
    DocumentationDoAndDont<TrPortal>(
      type: DoAndDontType.do_,
      title: 'Mantenha overflow: TrPortalOverflowStrategy.flipThenShift',
      description:
          'A estratégia padrão inverte a âncora quando o espaço acaba e '
          'ajusta o deslocamento dentro da viewport segura.',
      example: DocumentationExample<TrPortal>(
        title: 'Reposicionamento seguro',
        description: 'Âncora bottomStart com fallback flipThenShift.',
        componentBuilder: (context) => TrPortal(
          overflow: TrPortalOverflowStrategy.flipThenShift,
          offset: const Offset(0, 6),
          portalBuilder: (context, controller) => _portalCard(
            context,
            title: 'Menu contextual',
            body: 'Reposicionado automaticamente na viewport.',
            onClose: controller.hide,
          ),
          child: const TrBadge(child: Text('Âncora flipThenShift')),
        ),
      ),
    ),
    DocumentationDoAndDont<TrPortal>(
      type: DoAndDontType.do_,
      title: 'Descarte o TrPortalController externo em State.dispose()',
      description:
          'Quando você instancia TrPortalController manualmente, o ciclo de '
          'vida e o dispose pertencem ao State chamador.',
      code: '''
@override
void dispose() {
  _portalController.dispose();
  super.dispose();
}''',
    ),
    DocumentationDoAndDont<TrPortal>(
      type: DoAndDontType.dont_,
      title: 'Não esqueça de prover uma ação de fechamento no overlay',
      description:
          'TrPortal é uma primitiva pura de posicionamento e não fecha '
          'sozinho ao clicar fora; combine com botão ou TapRegion.',
      code: '''
// Sempre ofereça controller.hide() ou TapRegion para dispensa.''',
    ),
    DocumentationDoAndDont<TrPortal>(
      type: DoAndDontType.dont_,
      title: 'Não use TrPortal para diálogos modais de tela cheia',
      description:
          'Para modais bloqueantes com barreira escura e foco preso, use '
          'TrDialog ou TrSheet em vez de TrPortal.',
      code: '''
// Para modais bloqueantes, prefira TrDialog ou TrSheet.''',
    ),
    DocumentationDoAndDont<TrPortal>(
      type: DoAndDontType.dont_,
      title: 'Não passe conteúdo sem limite de largura no portalBuilder',
      description:
          'Evite Row/ListView sem restrição horizontal dentro do overlay; '
          'defina largura ou ConstrainedBox coerente.',
      code: '''
// Incorreto: portalBuilder retornando Row com Expanded sem largura definida.''',
    ),
  ];

  @override
  List<DocumentationExample<TrPortal>> get realExamples => [
    DocumentationExample<TrPortal>(
      title: 'Menu de Ações — Ancorado abaixo do botão',
      description:
          'targetAnchor: bottomStart e followerAnchor: topStart com offset '
          'vertical de 6px.',
      componentBuilder: (context) => TrPortal(
        targetAnchor: AlignmentDirectional.bottomStart,
        followerAnchor: AlignmentDirectional.topStart,
        offset: const Offset(0, 6),
        portalBuilder: (context, controller) => _portalCard(
          context,
          title: 'Ações do pedido',
          body: 'Duplicar, exportar PDF ou arquivar.',
          onClose: controller.hide,
        ),
        child: const TrBadge(child: Text('Âncora inferior')),
      ),
    ),
    DocumentationExample<TrPortal>(
      title: 'Dica Contextual — Ancorada acima do alvo',
      description:
          'targetAnchor: topCenter e followerAnchor: bottomCenter com '
          'estratégia flip.',
      componentBuilder: (context) => TrPortal(
        targetAnchor: AlignmentDirectional.topCenter,
        followerAnchor: AlignmentDirectional.bottomCenter,
        offset: const Offset(0, -6),
        overflow: TrPortalOverflowStrategy.flip,
        portalBuilder: (context, controller) => _portalCard(
          context,
          title: 'Informação rápida',
          body: 'Inverte para baixo se encostar no topo.',
          onClose: controller.hide,
        ),
        child: const TrBadge(child: Text('Âncora superior')),
      ),
    ),
    DocumentationExample<TrPortal>(
      title: 'Popover Lateral — Ancorado à direita',
      description:
          'targetAnchor: centerEnd e followerAnchor: centerStart com shift.',
      componentBuilder: (context) => TrPortal(
        targetAnchor: AlignmentDirectional.centerEnd,
        followerAnchor: AlignmentDirectional.centerStart,
        offset: const Offset(8, 0),
        overflow: TrPortalOverflowStrategy.shift,
        portalBuilder: (context, controller) => _portalCard(
          context,
          title: 'Detalhes laterais',
          body: 'Mantém-se dentro dos limites seguros da tela.',
          onClose: controller.hide,
        ),
        child: const TrBadge(child: Text('Âncora lateral')),
      ),
    ),
  ];
}

class _PortalPlayground extends StatefulWidget {
  const _PortalPlayground();

  @override
  State<_PortalPlayground> createState() => _PortalPlaygroundState();
}

class _PortalPlaygroundState extends State<_PortalPlayground> {
  final TrPortalController _controller = TrPortalController();
  TrPortalOverflowStrategy _overflow = TrPortalOverflowStrategy.flipThenShift;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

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
              label: const Text('flipThenShift'),
              selected: _overflow == TrPortalOverflowStrategy.flipThenShift,
              onSelected: (_) => setState(
                () => _overflow = TrPortalOverflowStrategy.flipThenShift,
              ),
            ),
            ChoiceChip(
              label: const Text('flip'),
              selected: _overflow == TrPortalOverflowStrategy.flip,
              onSelected: (_) =>
                  setState(() => _overflow = TrPortalOverflowStrategy.flip),
            ),
            ChoiceChip(
              label: const Text('shift'),
              selected: _overflow == TrPortalOverflowStrategy.shift,
              onSelected: (_) =>
                  setState(() => _overflow = TrPortalOverflowStrategy.shift),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.md),
        TrPortal(
          controller: _controller,
          overflow: _overflow,
          offset: const Offset(0, 8),
          portalBuilder: (context, controller) => _portalCard(
            context,
            title: 'Overlay do TrPortal',
            body: 'Renderizado no Overlay mais próximo acima do conteúdo.',
            onClose: controller.hide,
          ),
          child: TrButton(
            onPressed: _controller.toggle,
            child: const Text('Alternar portal'),
          ),
        ),
      ],
    );
  }
}
