import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/search_field_accessibility.dart';
import 'tabs/search_field_code.dart';
import 'tabs/search_field_overview.dart';
import 'tabs/search_field_storybook.dart';
import 'tabs/search_field_variants.dart';

/// Metadados canônicos de documentação do componente `TrSearchField`.
const searchFieldInfo = ComponentDocumentationInfo(
  title: 'TrSearchField',
  description:
      'Campo de busca em formato pílula com ícone de lupa em destaque, sombra '
      'suave e borda de foco derivada dos tokens do TrTheme. Suporta digitação '
      'direta ou modo somente leitura como gatilho de tela de pesquisa.',
  componentPath: 'lib/src/components/tr_search_field.dart',
  routePath: 'campo-busca',
);

/// Página de documentação do componente `TrSearchField`.
final class SearchFieldPage extends ComponentDocumentationPage<TrSearchField> {
  /// Cria uma [SearchFieldPage].
  const SearchFieldPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => searchFieldInfo;

  @override
  ComponentOverviewTab<TrSearchField> get overview =>
      const SearchFieldOverview(info: searchFieldInfo);

  @override
  ComponentVariantsTab<TrSearchField> get variants =>
      const SearchFieldVariants(info: searchFieldInfo);

  @override
  ComponentCodeTab<TrSearchField> get code =>
      const SearchFieldCode(info: searchFieldInfo);

  @override
  ComponentAccessibilityTab<TrSearchField> get accessibility =>
      const SearchFieldAccessibility(info: searchFieldInfo);

  @override
  ComponentStorybookTab<TrSearchField> get storybook =>
      const SearchFieldStorybook(info: searchFieldInfo);
}
