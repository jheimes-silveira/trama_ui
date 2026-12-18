import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/app_bar_accessibility.dart';
import 'tabs/app_bar_code.dart';
import 'tabs/app_bar_overview.dart';
import 'tabs/app_bar_storybook.dart';
import 'tabs/app_bar_variants.dart';

/// Metadados canônicos de documentação do componente `TrHeader` (App Bar).
const appBarInfo = ComponentDocumentationInfo(
  title: 'TrHeader (App Bar)',
  description:
      'Cabeçalho superior com variantes raiz (título à esquerda + ações) e '
      'aninhada (voltar, título central e ações). Substitui o antigo TrAppBar '
      'e herda cores, tipografia e espaçamentos do TrTheme.',
  componentPath: 'lib/src/components/header/tr_header.dart',
  routePath: 'components/navigation/app-bar',
);

/// Página de documentação do componente `TrHeader` (App Bar).
final class AppBarPage extends ComponentDocumentationPage<TrHeader> {
  /// Cria uma [AppBarPage].
  const AppBarPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => appBarInfo;

  @override
  ComponentOverviewTab<TrHeader> get overview =>
      const AppBarOverview(info: appBarInfo);

  @override
  ComponentVariantsTab<TrHeader> get variants =>
      const AppBarVariants(info: appBarInfo);

  @override
  ComponentCodeTab<TrHeader> get code => const AppBarCode(info: appBarInfo);

  @override
  ComponentAccessibilityTab<TrHeader> get accessibility =>
      const AppBarAccessibility(info: appBarInfo);

  @override
  ComponentStorybookTab<TrHeader> get storybook =>
      const AppBarStorybook(info: appBarInfo);
}
