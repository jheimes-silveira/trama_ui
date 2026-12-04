import 'package:trama_ui/trama_ui.dart' show TrPagination;

/// Estado de paginação para listas do Contix (Supabase range-based).
///
/// Este estado é usado em conjunto com o widget [TrPagination] para
/// controlar a navegação por páginas em listas e tabelas.
class CSPaginationState {
  const CSPaginationState({
    required this.page,
    required this.pageSize,
    this.totalCount,
  });

  /// Página atual (base 1).
  final int page;

  /// Quantidade de itens por página.
  final int pageSize;

  /// Total de registros (retornado pelo Supabase count).
  final int? totalCount;

  /// Total de páginas (calculado: ceil(totalCount / pageSize)).
  int? get totalPages =>
      totalCount != null ? (totalCount! / pageSize).ceil() : null;

  /// Indica se existe página anterior.
  bool get hasPrevious => page > 1;

  /// Indica se existe próxima página.
  bool get hasNext => totalPages != null && page < totalPages!;

  /// Índice inicial do range (0-based, para Supabase).
  int get offset => (page - 1) * pageSize;

  /// Índice final do range (inclusivo, para Supabase).
  int get limit => pageSize;

  /// Descrição textual: "Mostrando X-Y de Z".
  String get rangeDescription {
    if (totalCount == null || totalCount == 0) {
      return 'Nenhum registro';
    }
    final start = offset + 1;
    final end = (page * pageSize).clamp(1, totalCount!);
    return 'Mostrando $start-$end de $totalCount registros';
  }

  /// Gera lista de páginas visíveis com ellipses.
  ///
  /// Retorna uma lista de inteiros onde valores negativos indicam
  /// ellipses. Ex: [1, -1, 3, 4, 5, -2, 10] significa: 1 ... 3 4 5 ... 10
  List<int> get visiblePages {
    if (totalPages == null || totalPages! <= 7) {
      return List.generate(totalPages ?? 1, (i) => i + 1);
    }

    final result = <int>[];
    final total = totalPages!;
    final current = page;

    if (current <= 4) {
      result
        ..addAll([1, 2, 3, 4, 5])
        ..add(-1)
        ..add(total);
    } else if (current >= total - 3) {
      result
        ..add(1)
        ..add(-1)
        ..addAll([total - 4, total - 3, total - 2, total - 1, total]);
    } else {
      result
        ..add(1)
        ..add(-1)
        ..addAll([current - 1, current, current + 1])
        ..add(-2)
        ..add(total);
    }

    return result;
  }

  CSPaginationState copyWith({
    int? page,
    int? pageSize,
    int? totalCount,
  }) {
    return CSPaginationState(
      page: page ?? this.page,
      pageSize: pageSize ?? this.pageSize,
      totalCount: totalCount ?? this.totalCount,
    );
  }
}
