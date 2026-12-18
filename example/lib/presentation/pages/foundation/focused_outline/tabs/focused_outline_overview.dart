import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

Widget _focusTargetChip(
  BuildContext context, {
  required String label,
  BorderRadiusGeometry? borderRadius,
}) {
  final ds = TrTheme.of(context);
  return Container(
    padding: EdgeInsets.symmetric(
      horizontal: ds.spacing.md,
      vertical: ds.spacing.xs,
    ),
    decoration: BoxDecoration(
      color: ds.colors.surface,
      borderRadius: borderRadius ?? ds.borderRadius.sm,
      border: Border.all(color: ds.colors.outlineVariant),
    ),
    child: Text(
      label,
      style: ds.typography.labelMedium.copyWith(color: ds.colors.onSurface),
    ),
  );
}

/// Aba Visão Geral da documentação de `TrFocusedOutline`.
final class FocusedOutlineOverview
    extends ComponentOverviewTab<TrFocusedOutline> {
  /// Cria uma [FocusedOutlineOverview].
  const FocusedOutlineOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) =>
      const _FocusedOutlinePlayground();

  @override
  List<DocumentationDoAndDont<TrFocusedOutline>> get usageDoAndDont => [
    DocumentationDoAndDont<TrFocusedOutline>(
      type: DoAndDontType.do_,
      title: 'Combine o borderRadius com o formato do controle envolvido',
      description:
          'TrFocusedOutline expande concentricamente o raio informado pelo '
          'spacing, mantendo o anel paralelo às bordas do filho.',
      example: DocumentationExample<TrFocusedOutline>(
        title: 'Anel concêntrico em pílula',
        description: 'Raio arredondado acompanha o botão sem distorção.',
        componentBuilder: (context) => TrFocusedOutline(
          focused: true,
          borderRadius: BorderRadius.circular(999),
          child: _focusTargetChip(
            context,
            label: 'Filtrar ativos',
            borderRadius: BorderRadius.circular(999),
          ),
        ),
      ),
    ),
    DocumentationDoAndDont<TrFocusedOutline>(
      type: DoAndDontType.do_,
      title: 'Use respectHighlightMode: true em controles clicáveis por toque',
      description:
          'Exibe o anel apenas quando o usuário navega por teclado '
          '(FocusHighlightMode.traditional), evitando poluição visual em toques.',
      code: '''
TrFocusedOutline(
  focused: _hasFocus,
  respectHighlightMode: true,
  child: MyCustomAction(),
)''',
    ),
    DocumentationDoAndDont<TrFocusedOutline>(
      type: DoAndDontType.do_,
      title: 'Deixe margem externa suficiente ao redor do controle',
      description:
          'Como o anel é pintado fora dos limites (outset via spacing), '
          'evite envolver o widget diretamente em ClipRect sem padding.',
      example: DocumentationExample<TrFocusedOutline>(
        title: 'Espaço preservado para o anel',
        description: 'O anel não é cortado pelas bordas do contêiner pai.',
        componentBuilder: (context) => TrFocusedOutline(
          focused: true,
          child: _focusTargetChip(context, label: 'Salvar alterações'),
        ),
        contextBuilder: (context, component) =>
            Padding(padding: const EdgeInsets.all(6), child: component),
      ),
    ),
    DocumentationDoAndDont<TrFocusedOutline>(
      type: DoAndDontType.dont_,
      title: 'Não defina width: 0 quando o controle for focável por teclado',
      description:
          'Zerar a espessura oculta o indicador de foco e compromete a '
          'navegação por teclado.',
      code: '''
// Incorreto: remove o indicador visual de foco
TrFocusedOutline(
  focused: true,
  style: TrFocusedOutlineStyle(
    color: ds.colors.primary,
    borderRadius: ds.borderRadius.sm,
    width: 0,
  ),
  child: MyControl(),
)''',
    ),
    DocumentationDoAndDont<TrFocusedOutline>(
      type: DoAndDontType.dont_,
      title: 'Não recorte o ancestral imediato com Clip.hardEdge sem respiro',
      description:
          'Um ClipRect colado ao filho corta o anel externo desenhado com '
          'Positioned negativo.',
      code: '''
// Evite ClipRect sem padding ao redor de TrFocusedOutline.''',
    ),
    DocumentationDoAndDont<TrFocusedOutline>(
      type: DoAndDontType.dont_,
      title: 'Não use TrFocusedOutline como borda decorativa permanente',
      description:
          'O anel comunica estado de foco ativo; para bordas estáticas, use '
          'BoxDecoration ou TrCard.',
      code: '''
// Incorreto: focused: true fixo em elemento não interativo.''',
    ),
  ];

  @override
  List<DocumentationExample<TrFocusedOutline>> get realExamples => [
    DocumentationExample<TrFocusedOutline>(
      title: 'Card Selecionável — Foco por Teclado',
      description:
          'Anel externo padrão herdado do TrTheme ao focar um card de plano.',
      componentBuilder: (context) => TrFocusedOutline(
        focused: true,
        borderRadius: TrTheme.of(context).borderRadius.md,
        child: _focusTargetChip(
          context,
          label: 'Plano Enterprise • R\$ 490/mês',
          borderRadius: TrTheme.of(context).borderRadius.md,
        ),
      ),
    ),
    DocumentationExample<TrFocusedOutline>(
      title: 'Chip de Filtro — Formato Pílula',
      description:
          'Contorno concêntrico acompanhando borderRadius circular completo.',
      componentBuilder: (context) => TrFocusedOutline(
        focused: true,
        borderRadius: BorderRadius.circular(999),
        child: _focusTargetChip(
          context,
          label: 'Status: Em revisão',
          borderRadius: BorderRadius.circular(999),
        ),
      ),
    ),
    DocumentationExample<TrFocusedOutline>(
      title: 'Ação Destrutiva — Anel com Cor de Erro',
      description:
          'Customização de TrFocusedOutlineStyle usando ds.colors.error.',
      componentBuilder: (context) {
        final ds = TrTheme.of(context);
        return TrFocusedOutline(
          focused: true,
          style: TrFocusedOutlineStyle(
            color: ds.colors.error,
            borderRadius: ds.borderRadius.sm,
            width: 2.0,
            spacing: 3.0,
          ),
          child: _focusTargetChip(context, label: 'Excluir organização'),
        );
      },
    ),
  ];
}

class _FocusedOutlinePlayground extends StatefulWidget {
  const _FocusedOutlinePlayground();

  @override
  State<_FocusedOutlinePlayground> createState() =>
      _FocusedOutlinePlaygroundState();
}

class _FocusedOutlinePlaygroundState extends State<_FocusedOutlinePlayground> {
  bool _focused = true;
  double _spacing = 2.0;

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
              onPressed: () => setState(() => _focused = !_focused),
              child: Text(_focused ? 'Remover foco' : 'Ativar foco'),
            ),
            ChoiceChip(
              label: const Text('spacing: 2px'),
              selected: _spacing == 2.0,
              onSelected: (_) => setState(() => _spacing = 2.0),
            ),
            ChoiceChip(
              label: const Text('spacing: 4px'),
              selected: _spacing == 4.0,
              onSelected: (_) => setState(() => _spacing = 4.0),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.md),
        Padding(
          padding: const EdgeInsets.all(6),
          child: TrFocusedOutline(
            focused: _focused,
            style: TrFocusedOutlineStyle.inherit(ds)
                .copyWith(spacing: _spacing),
            child: _focusTargetChip(context, label: 'Controle interativo'),
          ),
        ),
      ],
    );
  }
}
