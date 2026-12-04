import 'package:trama_ui/trama_ui.dart' show TrPagedGridView;
import 'package:trama_ui/src/components/components.dart' show TrPagedGridView;
import 'package:trama_ui/src/components/paged_grid_view/tr_paged_grid_view.dart'
    show TrPagedGridView;

/// Estado de paginação associado a listas paginadas no DS (somente leitura).
///
/// Alinhado a metadados comuns da API Nuvemshop/Tiendanube
/// ([paginação](https://tiendanube.github.io/api-documentation/intro#pagination)):
/// `page` (base 1), `per_page` (até 200), cabeçalho `x-total-count` e `Link`
  /// (`rel="next"`, `rel="last"`, etc.).
  /// Preencha [totalCount] e [hasNextPage] a partir da resposta HTTP.
class TrPaginationState {
  const TrPaginationState({
    required this.page,
    required this.perPage,
    this.totalCount,
    this.hasNextPage = true,
    this.nextPageUrl,
  });

  /// Última página da API já refletida na lista atual (base 1).
  final int page;

  /// Tamanho de página usado nas requisições (`per_page` na API).
  final int perPage;

  /// Valor do cabeçalho `x-total-count`, quando disponível.
  final int? totalCount;

  /// Indica se existe próxima página (ex.: URL em `Link` com `rel="next"`).
  final bool hasNextPage;

  /// URL completa da próxima página,
  /// quando a API enviar `Link` com `rel="next"`.
  final String? nextPageUrl;

  TrPaginationState copyWith({
    int? page,
    int? perPage,
    int? totalCount,
    bool? hasNextPage,
    String? nextPageUrl,
  }) {
    return TrPaginationState(
      page: page ?? this.page,
      perPage: perPage ?? this.perPage,
      totalCount: totalCount ?? this.totalCount,
      hasNextPage: hasNextPage ?? this.hasNextPage,
      nextPageUrl: nextPageUrl ?? this.nextPageUrl,
    );
  }
}

/// Parâmetros da próxima requisição ao chegar ao fim da lista
/// (scroll infinito).
class TrPaginationLoadRequest {
  const TrPaginationLoadRequest({required this.page, required this.perPage});

  /// Próxima página a buscar (base 1, como `?page=` na API).
  final int page;

  /// Itens por página (`per_page` na API; máximo 200 na Nuvemshop).
  final int perPage;

  Map<String, String> toQueryParameters() => {
    'page': '$page',
    'per_page': '$perPage',
  };
}

/// Sinal para [TrPagedGridView] ignorar o resultado de
/// [TrPagedGridView.onLoadMore]
/// (ex.: filtro ou busca mudou durante o request)
/// sem avançar a página interna.
class TrPaginationLoadDropped implements Exception {
  const TrPaginationLoadDropped();
}
