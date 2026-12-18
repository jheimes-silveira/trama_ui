import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/scaffold_accessibility.dart';
import 'tabs/scaffold_code.dart';
import 'tabs/scaffold_overview.dart';
import 'tabs/scaffold_storybook.dart';
import 'tabs/scaffold_variants.dart';

/// Metadados canônicos de documentação do componente `TrScaffold`.
const scaffoldInfo = ComponentDocumentationInfo(
  title: 'TrScaffold',
  description:
      'Scaffold estrutural de página que combina slots de layout (header, '
      'child/body, sidebar, footer) com appBars sincronizadas com rolagem, '
      'fixedBottomBar, bottomNavigationBar, drawer e endDrawer, herdando '
      'superfícies e espaçamentos do TrTheme.',
  componentPath: 'lib/src/components/scaffold/tr_scaffold.dart',
  routePath: 'components/layout/scaffold',
);

/// Página de documentação do componente `TrScaffold`.
final class ScaffoldPage extends ComponentDocumentationPage<TrScaffold> {
  /// Cria uma [ScaffoldPage].
  const ScaffoldPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => scaffoldInfo;

  @override
  ComponentOverviewTab<TrScaffold> get overview =>
      const ScaffoldOverview(info: scaffoldInfo);

  @override
  ComponentVariantsTab<TrScaffold> get variants =>
      const ScaffoldVariants(info: scaffoldInfo);

  @override
  ComponentCodeTab<TrScaffold> get code =>
      const ScaffoldCode(info: scaffoldInfo);

  @override
  ComponentAccessibilityTab<TrScaffold> get accessibility =>
      const ScaffoldAccessibility(info: scaffoldInfo);

  @override
  ComponentStorybookTab<TrScaffold> get storybook =>
      const ScaffoldStorybook(info: scaffoldInfo);
}
