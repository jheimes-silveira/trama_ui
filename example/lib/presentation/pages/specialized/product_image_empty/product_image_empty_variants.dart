import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrProductImageEmpty].
class ProductImageEmptyVariantsPage extends StatelessWidget {
  /// Creates a [ProductImageEmptyVariantsPage].
  const ProductImageEmptyVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrProductImageEmpty — Variantes',
      description: 'Proporções comuns em que o empty state é reservado.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Quadrado (grade)',
            description: 'Proporção 1:1 usada nos cards de catálogo.',
            child: TrCard(
              child: Center(
                child: SizedBox(
                  width: 160,
                  height: 160,
                  child: const TrProductImageEmpty(),
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'Retrato (ficha)',
            description: 'Proporção vertical usada na página do produto.',
            child: TrCard(
              child: Center(
                child: SizedBox(
                  width: 160,
                  height: 220,
                  child: const TrProductImageEmpty(),
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'Largo (banner)',
            description: 'Proporção horizontal para faixas e destaques.',
            child: TrCard(
              child: SizedBox(
                width: double.infinity,
                height: 120,
                child: const TrProductImageEmpty(),
              ),
            ),
          ),
          ComponentSection(
            title: 'Largura/Altura Infinitas (padrão)',
            description:
                'Sem restrição, expande para preencher o espaço do pai.',
            child: TrCard(
              child: SizedBox(
                height: 140,
                child: Row(
                  children: <Widget>[
                    Expanded(child: const TrProductImageEmpty()),
                    SizedBox(width: ds.spacing.sm),
                    Expanded(child: const TrProductImageEmpty()),
                  ],
                ),
              ),
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Variantes',
            description: 'Configurações suportadas pelo componente.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'Quadrado',
                  description: 'Grade de produtos.',
                ),
                VariantItem(
                  name: 'Retrato',
                  description: 'Ficha do produto.',
                ),
                VariantItem(
                  name: 'Largo',
                  description: 'Banners e faixas.',
                ),
                VariantItem(
                  name: 'Flexível',
                  description: 'Preenche o espaço do pai.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
