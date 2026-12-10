import 'package:trama_ui/src/components/fading_network_product_image/tr_fading_network_product_image.dart';
import 'package:trama_ui/src/components/product_image_empty/tr_product_image_empty.dart';
import 'package:trama_ui/src/iconography/tr_icon.dart';
import 'package:trama_ui/src/iconography/tr_icons.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';
import 'package:material_ui/material_ui.dart';

class TrProductCard extends StatelessWidget {
  const TrProductCard({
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

  /// Quando `false`, o botão da sacola fica desabilitado (ex.: sem estoque).
  final bool addToCartEnabled;

  final double? cardElevation;

  /// Largura do cache da imagem (otimização de memória).
  final int? imageCacheWidth;

  /// Altura do cache da imagem.
  final int? imageCacheHeight;

  static String _brandForCard(String raw) {
    final t = raw.trim();
    if (t.isEmpty) {
      return '';
    }
    // Simplificamos: apenas removemos tags se houver, ou usamos upper case.
    // Evitamos trHtmlLooksLikeHtml aqui para performance pura.
    return t.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final hasImage = imageUrl != null && imageUrl!.trim().isNotEmpty;
    final showDiscountBadge = discountPercent != null && discountPercent! > 0;
    final bagTap = addToCartEnabled ? (onAddToCart ?? onTap) : null;
    final snippet = descriptionSnippet?.trim();
    final showSnippet = snippet != null && snippet.isNotEmpty;
    final showRating = rating != null && rating! > 0.05;

    return InkWell(
      onTap: onTap,
      borderRadius: ds.borderRadius.md,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: ds.borderRadius.lg,
                boxShadow: [
                  BoxShadow(
                    color: ds.colors.onSurface.withValues(alpha: 0.03),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: ds.borderRadius.lg,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    ColoredBox(
                      color: ds.colors.surfaceContainerHighest.withValues(
                        alpha: 0.4,
                      ),
                      child: hasImage
                          ? TrFadingNetworkProductImage(
                              imageUrl: imageUrl!,
                              fit: BoxFit.cover,
                              cacheWidth: imageCacheWidth,
                              cacheHeight: imageCacheHeight,
                            )
                          : const TrProductImageEmpty(),
                    ),
                    if (showDiscountBadge)
                      Positioned(
                        left: ds.spacing.xs,
                        top: ds.spacing.xs,
                        child: Container(
                          decoration: ShapeDecoration(
                            color: ds.colors.errorContainer,
                            shape: const StadiumBorder(),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          child: Text(
                            '-$discountPercent%',
                            style: ds.typography.labelSmall.copyWith(
                              color: ds.colors.onErrorContainer,
                              fontWeight: FontWeight.w900,
                              fontSize: 10,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(height: ds.spacing.xs),
          if (showOutletTag) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: ShapeDecoration(
                shape: StadiumBorder(
                  side: BorderSide(color: ds.colors.tertiary),
                ),
                color: ds.colors.tertiaryContainer.withValues(alpha: 0.1),
              ),
              child: Text(
                'LIQUIDAÇÃO',
                style: ds.typography.labelSmall.copyWith(
                  color: ds.colors.tertiary,
                  fontWeight: FontWeight.w900,
                  fontSize: 9,
                  letterSpacing: 1,
                ),
              ),
            ),
            SizedBox(height: ds.spacing.xxs),
          ],
          if (brand != null && brand!.trim().isNotEmpty) ...[
            Text(
              _brandForCard(brand!),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: ds.typography.labelLarge.copyWith(
                fontWeight: FontWeight.w800,
                letterSpacing: 0.4,
                color: ds.colors.onSurface,
              ),
            ),
            const SizedBox(height: 2),
          ],
          Text(
            title,
            maxLines:
                2, // Reduzido de 3 para 2 para manter a grade mais alinhada
            overflow: TextOverflow.ellipsis,
            style: ds.typography.bodyMedium.copyWith(
              height: 1.25,
              color: ds.colors.onSurface,
            ),
          ),
          if (showRating) ...[
            SizedBox(height: ds.spacing.xxs),
            Row(
              children: [
                ...List.generate(5, (i) {
                  final filled = rating! > i + 0.25;
                  return TrIcon(
                    TrIcons.star,
                    size: 14,
                    color: filled
                        ? ds.colors.warning
                        : ds.colors.outlineVariant,
                  );
                }),
              ],
            ),
          ],
          SizedBox(height: ds.spacing.xs),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (originalPrice != null &&
                        originalPrice!.trim().isNotEmpty) ...[
                      Text(
                        originalPrice!.trim(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.onSurfaceVariant,
                          decoration: TextDecoration.lineThrough,
                          decorationColor: ds.colors.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 2),
                    ],
                    Text(
                      price,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: ds.typography.titleMedium.copyWith(
                        fontWeight: FontWeight.w800,
                        color: ds.colors.onSurface,
                      ),
                    ),
                    if (installmentText != null &&
                        installmentText!.trim().isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        installmentText!.trim(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.onSurface,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              SizedBox(width: ds.spacing.xs),
              Container(
                decoration: BoxDecoration(
                  color: addToCartEnabled
                      ? ds.colors.primary
                      : ds.colors.surfaceContainerHighest,
                  shape: BoxShape.circle,
                  boxShadow: [
                    if (addToCartEnabled)
                      BoxShadow(
                        color: ds.colors.primary.withValues(alpha: 0.25),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                  ],
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: bagTap,
                    customBorder: const CircleBorder(),
                    child: SizedBox(
                      width: 42,
                      height: 42,
                      child: Center(
                        child: TrIcon(
                          TrIcons.add,
                          size: 20,
                          color: addToCartEnabled
                              ? ds.colors.onPrimary
                              : ds.colors.onSurfaceVariant.withValues(
                                  alpha: 0.45,
                                ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          if (showSnippet) ...[
            SizedBox(height: ds.spacing.xs),
            // Para o snippet na grade, preferimos Text simples para
            // performance. O Store deve garantir que o snippet venha
            // limpo de tags HTML.
            Text(
              snippet,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: ds.typography.bodySmall.copyWith(
                color: ds.colors.onSurfaceVariant,
                height: 1.2,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
