import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

Widget _sheetBody(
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
        style: ds.typography.titleSmall.copyWith(color: ds.colors.onSurface),
      ),
      SizedBox(height: ds.spacing.xxs),
      Text(
        subtitle,
        style: ds.typography.bodySmall.copyWith(
          color: ds.colors.onSurfaceVariant,
        ),
      ),
    ],
  );
}

/// Aba Visão Geral da documentação de `TrPersistentSheet`.
final class PersistentSheetOverview
    extends ComponentOverviewTab<TrPersistentSheet> {
  /// Cria uma [PersistentSheetOverview].
  const PersistentSheetOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) =>
      const _PersistentSheetPlayground();

  @override
  List<DocumentationDoAndDont<TrPersistentSheet>> get usageDoAndDont => [
    DocumentationDoAndDont<TrPersistentSheet>(
      type: DoAndDontType.do_,
      title:
          'Use quando o usuário precisa interagir com o fundo simultaneamente',
      description:
          'Diferente do TrSheet modal, o TrPersistentSheet não bloqueia o '
          'conteúdo principal — ideal para players, filtros ao vivo e inspetores.',
      example: DocumentationExample<TrPersistentSheet>(
        title: 'Folha inferior não modal',
        description: 'Mantém o conteúdo de fundo interativo.',
        componentBuilder: (context) => TrPersistentSheet(
          child: _sheetBody(
            context,
            title: '3 itens selecionados',
            subtitle:
                'Continue selecionando linhas ou aplique uma ação em lote.',
          ),
        ),
        contextBuilder: (context, component) => component,
      ),
    ),
    DocumentationDoAndDont<TrPersistentSheet>(
      type: DoAndDontType.do_,
      title: 'Gerencie o ciclo de vida com TrPersistentSheetController',
      description:
          'Permite abrir, fechar e observar mudanças de estado de forma '
          'idempotente a partir de qualquer ponto da tela.',
      code: '''
final controller = TrPersistentSheetController(initialOpen: true);
// controller.open(), controller.close(), controller.toggle()
// Lembre-se de chamar controller.dispose() no State.dispose().''',
    ),
    DocumentationDoAndDont<TrPersistentSheet>(
      type: DoAndDontType.do_,
      title: 'Mantenha showDragHandle ativo quando draggable for true',
      description:
          'A alça visual indica imediatamente que a folha pode ser arrastada '
          'para fechar.',
      code: '''
TrPersistentSheet(
  draggable: true,
  showDragHandle: true,
  child: sheetContent,
)''',
    ),
    DocumentationDoAndDont<TrPersistentSheet>(
      type: DoAndDontType.dont_,
      title: 'Não omita tanto child quanto builder',
      description: 'O construtor exige ao menos child ou builder (assert).',
      code: '''
// Incorreto: dispara assert
const TrPersistentSheet()''',
    ),
    DocumentationDoAndDont<TrPersistentSheet>(
      type: DoAndDontType.dont_,
      title:
          'Não use TrPersistentSheet para decisões bloqueantes ou destrutivas',
      description:
          'Sem scrim modal, o usuário pode ignorar a folha e navegar para fora. '
          'Para confirmações críticas, prefira TrDialog ou TrSheet.',
      code: '''
// Para confirmações críticas, use showTrDialog ou showTrSheet.''',
    ),
    DocumentationDoAndDont<TrPersistentSheet>(
      type: DoAndDontType.dont_,
      title: 'Não cubra toda a altura da tela com a folha persistente',
      description:
          'Respeite maxVerticalRatio (padrão 0.6) para que o conteúdo '
          'subjacente permaneça visível e utilizável.',
      code: '''
// Evite maxVerticalRatio próximo de 1.0 em folhas não modais.''',
    ),
  ];

  @override
  List<DocumentationExample<TrPersistentSheet>> get realExamples => [
    DocumentationExample<TrPersistentSheet>(
      title: 'Barra de ações em lote — Tabela de pedidos',
      description:
          'Permanece ancorada na base enquanto o usuário marca mais linhas.',
      componentBuilder: (context) => TrPersistentSheet(
        child: Row(
          children: [
            Expanded(
              child: _sheetBody(
                context,
                title: '4 pedidos selecionados',
                subtitle: 'Total: R\$ 3.240,00',
              ),
            ),
            TrButton(
              variant: TrButtonVariant.primary,
              onPressed: () {},
              child: const Text('Faturar'),
            ),
          ],
        ),
      ),
      contextBuilder: (context, component) => component,
    ),
    DocumentationExample<TrPersistentSheet>(
      title: 'Inspetor lateral — Editor de propriedades',
      description:
          'Ancorada à direita para ajustes sem perder a visão do canvas.',
      componentBuilder: (context) => TrPersistentSheet(
        side: TrSheetSide.right,
        child: _sheetBody(
          context,
          title: 'Propriedades do card',
          subtitle: 'Raio: md • Elevação: sm • Padding: 16px',
        ),
      ),
      contextBuilder: (context, component) => component,
    ),
    DocumentationExample<TrPersistentSheet>(
      title: 'Mini-player de áudio / transcrição',
      description:
          'Controles persistentes na base sem interromper a leitura do texto.',
      componentBuilder: (context) => TrPersistentSheet(
        showDragHandle: false,
        draggable: false,
        child: Row(
          children: [
            const TrIcon(TrIcons.play, size: 18),
            const SizedBox(width: 12),
            Expanded(
              child: _sheetBody(
                context,
                title: 'Reunião de Alinhamento — 14:20',
                subtitle: 'Transcrição sincronizada ativa',
              ),
            ),
          ],
        ),
      ),
      contextBuilder: (context, component) => component,
    ),
  ];
}

class _PersistentSheetPlayground extends StatefulWidget {
  const _PersistentSheetPlayground();

  @override
  State<_PersistentSheetPlayground> createState() =>
      _PersistentSheetPlaygroundState();
}

class _PersistentSheetPlaygroundState
    extends State<_PersistentSheetPlayground> {
  final TrPersistentSheetController _controller = TrPersistentSheetController(
    initialOpen: true,
  );
  TrSheetSide _side = TrSheetSide.bottom;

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
            for (final side in TrSheetSide.values)
              ChoiceChip(
                label: Text(side.name),
                selected: _side == side,
                onSelected: (_) => setState(() => _side = side),
              ),
            TrButton(
              variant: TrButtonVariant.outline,
              onPressed: () {
                _controller.toggle();
                setState(() {});
              },
              child: Text(_controller.isOpen ? 'Fechar folha' : 'Abrir folha'),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.md),
        TrPersistentSheet(
          controller: _controller,
          side: _side,
          builder: (context, controller) => Row(
            children: [
              Expanded(
                child: _sheetBody(
                  context,
                  title: 'Folha persistente (${_side.name})',
                  subtitle: 'Arraste ou use o botão para alternar.',
                ),
              ),
              TrButton(
                variant: TrButtonVariant.ghost,
                onPressed: () {
                  controller.close();
                  setState(() {});
                },
                child: const Text('Fechar'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
