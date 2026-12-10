import 'package:trama_ui/src/components/tr_product_card.dart';
import 'package:material_ui/material_ui.dart';

class TrProductGridItem extends StatelessWidget {
  const TrProductGridItem({
    required this.title,
    required this.price,
    super.key,
    this.imageUrl,
    this.originalPrice,
    this.discountPercent,
    this.brand,
    this.descriptionSnippet,
    this.installmentText,
    this.showOutletTag = false,
    this.rating,
    this.onTap,
    this.onFavoriteTap,
    this.isFavorite = false,
    this.onAddToCart,
    this.addToCartEnabled = true,
    this.cardElevation,
    this.imageCacheWidth,
    this.imageCacheHeight,
  });

  final String title;
  final String price;
  final String? imageUrl;
  final String? originalPrice;
  final int? discountPercent;
  final String? brand;
  final String? descriptionSnippet;
  final String? installmentText;
  final bool showOutletTag;
  final double? rating;
  final VoidCallback? onTap;
  final VoidCallback? onFavoriteTap;
  final bool isFavorite;
  final VoidCallback? onAddToCart;
  final bool addToCartEnabled;
  final double? cardElevation;

  /// Largura do cache da imagem (otimização de memória).
  final int? imageCacheWidth;

  /// Altura do cache da imagem.
  final int? imageCacheHeight;

  @override
  Widget build(BuildContext context) {
    return TrProductCard(
      title: title,
      price: price,
      imageUrl: imageUrl,
      originalPrice: originalPrice,
      discountPercent: discountPercent,
      brand: brand,
      descriptionSnippet: descriptionSnippet,
      installmentText: installmentText,
      showOutletTag: showOutletTag,
      rating: rating,
      onTap: onTap,
      onFavoriteTap: onFavoriteTap,
      isFavorite: isFavorite,
      onAddToCart: onAddToCart,
      addToCartEnabled: addToCartEnabled,
      cardElevation: cardElevation,
      imageCacheWidth: imageCacheWidth,
      imageCacheHeight: imageCacheHeight,
    );
  }
}
