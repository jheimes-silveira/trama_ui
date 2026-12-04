import 'package:trama_ui/src/iconography/tr_icon_data.dart';

/// Modelo de apresentação para categorias no DS (árvore opcional via items).
/// Para converter CategoryEntity, use o mapper na feature `category`.
class TrCategoryModelView {
  const TrCategoryModelView({
    required this.id,
    required this.label,
    this.slug = '',
    this.imageUrl = '',
    this.icon,
    this.items = const [],
  });

  final String id;
  final String label;
  final String slug;

  /// URL da imagem; se vazia, o orb usa o mesmo *empty state* do grid
  /// de produto.
  final String imageUrl;

  /// Ícone opcional (ex.: chips); o orb raiz prioriza imagem / empty state.
  final TrIconData? icon;

  /// Subcategorias (filhos); vazio = folha.
  final List<TrCategoryModelView> items;
}
