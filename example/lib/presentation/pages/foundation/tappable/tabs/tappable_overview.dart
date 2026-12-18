import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

Widget _tappableTile(
  BuildContext context, {
  required String title,
  required String subtitle,
  bool selected = false,
}) {
  final ds = TrTheme.of(context);
  return Container(
    padding: EdgeInsets.all(ds.spacing.sm),
    decoration: BoxDecoration(
      borderRadius: ds.borderRadius.sm,
      border: Border.all(
        color: selected ? ds.colors.primary : ds.colors.outlineVariant,
      ),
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
          subtitle,
          style: ds.typography.bodySmall.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
      ],
    ),
  );
}

/// Aba Visão Geral da documentação de `TrTappable`.
final class TappableOverview extends ComponentOverviewTab<TrTappable> {
  /// Cria uma [TappableOverview].
  const TappableOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _TappablePlayground();

  @override
  List<DocumentationDoAndDont<TrTappable>> get usageDoAndDont => [
    DocumentationDoAndDont<TrTappable>(
      type: DoAndDontType.do_,
      title: 'Use TrTappable.animated para feedback tátil de escala (bounce)',
      description:
          'Ativa bounce: true com escala suave ao pressionar, respeitando '
          'MediaQuery.maybeDisableAnimationsOf(context).',
      example: DocumentationExample<TrTappable>(
        title: 'TrTappable.animated',
        description: 'Pressione para ver a animação sutil de escala.',
        componentBuilder: (context) => TrTappable.animated(
          onPress: () {},
          child: _tappableTile(
            context,
            title: 'Card com bounce',
            subtitle: 'Feedback tátil ao pressionar.',
          ),
        ),
      ),
    ),
    DocumentationDoAndDont<TrTappable>(
      type: DoAndDontType.do_,
      title: 'Use builder quando precisar estilizar cada WidgetState',
      description:
          'O callback builder(context, states, child) recebe o Set<WidgetState> '
          'resolvido (hovered, pressed, focused, selected, disabled).',
      example: DocumentationExample<TrTappable>(
        title: 'Renderização sensível ao estado',
        description: 'Altera cor da borda ao passar o mouse ou pressionar.',
        componentBuilder: (context) => TrTappable(
          onPress: () {},
          builder: (context, states, child) {
            final ds = TrTheme.of(context);
            final hovered = states.contains(WidgetState.hovered);
            return Container(
              padding: EdgeInsets.all(ds.spacing.sm),
              decoration: BoxDecoration(
                color: hovered
                    ? ds.colors.surfaceContainerHighest
                    : ds.colors.surface,
                borderRadius: ds.borderRadius.sm,
                border: Border.all(color: ds.colors.outlineVariant),
              ),
              child: Text(
                hovered ? 'Em hover' : 'Passe o mouse ou clique',
                style: ds.typography.labelMedium.copyWith(
                  color: ds.colors.onSurface,
                ),
              ),
            );
          },
        ),
      ),
    ),
    DocumentationDoAndDont<TrTappable>(
      type: DoAndDontType.do_,
      title: 'Informe borderRadius compatível com o filho',
      description:
          'Alinha o destaque de hover/pressão e o anel de foco exatamente às '
          'bordas arredondadas do conteúdo interno.',
      code: '''
TrTappable(
  borderRadius: BorderRadius.circular(12),
  onPress: _openDetails,
  child: MyRoundedCard(),
)''',
    ),
    DocumentationDoAndDont<TrTappable>(
      type: DoAndDontType.dont_,
      title: 'Não omita child e builder ao mesmo tempo',
      description:
          'O construtor exige child != null || builder != null via assert.',
      code: '''
// Incorreto: dispara assert
TrTappable(onPress: () {})''',
    ),
    DocumentationDoAndDont<TrTappable>(
      type: DoAndDontType.dont_,
      title: 'Não aninhe GestureDetector redundante dentro de TrTappable',
      description:
          'TrTappable já gerencia toque, pressão longa, clique secundário e '
          'teclado (Enter/Space) em uma única camada semântica.',
      code: '''
// Use onPress, onLongPress e onSecondaryPress diretamente no TrTappable.''',
    ),
    DocumentationDoAndDont<TrTappable>(
      type: DoAndDontType.dont_,
      title: 'Não use TrTappable sem callback esperando estado habilitado',
      description:
          'Sem onPress, onLongPress ou onSecondaryPress, o controle entra '
          'automaticamente em estado disabled.',
      code: '''
// Quando todos os callbacks são nulos, _enabled é false.''',
    ),
  ];

  @override
  List<DocumentationExample<TrTappable>> get realExamples => [
    DocumentationExample<TrTappable>(
      title: 'Item de Lista — Seleção de Organização',
      description: 'Superfície clicável com estado selected e borda destacada.',
      componentBuilder: (context) => TrTappable(
        selected: true,
        onPress: () {},
        child: _tappableTile(
          context,
          title: 'Trama Tecnologia Ltda.',
          subtitle: 'Workspace ativo • 14 membros',
          selected: true,
        ),
      ),
    ),
    DocumentationExample<TrTappable>(
      title: 'Atalho Rápido — Com Animação Bounce',
      description: 'TrTappable.animated oferecendo feedback tátil em ações de dashboard.',
      componentBuilder: (context) => TrTappable.animated(
        onPress: () {},
        child: _tappableTile(
          context,
          title: 'Novo Relatório Financeiro',
          subtitle: 'Clique para gerar fechamento mensal',
        ),
      ),
    ),
    DocumentationExample<TrTappable>(
      title: 'Item Desabilitado — Permissão Insuficiente',
      description: 'Estado desabilitado automático quando onPress é omitido.',
      componentBuilder: (context) => TrTappable(
        child: _tappableTile(
          context,
          title: 'Configurações de Cobrança',
          subtitle: 'Disponível apenas para administradores',
        ),
      ),
    ),
  ];
}

class _TappablePlayground extends StatefulWidget {
  const _TappablePlayground();

  @override
  State<_TappablePlayground> createState() => _TappablePlaygroundState();
}

class _TappablePlaygroundState extends State<_TappablePlayground> {
  int _pressCount = 0;
  bool _animated = true;
  bool _enabled = true;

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
              label: const Text('Animado (bounce)'),
              selected: _animated,
              onSelected: (value) => setState(() => _animated = value),
            ),
            ChoiceChip(
              label: const Text('Habilitado'),
              selected: _enabled,
              onSelected: (value) => setState(() => _enabled = value),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.md),
        TrTappable(
          bounce: _animated,
          enabled: _enabled,
          onPress: () => setState(() => _pressCount++),
          child: _tappableTile(
            context,
            title: 'Superfície interativa ($_pressCount cliques)',
            subtitle: 'Suporta ponteiro, teclado (Enter/Space) e foco.',
          ),
        ),
      ],
    );
  }
}
