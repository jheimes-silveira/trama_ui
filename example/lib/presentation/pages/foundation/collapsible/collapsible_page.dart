import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/collapsible_accessibility.dart';
import 'tabs/collapsible_code.dart';
import 'tabs/collapsible_overview.dart';
import 'tabs/collapsible_storybook.dart';
import 'tabs/collapsible_variants.dart';

/// Metadados canônicos de documentação do componente `TrCollapsible`.
const collapsibleInfo = ComponentDocumentationInfo(
  title: 'TrCollapsible',
  description:
      'Primitiva de animação que expande e recolhe suavemente a extensão '
      'vertical ou horizontal de um filho entre 0.0 e 1.0, excluindo foco e '
      'semântica quando totalmente recolhido e respeitando preferência de '
      'movimento reduzido.',
  componentPath: 'lib/src/components/collapsible/tr_collapsible.dart',
  routePath: 'components/foundation/collapsible',
);

/// Página de documentação do componente `TrCollapsible`.
final class CollapsiblePage extends ComponentDocumentationPage<TrCollapsible> {
  /// Cria uma [CollapsiblePage].
  const CollapsiblePage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => collapsibleInfo;

  @override
  ComponentOverviewTab<TrCollapsible> get overview =>
      const CollapsibleOverview(info: collapsibleInfo);

  @override
  ComponentVariantsTab<TrCollapsible> get variants =>
      const CollapsibleVariants(info: collapsibleInfo);

  @override
  ComponentCodeTab<TrCollapsible> get code =>
      const CollapsibleCode(info: collapsibleInfo);

  @override
  ComponentAccessibilityTab<TrCollapsible> get accessibility =>
      const CollapsibleAccessibility(info: collapsibleInfo);

  @override
  ComponentStorybookTab<TrCollapsible> get storybook =>
      const CollapsibleStorybook(info: collapsibleInfo);
}
