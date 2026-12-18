import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/list_horizontal_accessibility.dart';
import 'tabs/list_horizontal_code.dart';
import 'tabs/list_horizontal_overview.dart';
import 'tabs/list_horizontal_storybook.dart';
import 'tabs/list_horizontal_variants.dart';

/// Metadados canônicos de documentação do componente `TrListHorizontal`.
const listHorizontalInfo = ComponentDocumentationInfo(
  title: 'TrListHorizontal',
  description:
      'Seção de lista com rolagem horizontal, cabeçalho opcional com título e '
      'ação "Ver tudo", e quatro presets de proporção controlados por CardSize '
      '(small, medium, large e productTile).',
  componentPath: 'lib/src/components/tr_list_horizontal.dart',
  routePath: 'lista-horizontal',
);

/// Página de documentação do componente `TrListHorizontal`.
final class ListHorizontalPage
    extends ComponentDocumentationPage<TrListHorizontal> {
  /// Cria uma [ListHorizontalPage].
  const ListHorizontalPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => listHorizontalInfo;

  @override
  ComponentOverviewTab<TrListHorizontal> get overview =>
      const ListHorizontalOverview(info: listHorizontalInfo);

  @override
  ComponentVariantsTab<TrListHorizontal> get variants =>
      const ListHorizontalVariants(info: listHorizontalInfo);

  @override
  ComponentCodeTab<TrListHorizontal> get code =>
      const ListHorizontalCode(info: listHorizontalInfo);

  @override
  ComponentAccessibilityTab<TrListHorizontal> get accessibility =>
      const ListHorizontalAccessibility(info: listHorizontalInfo);

  @override
  ComponentStorybookTab<TrListHorizontal> get storybook =>
      const ListHorizontalStorybook(info: listHorizontalInfo);
}
