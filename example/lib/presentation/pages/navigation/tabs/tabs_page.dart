import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/tabs_accessibility.dart';
import 'tabs/tabs_code.dart';
import 'tabs/tabs_overview.dart';
import 'tabs/tabs_storybook.dart';
import 'tabs/tabs_variants.dart';

/// Metadados canônicos de documentação do componente `TrTabs`.
const tabsInfo = ComponentDocumentationInfo(
  title: 'TrTabs',
  description:
      'Contêiner de navegação por abas com suporte a abas habilitadas ou '
      'desabilitadas, indicador ativo animado, controle externo via '
      'TrTabsController e navegação por teclado (setas, Home e End).',
  componentPath: 'lib/src/components/tabs/tr_tabs.dart',
  routePath: 'components/navigation/tabs',
);

/// Página de documentação do componente `TrTabs`.
final class TabsPage extends ComponentDocumentationPage<TrTabs> {
  /// Cria uma [TabsPage].
  const TabsPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => tabsInfo;

  @override
  ComponentOverviewTab<TrTabs> get overview =>
      const TabsOverview(info: tabsInfo);

  @override
  ComponentVariantsTab<TrTabs> get variants =>
      const TabsVariants(info: tabsInfo);

  @override
  ComponentCodeTab<TrTabs> get code => const TabsCode(info: tabsInfo);

  @override
  ComponentAccessibilityTab<TrTabs> get accessibility =>
      const TabsAccessibility(info: tabsInfo);

  @override
  ComponentStorybookTab<TrTabs> get storybook =>
      const TabsStorybook(info: tabsInfo);
}
