import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

Widget _sheetContent(
  BuildContext context, {
  required String title,
  required String subtitle,
}) {
  final ds = TrTheme.of(context);
  return Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title,
        style: ds.typography.titleMedium.copyWith(color: ds.colors.onSurface),
      ),
      SizedBox(height: ds.spacing.xs),
      Text(
        subtitle,
        style: ds.typography.bodySmall.copyWith(
          color: ds.colors.onSurfaceVariant,
        ),
      ),
    ],
  );
}

/// Aba Visão Geral da documentação de `TrSheet`.
final class SheetOverview extends ComponentOverviewTab<TrSheet> {
  /// Cria uma [SheetOverview].
  const SheetOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _SheetPlayground();

  @override
  List<DocumentationDoAndDont<TrSheet>> get usageDoAndDont => [
    DocumentationDoAndDont<TrSheet>(
      type: DoAndDontType.do_,
      title: 'Use TrSheetSide.right em desktop para formulários e detalhes laterais',
      description:
          'Gavetas laterais aproveitam melhor telas largas para edição de '
          'registros sem perder o contexto da lista atrás do scrim.',
      example: DocumentationExample<TrSheet>(
        title: 'Sheet lateral direito',
        description: 'Painel de detalhes ancorado à direita.',
        componentBuilder: (context) => TrSheet(
          side: TrSheetSide.right,
          child: _sheetContent(
            context,
            title: 'Detalhes do pedido #4821',
            subtitle: 'Cliente: Ana Paula • Total: R\$ 1.290,00',
          ),
        ),
        contextBuilder: (context, component) => component,
      ),
    ),
    DocumentationDoAndDont<TrSheet>(
      type: DoAndDontType.do_,
      title: 'Use TrSheetSide.bottom em mobile para filtros e folhas de ação',
      description:
          'A ancoragem inferior fica ao alcance do polegar e suporta arrasto '
          'natural para baixo.',
      code: '''
await showTrSheet<void>(
  context: context,
  side: TrSheetSide.bottom,
  builder: (ctx) => FilterSheetContent(onClose: () => Navigator.of(ctx).pop()),
);''',
    ),
    DocumentationDoAndDont<TrSheet>(
      type: DoAndDontType.do_,
      title: 'Retorne o resultado da edição via Navigator.of(ctx).pop(valor)',
      description:
          'showTrSheet<T> retorna Future<T?>, permitindo aguardar filtros '
          'ou edições concluídas no sheet.',
      code: '''
final filters = await showTrSheet<OrderFilters>(
  context: context,
  side: TrSheetSide.right,
  builder: (ctx) => OrderFiltersSheet(),
);''',
    ),
    DocumentationDoAndDont<TrSheet>(
      type: DoAndDontType.dont_,
      title: 'Não use TrSheet quando o usuário precisa interagir com o fundo',
      description:
          'TrSheet é modal e bloqueia o fundo com scrim; para painéis não '
          'modais, use TrPersistentSheet.',
      code: '''
// Para interação simultânea com o fundo, use TrPersistentSheet.''',
    ),
    DocumentationDoAndDont<TrSheet>(
      type: DoAndDontType.dont_,
      title: 'Não use TrSheet para confirmações curtas de 1 frase',
      description:
          'Para confirmações simples com 2 botões, TrDialog é mais direto e '
          'evita deslocamento visual desnecessário.',
      code: '''
// Para confirmações curtas, prefira showTrDialog.''',
    ),
    DocumentationDoAndDont<TrSheet>(
      type: DoAndDontType.dont_,
      title: 'Não coloque conteúdo longo sem rolagem interna',
      description:
          'Envolva formulários extensos em SingleChildScrollView dentro do '
          'child para respeitar maxVerticalRatio.',
      code: '''
showTrSheet<void>(
  context: context,
  builder: (ctx) => const SingleChildScrollView(child: LongForm()),
);''',
    ),
  ];

  @override
  List<DocumentationExample<TrSheet>> get realExamples => [
    DocumentationExample<TrSheet>(
      title: 'Filtros avançados — Folha inferior',
      description: 'Ancorada na base com alça de arrasto e botão de aplicar.',
      componentBuilder: (context) => TrSheet(
        side: TrSheetSide.bottom,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sheetContent(
              context,
              title: 'Filtrar transações',
              subtitle: 'Selecione status e intervalo de datas.',
            ),
            const SizedBox(height: 12),
            TrButton(
              variant: TrButtonVariant.primary,
              onPressed: () {},
              child: const Text('Aplicar filtros'),
            ),
          ],
        ),
      ),
      contextBuilder: (context, component) => component,
    ),
    DocumentationExample<TrSheet>(
      title: 'Edição rápida — Gaveta lateral direita',
      description: 'Ideal para editar metadados de um item sem sair da tabela.',
      componentBuilder: (context) => TrSheet(
        side: TrSheetSide.right,
        child: _sheetContent(
          context,
          title: 'Editar cliente',
          subtitle: 'Atualize telefone, e-mail e endereço de cobrança.',
        ),
      ),
      contextBuilder: (context, component) => component,
    ),
    DocumentationExample<TrSheet>(
      title: 'Navegação temporária — Gaveta esquerda',
      description: 'Menu modal lateral para telas estreitas.',
      componentBuilder: (context) => TrSheet(
        side: TrSheetSide.left,
        showDragHandle: false,
        child: _sheetContent(
          context,
          title: 'Workspaces',
          subtitle: 'Alternar entre Produção, Homologação e Sandbox.',
        ),
      ),
      contextBuilder: (context, component) => component,
    ),
  ];
}

class _SheetPlayground extends StatefulWidget {
  const _SheetPlayground();

  @override
  State<_SheetPlayground> createState() => _SheetPlaygroundState();
}

class _SheetPlaygroundState extends State<_SheetPlayground> {
  TrSheetSide _side = TrSheetSide.bottom;
  bool _draggable = true;

  Future<void> _openSheet() async {
    await showTrSheet<void>(
      context: context,
      side: _side,
      draggable: _draggable,
      builder: (sheetContext) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sheetContent(
            sheetContext,
            title: 'TrSheet (${_side.name})',
            subtitle: 'Arraste para fora, clique no scrim ou pressione Escape para fechar.',
          ),
          const SizedBox(height: 16),
          TrButton(
            variant: TrButtonVariant.outline,
            onPressed: () => Navigator.of(sheetContext).pop(),
            child: const Text('Fechar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return Wrap(
      spacing: ds.spacing.xs,
      runSpacing: ds.spacing.xs,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        for (final side in TrSheetSide.values)
          ChoiceChip(
            label: Text(side.name),
            selected: _side == side,
            onSelected: (_) => setState(() => _side = side),
          ),
        ChoiceChip(
          label: const Text('draggable'),
          selected: _draggable,
          onSelected: (v) => setState(() => _draggable = v),
        ),
        TrButton(
          variant: TrButtonVariant.primary,
          onPressed: _openSheet,
          child: const Text('Abrir showTrSheet'),
        ),
      ],
    );
  }
}
