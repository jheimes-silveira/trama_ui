import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/carousel_accessibility.dart';
import 'tabs/carousel_code.dart';
import 'tabs/carousel_overview.dart';
import 'tabs/carousel_storybook.dart';
import 'tabs/carousel_variants.dart';

/// Metadados canônicos de documentação do componente `TrCarouselSlider`.
const carouselInfo = ComponentDocumentationInfo(
  title: 'TrCarouselSlider',
  description:
      'Carrossel de destaques com paginação infinita, auto-play de 5 segundos, '
      'indicadores de ponto animados e sobreposição opcional de título e '
      'subtítulo com gradiente scrim herdado do TrTheme.',
  componentPath: 'lib/src/components/tr_carousel_slider.dart',
  routePath: 'carrossel',
);

/// Página de documentação do componente `TrCarouselSlider`.
final class CarouselPage extends ComponentDocumentationPage<TrCarouselSlider> {
  /// Cria uma [CarouselPage].
  const CarouselPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => carouselInfo;

  @override
  ComponentOverviewTab<TrCarouselSlider> get overview =>
      const CarouselOverview(info: carouselInfo);

  @override
  ComponentVariantsTab<TrCarouselSlider> get variants =>
      const CarouselVariants(info: carouselInfo);

  @override
  ComponentCodeTab<TrCarouselSlider> get code =>
      const CarouselCode(info: carouselInfo);

  @override
  ComponentAccessibilityTab<TrCarouselSlider> get accessibility =>
      const CarouselAccessibility(info: carouselInfo);

  @override
  ComponentStorybookTab<TrCarouselSlider> get storybook =>
      const CarouselStorybook(info: carouselInfo);
}
