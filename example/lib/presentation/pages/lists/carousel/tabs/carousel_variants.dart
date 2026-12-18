import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Variantes da documentação de `TrCarouselSlider`.
final class CarouselVariants extends ComponentVariantsTab<TrCarouselSlider> {
  /// Cria uma [CarouselVariants].
  const CarouselVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrCarouselSlider>> get variants => [
    DocumentationVariant<TrCarouselSlider>(
      name: 'Múltiplos slides com overlay completo',
      description:
          'Ativa paginação infinita, auto-play a cada 5s, indicadores de ponto '
          'animados e gradiente scrim com headline e subhead.',
      example: DocumentationExample<TrCarouselSlider>(
        title: 'Com headline e subhead',
        description:
            'Três slides com contraste garantido pelo gradiente scrim.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrCarouselSlider(
            headline: 'Lançamentos da Semana',
            subhead: 'Confira as novidades selecionadas pela curadoria',
            items: [
              ColoredBox(color: ds.colors.primary),
              ColoredBox(color: ds.colors.secondary),
              ColoredBox(color: ds.colors.tertiary),
            ],
          );
        },
      ),
    ),
    DocumentationVariant<TrCarouselSlider>(
      name: 'Sem overlay de texto',
      description:
          'Quando headline e subhead são omitidos ou vazios, o gradiente '
          'scrim não é renderizado e os slides exibem seu conteúdo puro.',
      example: DocumentationExample<TrCarouselSlider>(
        title: 'Somente conteúdo visual',
        description: 'Ideal para banners que já possuem tipografia embarcada.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrCarouselSlider(
            items: [
              Container(
                color: ds.colors.primaryContainer,
                alignment: Alignment.center,
                child: Text(
                  'Banner Promocional 1',
                  style: ds.typography.titleMedium.copyWith(
                    color: ds.colors.onPrimaryContainer,
                  ),
                ),
              ),
              Container(
                color: ds.colors.secondaryContainer,
                alignment: Alignment.center,
                child: Text(
                  'Banner Promocional 2',
                  style: ds.typography.titleMedium.copyWith(
                    color: ds.colors.onSecondaryContainer,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    ),
    DocumentationVariant<TrCarouselSlider>(
      name: 'Slide único (estático)',
      description:
          'Com apenas 1 item, o auto-play não é iniciado e a barra de pontos '
          'é ocultada automaticamente.',
      example: DocumentationExample<TrCarouselSlider>(
        title: 'Item único',
        description: 'Comporta-se como um banner hero estático de 180px.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrCarouselSlider(
            headline: 'Frete Grátis Hoje',
            items: [ColoredBox(color: ds.colors.primary)],
          );
        },
      ),
    ),
  ];
}
