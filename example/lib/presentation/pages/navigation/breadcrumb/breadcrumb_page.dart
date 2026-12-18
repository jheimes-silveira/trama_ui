import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/breadcrumb_accessibility.dart';
import 'tabs/breadcrumb_code.dart';
import 'tabs/breadcrumb_overview.dart';
import 'tabs/breadcrumb_storybook.dart';
import 'tabs/breadcrumb_variants.dart';

/// Metadados canônicos de documentação do componente `TrBreadcrumb`.
const breadcrumbInfo = ComponentDocumentationInfo(
  title: 'TrBreadcrumb',
  description:
      'Trilha hierárquica de navegação com suporte a separadores customizados, '
      'itens intermediários recolhidos em TrPopover e callbacks individuais por '
      'nível.',
  componentPath: 'lib/src/components/breadcrumb/tr_breadcrumb.dart',
  routePath: 'components/navigation/breadcrumb',
);

/// Página de documentação do componente `TrBreadcrumb`.
final class BreadcrumbPage extends ComponentDocumentationPage<TrBreadcrumb> {
  /// Cria uma [BreadcrumbPage].
  const BreadcrumbPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => breadcrumbInfo;

  @override
  ComponentOverviewTab<TrBreadcrumb> get overview =>
      const BreadcrumbOverview(info: breadcrumbInfo);

  @override
  ComponentVariantsTab<TrBreadcrumb> get variants =>
      const BreadcrumbVariants(info: breadcrumbInfo);

  @override
  ComponentCodeTab<TrBreadcrumb> get code =>
      const BreadcrumbCode(info: breadcrumbInfo);

  @override
  ComponentAccessibilityTab<TrBreadcrumb> get accessibility =>
      const BreadcrumbAccessibility(info: breadcrumbInfo);

  @override
  ComponentStorybookTab<TrBreadcrumb> get storybook =>
      const BreadcrumbStorybook(info: breadcrumbInfo);
}
