import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

Widget _paginationBox(BuildContext context, TrPagination pagination) {
  final ds = TrTheme.of(context);
  return Container(
    width: double.infinity,
    padding: EdgeInsets.all(ds.spacing.md),
    decoration: BoxDecoration(
      color: ds.colors.surface,
      borderRadius: ds.borderRadius.md,
      border: Border.all(color: ds.colors.outlineVariant),
    ),
    child: pagination,
  );
}

/// Aba Visão Geral da documentação de `TrPagination`.
final class PaginationOverview extends ComponentOverviewTab<TrPagination> {
  /// Cria uma [PaginationOverview].
  const PaginationOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _PaginationPlayground();

  @override
  List<DocumentationDoAndDont<TrPagination>> get usageDoAndDont => [
    DocumentationDoAndDont<TrPagination>(
      type: DoAndDontType.do_,
      title: 'Use TrPaginationController quando precisar controlar a página externamente',
      description:
          'Permite resetar para a página 1 ao aplicar filtros de busca ou '
          'sincronizar a página atual com a URL.',
      code: '''
final controller = TrPaginationController(totalPages: 12, initialPage: 1);

TrPagination(
  controller: controller,
  onPageChanged: _loadPage,
)''',
    ),
    DocumentationDoAndDont<TrPagination>(
      type: DoAndDontType.do_,
      title: 'Mantenha showEdges: true em listas extensas',
      description:
          'Os botões Anterior e Próxima facilitam a navegação sequencial sem '
          'precisar mirar em números pequenos.',
      example: DocumentationExample<TrPagination>(
        title: 'Com controles de borda',
        description: 'Botões Anterior e Próxima visíveis.',
        componentBuilder: (_) =>
            TrPagination(totalPages: 10, initialPage: 3, onPageChanged: (_) {}),
        contextBuilder: _paginationBox,
      ),
    ),
    DocumentationDoAndDont<TrPagination>(
      type: DoAndDontType.do_,
      title: 'Informe totalPages >= 1 e initialPage dentro do intervalo',
      description:
          'O componente valida em debug que totalPages >= 1 e '
          '1 <= initialPage <= totalPages.',
      example: DocumentationExample<TrPagination>(
        title: 'Intervalo válido',
        description: 'Página 1 de 5 selecionada.',
        componentBuilder: (_) =>
            TrPagination(totalPages: 5, initialPage: 1, onPageChanged: (_) {}),
        contextBuilder: _paginationBox,
      ),
    ),
    DocumentationDoAndDont<TrPagination>(
      type: DoAndDontType.dont_,
      title: 'Não passe initialPage: 0',
      description:
          'A paginação é baseada em 1 (base-1); passar 0 dispara assert.',
      code: '''
// Incorreto: base 0 dispara assert
TrPagination(totalPages: 5, initialPage: 0)''',
    ),
    DocumentationDoAndDont<TrPagination>(
      type: DoAndDontType.dont_,
      title: 'Não esqueça de chamar dispose em TrPaginationController externo',
      description:
          'Controladores criados fora do widget devem ser descartados no '
          'State.dispose().',
      code: '''
@override
void dispose() {
  _paginationController.dispose();
  super.dispose();
}''',
    ),
    DocumentationDoAndDont<TrPagination>(
      type: DoAndDontType.dont_,
      title: 'Não exiba paginação quando houver apenas 1 página de resultados',
      description:
          'Ocultar a barra quando totalPages <= 1 reduz ruído visual em '
          'tabelas curtas.',
      code: '''
if (totalPages > 1)
  TrPagination(totalPages: totalPages, onPageChanged: _loadPage)''',
    ),
  ];

  @override
  List<DocumentationExample<TrPagination>> get realExamples => [
    DocumentationExample<TrPagination>(
      title: 'Tabela de Pedidos — 12 Páginas',
      description: 'Exibe reticências automáticas para grandes volumes.',
      componentBuilder: (_) =>
          TrPagination(totalPages: 12, initialPage: 5, onPageChanged: (_) {}),
      contextBuilder: _paginationBox,
    ),
    DocumentationExample<TrPagination>(
      title: 'Catálogo Compacto — Sem Botões de Borda',
      description: 'showEdges: false para layouts estreitos.',
      componentBuilder: (_) => TrPagination(
        totalPages: 5,
        initialPage: 2,
        showEdges: false,
        onPageChanged: (_) {},
      ),
      contextBuilder: _paginationBox,
    ),
    DocumentationExample<TrPagination>(
      title: 'Primeira Página — Anterior Desabilitado',
      description: 'Botão Anterior automaticamente desativado na página 1.',
      componentBuilder: (_) =>
          TrPagination(totalPages: 8, initialPage: 1, onPageChanged: (_) {}),
      contextBuilder: _paginationBox,
    ),
  ];
}

class _PaginationPlayground extends StatefulWidget {
  const _PaginationPlayground();

  @override
  State<_PaginationPlayground> createState() => _PaginationPlaygroundState();
}

class _PaginationPlaygroundState extends State<_PaginationPlayground> {
  int _page = 1;
  bool _showEdges = true;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: ds.spacing.xs,
          runSpacing: ds.spacing.xs,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            FilterChip(
              label: const Text('Exibir Anterior / Próxima'),
              selected: _showEdges,
              onSelected: (v) => setState(() => _showEdges = v),
            ),
            Text(
              'Página atual: $_page de 12',
              style: ds.typography.labelMedium.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.md),
        _paginationBox(
          context,
          TrPagination(
            totalPages: 12,
            initialPage: _page,
            showEdges: _showEdges,
            onPageChanged: (p) => setState(() => _page = p),
          ),
        ),
      ],
    );
  }
}
