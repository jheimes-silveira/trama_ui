import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/portal_accessibility.dart';
import 'tabs/portal_code.dart';
import 'tabs/portal_overview.dart';
import 'tabs/portal_storybook.dart';
import 'tabs/portal_variants.dart';

/// Metadados canônicos de documentação do componente `TrPortal`.
const portalInfo = ComponentDocumentationInfo(
  title: 'TrPortal',
  description:
      'Primitiva de overlay ancorado que renderiza conteúdo flutuante sobre o '
      'Overlay mais próximo usando OverlayPortal, CompositedTransformTarget e '
      'reposicionamento sensível à viewport (flip / shift).',
  componentPath: 'lib/src/components/portal/tr_portal.dart',
  routePath: 'components/foundation/portal',
);

/// Página de documentação do componente `TrPortal`.
final class PortalPage extends ComponentDocumentationPage<TrPortal> {
  /// Cria uma [PortalPage].
  const PortalPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => portalInfo;

  @override
  ComponentOverviewTab<TrPortal> get overview =>
      const PortalOverview(info: portalInfo);

  @override
  ComponentVariantsTab<TrPortal> get variants =>
      const PortalVariants(info: portalInfo);

  @override
  ComponentCodeTab<TrPortal> get code => const PortalCode(info: portalInfo);

  @override
  ComponentAccessibilityTab<TrPortal> get accessibility =>
      const PortalAccessibility(info: portalInfo);

  @override
  ComponentStorybookTab<TrPortal> get storybook =>
      const PortalStorybook(info: portalInfo);
}
