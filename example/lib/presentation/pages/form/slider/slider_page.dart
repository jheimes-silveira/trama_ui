import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/slider_accessibility.dart';
import 'tabs/slider_code.dart';
import 'tabs/slider_overview.dart';
import 'tabs/slider_storybook.dart';
import 'tabs/slider_variants.dart';

/// Metadados canônicos de documentação do componente `TrSlider`.
const sliderInfo = ComponentDocumentationInfo(
  title: 'TrSlider',
  description:
      'Controle deslizante contínuo ou discreto com suporte a limites '
      '[min..max], marcas de passo, navegação por teclado e herança completa '
      'de tokens visuais do TrTheme.',
  componentPath: 'lib/src/components/slider/tr_slider.dart',
  routePath: 'components/form/slider',
);

/// Página de documentação do componente `TrSlider`.
final class SliderPage extends ComponentDocumentationPage<TrSlider> {
  /// Cria uma [SliderPage].
  const SliderPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => sliderInfo;

  @override
  ComponentOverviewTab<TrSlider> get overview =>
      const SliderOverview(info: sliderInfo);

  @override
  ComponentVariantsTab<TrSlider> get variants =>
      const SliderVariants(info: sliderInfo);

  @override
  ComponentCodeTab<TrSlider> get code => const SliderCode(info: sliderInfo);

  @override
  ComponentAccessibilityTab<TrSlider> get accessibility =>
      const SliderAccessibility(info: sliderInfo);

  @override
  ComponentStorybookTab<TrSlider> get storybook =>
      const SliderStorybook(info: sliderInfo);
}
