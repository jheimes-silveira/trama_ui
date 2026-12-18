import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/header_accessibility.dart';
import 'tabs/header_code.dart';
import 'tabs/header_overview.dart';
import 'tabs/header_storybook.dart';
import 'tabs/header_variants.dart';

/// Metadados canônicos de documentação do componente `TrHeader`.
const headerInfo = ComponentDocumentationInfo(
  title: 'TrHeader',
  description:
      'Cabeçalho de navegação superior com layouts raiz (título à esquerda + '
      'sufixos) e aninhado (título centralizado + prefixos + sufixos). '
      'Implementa PreferredSizeWidget e herda tokens do TrTheme.',
  componentPath: 'lib/src/components/header/tr_header.dart',
  routePath: 'components/navigation/header',
);

/// Página de documentação do componente `TrHeader`.
final class HeaderPage extends ComponentDocumentationPage<TrHeader> {
  /// Cria uma [HeaderPage].
  const HeaderPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => headerInfo;

  @override
  ComponentOverviewTab<TrHeader> get overview =>
      const HeaderOverview(info: headerInfo);

  @override
  ComponentVariantsTab<TrHeader> get variants =>
      const HeaderVariants(info: headerInfo);

  @override
  ComponentCodeTab<TrHeader> get code => const HeaderCode(info: headerInfo);

  @override
  ComponentAccessibilityTab<TrHeader> get accessibility =>
      const HeaderAccessibility(info: headerInfo);

  @override
  ComponentStorybookTab<TrHeader> get storybook =>
      const HeaderStorybook(info: headerInfo);
}
