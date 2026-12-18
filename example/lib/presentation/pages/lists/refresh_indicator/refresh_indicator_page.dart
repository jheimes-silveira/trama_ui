import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/refresh_indicator_accessibility.dart';
import 'tabs/refresh_indicator_code.dart';
import 'tabs/refresh_indicator_overview.dart';
import 'tabs/refresh_indicator_storybook.dart';
import 'tabs/refresh_indicator_variants.dart';

/// Metadados canônicos de documentação do componente `TrRefreshIndicator`.
const refreshIndicatorInfo = ComponentDocumentationInfo(
  title: 'TrRefreshIndicator',
  description:
      'Indicador nativo de pull-to-refresh estilizado com os tokens do '
      'TrTheme (cor primary, fundo surface e strokeWidth 2). Suporta controle '
      'de triggerMode, displacement e edgeOffset.',
  componentPath: 'lib/src/components/tr_refresh_indicator.dart',
  routePath: 'atualizacao-indicador',
);

/// Página de documentação do componente `TrRefreshIndicator`.
final class RefreshIndicatorPage
    extends ComponentDocumentationPage<TrRefreshIndicator> {
  /// Cria uma [RefreshIndicatorPage].
  const RefreshIndicatorPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => refreshIndicatorInfo;

  @override
  ComponentOverviewTab<TrRefreshIndicator> get overview =>
      const RefreshIndicatorOverview(info: refreshIndicatorInfo);

  @override
  ComponentVariantsTab<TrRefreshIndicator> get variants =>
      const RefreshIndicatorVariants(info: refreshIndicatorInfo);

  @override
  ComponentCodeTab<TrRefreshIndicator> get code =>
      const RefreshIndicatorCode(info: refreshIndicatorInfo);

  @override
  ComponentAccessibilityTab<TrRefreshIndicator> get accessibility =>
      const RefreshIndicatorAccessibility(info: refreshIndicatorInfo);

  @override
  ComponentStorybookTab<TrRefreshIndicator> get storybook =>
      const RefreshIndicatorStorybook(info: refreshIndicatorInfo);
}
