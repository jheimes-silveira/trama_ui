import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/dialog_accessibility.dart';
import 'tabs/dialog_code.dart';
import 'tabs/dialog_overview.dart';
import 'tabs/dialog_storybook.dart';
import 'tabs/dialog_variants.dart';

/// Metadados canônicos de documentação do componente `TrDialog`.
const dialogInfo = ComponentDocumentationInfo(
  title: 'TrDialog',
  description:
      'Contêiner de diálogo modal estilizado com TrTheme e exibido via '
      'showTrDialog, com scrim configurável, suporte à tecla Escape, '
      'confinamento de foco e layouts de ações horizontal, vertical ou adaptativo.',
  componentPath: 'lib/src/components/dialog/tr_dialog.dart',
  routePath: 'components/overlay/dialog',
);

/// Página de documentação do componente `TrDialog`.
final class DialogPage extends ComponentDocumentationPage<TrDialog> {
  /// Cria uma [DialogPage].
  const DialogPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => dialogInfo;

  @override
  ComponentOverviewTab<TrDialog> get overview =>
      const DialogOverview(info: dialogInfo);

  @override
  ComponentVariantsTab<TrDialog> get variants =>
      const DialogVariants(info: dialogInfo);

  @override
  ComponentCodeTab<TrDialog> get code => const DialogCode(info: dialogInfo);

  @override
  ComponentAccessibilityTab<TrDialog> get accessibility =>
      const DialogAccessibility(info: dialogInfo);

  @override
  ComponentStorybookTab<TrDialog> get storybook =>
      const DialogStorybook(info: dialogInfo);
}
