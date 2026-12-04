import 'package:cached_network_image/cached_network_image.dart';
import 'package:trama_ui/src/components/product_image_empty/tr_product_image_empty.dart';
import 'package:flutter/material.dart';

class TrFadingNetworkProductImage extends StatelessWidget {
  const TrFadingNetworkProductImage({
    required this.imageUrl,
    super.key,
    this.width = double.infinity,
    this.height = double.infinity,
    this.fit = BoxFit.contain,
    this.cacheWidth,
    this.cacheHeight,
  });

  static const Duration _fadeDuration = Duration(milliseconds: 320);

  final String imageUrl;
  final double width;
  final double height;
  final BoxFit fit;

  /// Largura do cache em pixels lógicos.
  /// Reduz drasticamente o uso de memória e GPU.
  final int? cacheWidth;

  /// Altura do cache em pixels lógicos.
  final int? cacheHeight;

  @override
  Widget build(BuildContext context) {
    final url = imageUrl.trim();
    if (url.isEmpty) {
      return TrProductImageEmpty(width: width, height: height);
    }

    return CachedNetworkImage(
      imageUrl: url,
      fit: fit,
      width: width,
      height: height,
      memCacheWidth: cacheWidth,
      memCacheHeight: cacheHeight,
      maxWidthDiskCache: cacheWidth != null ? cacheWidth! * 2 : null,
      maxHeightDiskCache: cacheHeight != null ? cacheHeight! * 2 : null,
      fadeInDuration: _fadeDuration,
      fadeOutDuration: _fadeDuration,
      placeholder: (context, url) => TrProductImageEmpty(
        width: width,
        height: height,
      ),
      errorWidget: (context, url, error) => TrProductImageEmpty(
        width: width,
        height: height,
      ),
    );
  }
}
