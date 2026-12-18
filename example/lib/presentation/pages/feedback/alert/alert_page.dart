import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/alert_accessibility.dart';
import 'tabs/alert_code.dart';
import 'tabs/alert_overview.dart';
import 'tabs/alert_storybook.dart';
import 'tabs/alert_variants.dart';

/// Metadados canônicos de documentação do componente `TrAlert`.
const alertInfo = ComponentDocumentationInfo(
  title: 'TrAlert',
  description:
      'Banner de feedback contextual com título, subtítulo opcional e ícone '
      'semântico estilizado pelo TrTheme e anunciado via Semantics(liveRegion: true).',
  componentPath: 'lib/src/components/alert/tr_alert.dart',
  routePath: 'components/feedback/alert',
);

/// Página de documentação do componente `TrAlert`.
final class AlertPage extends ComponentDocumentationPage<TrAlert> {
  /// Cria uma [AlertPage].
  const AlertPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => alertInfo;

  @override
  ComponentOverviewTab<TrAlert> get overview =>
      const AlertOverview(info: alertInfo);

  @override
  ComponentVariantsTab<TrAlert> get variants =>
      const AlertVariants(info: alertInfo);

  @override
  ComponentCodeTab<TrAlert> get code => const AlertCode(info: alertInfo);

  @override
  ComponentAccessibilityTab<TrAlert> get accessibility =>
      const AlertAccessibility(info: alertInfo);

  @override
  ComponentStorybookTab<TrAlert> get storybook =>
      const AlertStorybook(info: alertInfo);
}
