import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/pagination_accessibility.dart';
import 'tabs/pagination_code.dart';
import 'tabs/pagination_overview.dart';
import 'tabs/pagination_storybook.dart';
import 'tabs/pagination_variants.dart';

/// Metadados canônicos de documentação do componente `TrPagination`.
const paginationInfo = ComponentDocumentationInfo(
  title: 'TrPagination',
  description:
      'Barra de navegação por páginas baseada em TrPaginationController, '
      'TrPaginationStyle e TrLocalizations, com limites estritos (1..totalPages), '
      'reticências automáticas e botões de anterior/próxima.',
  componentPath: 'lib/src/components/pagination/tr_pagination.dart',
  routePath: 'components/navigation/pagination',
);

/// Página de documentação do componente `TrPagination`.
final class PaginationPage extends ComponentDocumentationPage<TrPagination> {
  /// Cria uma [PaginationPage].
  const PaginationPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => paginationInfo;

  @override
  ComponentOverviewTab<TrPagination> get overview =>
      const PaginationOverview(info: paginationInfo);

  @override
  ComponentVariantsTab<TrPagination> get variants =>
      const PaginationVariants(info: paginationInfo);

  @override
  ComponentCodeTab<TrPagination> get code =>
      const PaginationCode(info: paginationInfo);

  @override
  ComponentAccessibilityTab<TrPagination> get accessibility =>
      const PaginationAccessibility(info: paginationInfo);

  @override
  ComponentStorybookTab<TrPagination> get storybook =>
      const PaginationStorybook(info: paginationInfo);
}
