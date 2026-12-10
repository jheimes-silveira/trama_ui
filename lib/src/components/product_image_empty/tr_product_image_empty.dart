import 'dart:math' as math;

import 'package:trama_ui/trama_ui.dart' show TrProductCard;
import 'package:trama_ui/src/components/components.dart' show TrProductCard;
import 'package:trama_ui/src/components/tr_product_card.dart'
    show TrProductCard;
import 'package:trama_ui/src/iconography/tr_icon.dart';
import 'package:trama_ui/src/iconography/tr_icons.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Ilustração de *empty state* para produto sem imagem
/// ou com falha de carregamento.
///
/// Mesmo asset e comportamento de [TrProductCard]
/// (`BoxFit.cover` no retângulo).
class TrProductImageEmpty extends StatelessWidget {
  const TrProductImageEmpty({
    super.key,
    this.width = double.infinity,
    this.height = double.infinity,
  });

  static const String assetPath = 'assets/ds/product_image_empty_state.png';

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final side = math.max(1, math.min(width, height));

    return SizedBox(
      width: width,
      height: height,
      child: ClipRRect(
        borderRadius: TrTheme.of(context).borderRadius.sm,
        child: ColoredBox(
          color: ds.colors.surfaceContainerHighest,
          child: Image.asset(
            assetPath,
            package: 'trama_ui',
            fit: BoxFit.cover,
            width: width,
            height: height,
            semanticLabel: 'Sem imagem do produto',
            errorBuilder: (_, _, _) {
              return Center(
                child: TrIcon(
                  TrIcons.bag,
                  color: ds.colors.onSurfaceVariant,
                  size: side * 0.22,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
