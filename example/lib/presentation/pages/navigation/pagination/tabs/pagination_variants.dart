import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

Widget _paginationFrame(BuildContext context, TrPagination pagination) {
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

/// Aba Variantes da documentação de `TrPagination`.
final class PaginationVariants extends ComponentVariantsTab<TrPagination> {
  /// Cria uma [PaginationVariants].
  const PaginationVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrPagination>> get variants => [
    DocumentationVariant<TrPagination>(
      name: 'Completa (showEdges: true)',
      description:
          'Exibe botões Anterior e Próxima junto aos números e reticências.',
      example: DocumentationExample<TrPagination>(
        title: 'Paginação completa',
        description: '10 páginas com controles de borda.',
        componentBuilder: (_) =>
            TrPagination(totalPages: 10, initialPage: 4, onPageChanged: (_) {}),
        contextBuilder: _paginationFrame,
      ),
    ),
    DocumentationVariant<TrPagination>(
      name: 'Compacta (showEdges: false)',
      description: 'Exibe apenas os botões numéricos para espaços horizontais reduzidos.',
      example: DocumentationExample<TrPagination>(
        title: 'Somente números',
        description: 'Sem botões Anterior/Próxima.',
        componentBuilder: (_) => TrPagination(
          totalPages: 6,
          initialPage: 2,
          showEdges: false,
          onPageChanged: (_) {},
        ),
        contextBuilder: _paginationFrame,
      ),
    ),
    DocumentationVariant<TrPagination>(
      name: 'Estilo Customizado (TrPaginationStyle)',
      description:
          'Personaliza cores ativas, bordas e raio de canto via copyWith.',
      example: DocumentationExample<TrPagination>(
        title: 'Botões circulares',
        description: 'Usa borderRadius.full e cor secondary.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrPagination(
            totalPages: 8,
            initialPage: 3,
            onPageChanged: (_) {},
            style: TrPaginationStyle.inherit(ds).copyWith(
              activeBackgroundColor: ds.colors.secondary,
              activeBorderColor: ds.colors.secondary,
              borderRadius: ds.borderRadius.full,
            ),
          );
        },
        contextBuilder: _paginationFrame,
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Página ativa',
      description:
          'Destaca com activeBackgroundColor, activeBorderColor e '
          'activeTextStyle.',
    ),
    StateItem(
      name: 'Página inativa',
      description:
          'Fundo inactiveBackgroundColor com borda borderColor e clique ativo.',
    ),
    StateItem(
      name: 'Borda desabilitada',
      description:
          'Anterior na página 1 ou Próxima na última página usa '
          'disabledTextStyle e ignora cliques.',
    ),
  ];
}
