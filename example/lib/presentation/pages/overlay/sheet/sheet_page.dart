import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/sheet_accessibility.dart';
import 'tabs/sheet_code.dart';
import 'tabs/sheet_overview.dart';
import 'tabs/sheet_storybook.dart';
import 'tabs/sheet_variants.dart';

/// Metadados canônicos de documentação do componente `TrSheet`.
const sheetInfo = ComponentDocumentationInfo(
  title: 'TrSheet',
  description:
      'Sheet modal ancorado em qualquer borda da viewport (top, bottom, left '
      'ou right), exibido via showTrSheet com scrim, arrasto para dispensar, '
      'fechamento por Escape, confinamento de foco e herança de TrTheme.',
  componentPath: 'lib/src/components/sheet/tr_sheet.dart',
  routePath: 'components/overlay/sheet',
);

/// Página de documentação do componente `TrSheet`.
final class SheetPage extends ComponentDocumentationPage<TrSheet> {
  /// Cria uma [SheetPage].
  const SheetPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => sheetInfo;

  @override
  ComponentOverviewTab<TrSheet> get overview =>
      const SheetOverview(info: sheetInfo);

  @override
  ComponentVariantsTab<TrSheet> get variants =>
      const SheetVariants(info: sheetInfo);

  @override
  ComponentCodeTab<TrSheet> get code => const SheetCode(info: sheetInfo);

  @override
  ComponentAccessibilityTab<TrSheet> get accessibility =>
      const SheetAccessibility(info: sheetInfo);

  @override
  ComponentStorybookTab<TrSheet> get storybook =>
      const SheetStorybook(info: sheetInfo);
}
