import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/fixed_bottom_bar_accessibility.dart';
import 'tabs/fixed_bottom_bar_code.dart';
import 'tabs/fixed_bottom_bar_overview.dart';
import 'tabs/fixed_bottom_bar_storybook.dart';
import 'tabs/fixed_bottom_bar_variants.dart';

/// Metadados canônicos de documentação do componente `TrFixedBottomBar`.
const fixedBottomBarInfo = ComponentDocumentationInfo(
  title: 'TrFixedBottomBar',
  description:
      'Barra de ações fixa no rodapé para formulários, fluxos de confirmação e '
      'telas de detalhe. Suporta disposição em linha (row) ou coluna (column), '
      'texto informativo, widget central e estados de carregamento.',
  componentPath: 'lib/src/components/scaffold/tr_fixed_bottom_bar.dart',
  routePath: 'components/navigation/fixed-bottom-bar',
);

/// Página de documentação do componente `TrFixedBottomBar`.
final class FixedBottomBarPage
    extends ComponentDocumentationPage<TrFixedBottomBar> {
  /// Cria uma [FixedBottomBarPage].
  const FixedBottomBarPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => fixedBottomBarInfo;

  @override
  ComponentOverviewTab<TrFixedBottomBar> get overview =>
      const FixedBottomBarOverview(info: fixedBottomBarInfo);

  @override
  ComponentVariantsTab<TrFixedBottomBar> get variants =>
      const FixedBottomBarVariants(info: fixedBottomBarInfo);

  @override
  ComponentCodeTab<TrFixedBottomBar> get code =>
      const FixedBottomBarCode(info: fixedBottomBarInfo);

  @override
  ComponentAccessibilityTab<TrFixedBottomBar> get accessibility =>
      const FixedBottomBarAccessibility(info: fixedBottomBarInfo);

  @override
  ComponentStorybookTab<TrFixedBottomBar> get storybook =>
      const FixedBottomBarStorybook(info: fixedBottomBarInfo);
}
