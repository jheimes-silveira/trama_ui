import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';
import 'fading_network_product_image_safe_preview.dart';

/// Variants showcase for [TrFadingNetworkProductImage].
class FadingNetworkProductImageVariantsPage extends StatelessWidget {
  /// Creates a [FadingNetworkProductImageVariantsPage].
  const FadingNetworkProductImageVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrFadingNetworkProductImage — Variantes',
      description:
          'Estados de carregamento, ajustes de encaixe e proporções do card.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Estado Carregado (fade-in)',
            description: 'Imagem visível após o fade de 320ms.',
            child: TrCard(
              child: Center(
                child: SizedBox(
                  width: 220,
                  height: 180,
                  child: const FadingNetworkProductImageSafePreview(),
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'Placeholder de Carregamento',
            description: 'Exibe o empty state enquanto a rede responde.',
            child: TrCard(
              child: Center(
                child: SizedBox(
                  width: 220,
                  height: 180,
                  child: const FadingNetworkProductImageSafePreview(
                    state: ProductImageFadeState.loading,
                  ),
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'Falha de Carregamento',
            description: 'O errorWidget reutiliza o empty state.',
            child: TrCard(
              child: Center(
                child: SizedBox(
                  width: 220,
                  height: 180,
                  child: const FadingNetworkProductImageSafePreview(
                    state: ProductImageFadeState.error,
                  ),
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'Encaixe (BoxFit)',
            description:
                'fit: contain preserva a proporção; cover preenche a área.',
            child: TrCard(
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: Column(
                      children: <Widget>[
                        const SizedBox(
                          width: 120,
                          height: 120,
                          child: FadingNetworkProductImageSafePreview(
                            fit: BoxFit.contain,
                          ),
                        ),
                        SizedBox(height: ds.spacing.xs),
                        Text(
                          'contain',
                          style: ds.typography.labelSmall.copyWith(
                            color: ds.colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      children: <Widget>[
                        const SizedBox(
                          width: 120,
                          height: 120,
                          child: FadingNetworkProductImageSafePreview(),
                        ),
                        SizedBox(height: ds.spacing.xs),
                        Text(
                          'cover',
                          style: ds.typography.labelSmall.copyWith(
                            color: ds.colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Variantes',
            description: 'Configurações suportadas pelo componente.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'imageUrl vazia',
                  description: 'Cai direto no TrProductImageEmpty.',
                ),
                VariantItem(
                  name: 'Carregando',
                  description: 'Placeholder com fade de 320ms.',
                ),
                VariantItem(
                  name: 'Erro',
                  description: 'errorWidget reutiliza o empty state.',
                ),
                VariantItem(
                  name: 'cacheWidth/Height',
                  description: 'Reduz memória em listas longas.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
