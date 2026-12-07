import 'package:flutter/foundation.dart';

/// Controlador para [TrPagination] que impõe limites estritos de páginas
/// baseadas em 1 (`1..totalPages`).
class TrPaginationController extends ChangeNotifier {
  /// Cria um [TrPaginationController].
  TrPaginationController({
    required int totalPages,
    int initialPage = 1,
    this.siblings = 1,
  }) : assert(totalPages >= 1, 'totalPages must be at least 1.'),
       assert(
         initialPage >= 1 && initialPage <= totalPages,
         'initialPage must be between 1 and totalPages.',
       ),
       assert(siblings >= 0, 'siblings must be non-negative.'),
       _totalPages = totalPages,
       _page = initialPage;

  int _totalPages;
  int _page;

  /// Número de páginas vizinhas exibidas de cada lado da página atual.
  final int siblings;

  /// Número total de páginas (>= 1).
  int get totalPages => _totalPages;

  /// Número da página ativa com base 1 (`1..totalPages`).
  int get page => _page;

  /// Indica se é permitido avançar para a página anterior.
  bool get hasPrevious => _page > 1;

  /// Indica se é permitido avançar para a próxima página.
  bool get hasNext => _page < _totalPages;

  /// Navega para [targetPage] se estiver dentro de `1..totalPages` e for
  /// diferente da página atual. Retorna `true` quando a página mudar.
  bool goTo(int targetPage) {
    if (targetPage < 1 || targetPage > _totalPages || targetPage == _page) {
      return false;
    }
    _page = targetPage;
    notifyListeners();
    return true;
  }

  /// Navega para a página anterior quando [hasPrevious] for `true`.
  bool previous() => hasPrevious ? goTo(_page - 1) : false;

  /// Navega para a próxima página quando [hasNext] for `true`.
  bool next() => hasNext ? goTo(_page + 1) : false;

  /// Atualiza [totalPages] e ajusta a página ativa aos novos limites.
  void updateTotalPages(int newTotalPages) {
    assert(newTotalPages >= 1, 'newTotalPages must be at least 1.');
    if (newTotalPages == _totalPages) {
      return;
    }
    _totalPages = newTotalPages;
    if (_page > _totalPages) {
      _page = _totalPages;
    }
    notifyListeners();
  }

  /// Calcula as entradas de páginas visíveis, usando `null` para representar reticências.
  List<int?> get visiblePages {
    if (_totalPages <= 7) {
      return List<int?>.generate(_totalPages, (index) => index + 1);
    }

    final result = <int?>[1];
    final start = (_page - siblings).clamp(2, _totalPages - 1);
    final end = (_page + siblings).clamp(2, _totalPages - 1);

    if (start > 2) {
      result.add(null);
    }
    for (var i = start; i <= end; i++) {
      result.add(i);
    }
    if (end < _totalPages - 1) {
      result.add(null);
    }
    result.add(_totalPages);
    return result;
  }
}
