import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/tooltip_accessibility.dart';
import 'tabs/tooltip_code.dart';
import 'tabs/tooltip_overview.dart';
import 'tabs/tooltip_storybook.dart';
import 'tabs/tooltip_variants.dart';

/// Metadados canônicos de documentação do componente `TrTooltip`.
const tooltipInfo = ComponentDocumentationInfo(
  title: 'TrTooltip',
  description:
      'Tooltip ancorado construído sobre TrPortal, acionado por hover do '
      'ponteiro e toque longo com temporizações configuráveis, reposicionamento '
      'na viewport, Semantics(tooltip: ...) e herança de TrTheme.',
  componentPath: 'lib/src/components/tooltip/tr_tooltip.dart',
  routePath: 'components/overlay/tooltip',
);

/// Página de documentação do componente `TrTooltip`.
final class TooltipPage extends ComponentDocumentationPage<TrTooltip> {
  /// Cria uma [TooltipPage].
  const TooltipPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => tooltipInfo;

  @override
  ComponentOverviewTab<TrTooltip> get overview =>
      const TooltipOverview(info: tooltipInfo);

  @override
  ComponentVariantsTab<TrTooltip> get variants =>
      const TooltipVariants(info: tooltipInfo);

  @override
  ComponentCodeTab<TrTooltip> get code => const TooltipCode(info: tooltipInfo);

  @override
  ComponentAccessibilityTab<TrTooltip> get accessibility =>
      const TooltipAccessibility(info: tooltipInfo);

  @override
  ComponentStorybookTab<TrTooltip> get storybook =>
      const TooltipStorybook(info: tooltipInfo);
}
