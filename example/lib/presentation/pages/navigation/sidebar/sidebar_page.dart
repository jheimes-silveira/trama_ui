import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/sidebar_accessibility.dart';
import 'tabs/sidebar_code.dart';
import 'tabs/sidebar_overview.dart';
import 'tabs/sidebar_storybook.dart';
import 'tabs/sidebar_variants.dart';

/// Metadados canônicos de documentação do componente `TrSidebar`.
const sidebarInfo = ComponentDocumentationInfo(
  title: 'TrSidebar',
  description:
      'Barra lateral de navegação responsiva com grupos recolhíveis, busca '
      'integrada, utilitários, perfil do usuário, subníveis (panel ou inline) '
      'e controle via TrSidebarController.',
  componentPath: 'lib/src/components/sidebar/tr_sidebar.dart',
  routePath: 'components/navigation/sidebar',
);

/// Página de documentação do componente `TrSidebar`.
final class SidebarPage extends ComponentDocumentationPage<TrSidebar> {
  /// Cria uma [SidebarPage].
  const SidebarPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => sidebarInfo;

  @override
  ComponentOverviewTab<TrSidebar> get overview =>
      const SidebarOverview(info: sidebarInfo);

  @override
  ComponentVariantsTab<TrSidebar> get variants =>
      const SidebarVariants(info: sidebarInfo);

  @override
  ComponentCodeTab<TrSidebar> get code => const SidebarCode(info: sidebarInfo);

  @override
  ComponentAccessibilityTab<TrSidebar> get accessibility =>
      const SidebarAccessibility(info: sidebarInfo);

  @override
  ComponentStorybookTab<TrSidebar> get storybook =>
      const SidebarStorybook(info: sidebarInfo);
}
