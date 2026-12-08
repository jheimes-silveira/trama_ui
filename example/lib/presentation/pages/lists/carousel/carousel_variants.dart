import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrCarouselSlider].
class CarouselVariantsPage extends StatelessWidget {
  /// Creates a [CarouselVariantsPage].
  const CarouselVariantsPage({super.key});

  Widget _banner(TrTheme ds, String title, Color color, Color onColor) {
    return Container(
      color: color,
      alignment: Alignment.center,
      child: Text(
        title,
        textAlign: TextAlign.center,
        style: ds.typography.titleLarge.copyWith(color: onColor),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrCarouselSlider — Variantes',
      description:
          'Quantidade de itens, overlay de texto e comportamento de auto-play.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Item Único (sem auto-play)',
            description:
                'Com um item não há auto-play, dots nem rotação — apenas o banner estático.',
            child: TrCard(
              child: TrCarouselSlider(
                items: <Widget>[
                  _banner(
                    ds,
                    'Banner Único',
                    ds.colors.primaryContainer,
                    ds.colors.onPrimaryContainer,
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Múltiplos Itens com Dots',
            description:
                'A partir de 2 itens o auto-play é habilitado e o indicador de dots aparece.',
            child: TrCard(
              child: TrCarouselSlider(
                items: <Widget>[
                  _banner(
                    ds,
                    'Slide 1',
                    ds.colors.primaryContainer,
                    ds.colors.onPrimaryContainer,
                  ),
                  _banner(
                    ds,
                    'Slide 2',
                    ds.colors.secondaryContainer,
                    ds.colors.onSecondaryContainer,
                  ),
                  _banner(
                    ds,
                    'Slide 3',
                    ds.colors.tertiaryContainer,
                    ds.colors.onTertiaryContainer,
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Com Overlay de Texto',
            description: 'Headline e subhead sobre um gradiente de contraste.',
            child: TrCard(
              child: TrCarouselSlider(
                headline: 'Oferta da Semana',
                subhead: 'Até 40% de desconto em serviços contábeis',
                items: <Widget>[
                  _banner(
                    ds,
                    '',
                    ds.colors.primary,
                    ds.colors.onPrimary,
                  ),
                  _banner(
                    ds,
                    '',
                    ds.colors.secondary,
                    ds.colors.onSecondary,
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Variantes',
            description: 'Combinações suportadas pelo construtor.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'items (1)',
                  description: 'Banner estático, sem auto-play nem dots.',
                ),
                VariantItem(
                  name: 'items (2+)',
                  description: 'Rotação automática com indicador de dots.',
                ),
                VariantItem(
                  name: 'headline + subhead',
                  description: 'Overlay de texto com gradiente de contraste.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
