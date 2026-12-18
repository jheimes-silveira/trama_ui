import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/bottom_navigation_bar_accessibility.dart';
import 'tabs/bottom_navigation_bar_code.dart';
import 'tabs/bottom_navigation_bar_overview.dart';
import 'tabs/bottom_navigation_bar_storybook.dart';
import 'tabs/bottom_navigation_bar_variants.dart';

/// Metadados canônicos de documentação do componente `TrBottomNavigationBar`.
const bottomNavigationBarInfo = ComponentDocumentationInfo(
  title: 'TrBottomNavigationBar',
  description:
      'Barra de navegação inferior adaptada ao TrTheme com suporte a safe area, '
      'ícones ativos/inativos via TrIcon, indicador animado de seleção e '
      'semântica nativa por destino.',
  componentPath:
      'lib/src/components/bottom_navigation_bar/tr_bottom_navigation_bar.dart',
  routePath: 'components/navigation/bottom-navigation-bar',
);

/// Página de documentação do componente `TrBottomNavigationBar`.
final class BottomNavigationBarPage
    extends ComponentDocumentationPage<TrBottomNavigationBar> {
  /// Cria uma [BottomNavigationBarPage].
  const BottomNavigationBarPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => bottomNavigationBarInfo;

  @override
  ComponentOverviewTab<TrBottomNavigationBar> get overview =>
      const BottomNavigationBarOverview(info: bottomNavigationBarInfo);

  @override
  ComponentVariantsTab<TrBottomNavigationBar> get variants =>
      const BottomNavigationBarVariants(info: bottomNavigationBarInfo);

  @override
  ComponentCodeTab<TrBottomNavigationBar> get code =>
      const BottomNavigationBarCode(info: bottomNavigationBarInfo);

  @override
  ComponentAccessibilityTab<TrBottomNavigationBar> get accessibility =>
      const BottomNavigationBarAccessibility(info: bottomNavigationBarInfo);

  @override
  ComponentStorybookTab<TrBottomNavigationBar> get storybook =>
      const BottomNavigationBarStorybook(info: bottomNavigationBarInfo);
}
