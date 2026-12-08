import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';
import 'fading_network_product_image_safe_preview.dart';

/// Overview and interactive playground for [TrFadingNetworkProductImage].
class FadingNetworkProductImageOverviewPage extends StatefulWidget {
  /// Creates a [FadingNetworkProductImageOverviewPage].
  const FadingNetworkProductImageOverviewPage({super.key});

  @override
  State<FadingNetworkProductImageOverviewPage> createState() =>
      _FadingNetworkProductImageOverviewPageState();
}

class _FadingNetworkProductImageOverviewPageState
    extends State<FadingNetworkProductImageOverviewPage> {
  ProductImageFadeState _state = ProductImageFadeState.loaded;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrFadingNetworkProductImage',
      description:
          'Imagem de produto carregada da rede com fade-in de 320ms. Enquanto '
          'carrega (ou se falhar), exibe TrProductImageEmpty como placeholder. '
          'URL vazia também cai no empty state. Depende de rede; neste preview '
          'é exibido um fallback visual seguro.',
      componentPath:
          'lib/src/components/fading_network_product_image/'
          'tr_fading_network_product_image.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description: 'Simule os estados de carregamento da imagem.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: <Widget>[
                      for (final state in ProductImageFadeState.values)
                        TrButton(
                          label: state.name,
                          variant: _state == state
                              ? TrButtonVariant.primary
                              : TrButtonVariant.outline,
                          onPressed: () => setState(() => _state = state),
                        ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.md),
                  Center(
                    child: SizedBox(
                      width: 220,
                      height: 180,
                      child: FadingNetworkProductImageSafePreview(
                        state: _state,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Onde usar e onde não usar',
            description:
                'Diretrizes para imagens de produto carregadas da rede.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Defina largura e altura para evitar saltos de layout',
                  description:
                      'O fade fica fluido e a grade não pula quando a imagem carrega.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use cacheWidth/cacheHeight em listas longas',
                  description:
                      'Reduz memória e GPU em grades com muitos produtos.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Trate URL vazia como ausência de imagem',
                  description:
                      'O componente já cai no empty state quando imageUrl é vazia.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use para imagens locais',
                  description:
                      'Para assets empacotados, use Image.asset diretamente.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não ignore o placeholder de erro',
                  description:
                      'O empty state é o sinal visual de que a imagem não pôde ser carregada.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Exemplos em Situações Reais',
            description: 'Card de produto com imagem carregada da rede.',
            child: TrCard(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const SizedBox(
                    width: 96,
                    height: 96,
                    child: FadingNetworkProductImageSafePreview(),
                  ),
                  SizedBox(width: ds.spacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          'Fone Bluetooth X2',
                          style: ds.typography.titleSmall.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: ds.spacing.xxs),
                        Text(
                          'R\$ 249,90',
                          style: ds.typography.bodyMedium.copyWith(
                            color: ds.colors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
