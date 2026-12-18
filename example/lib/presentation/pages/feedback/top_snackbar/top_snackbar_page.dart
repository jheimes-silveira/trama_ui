import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/top_snackbar_accessibility.dart';
import 'tabs/top_snackbar_code.dart';
import 'tabs/top_snackbar_overview.dart';
import 'tabs/top_snackbar_storybook.dart';
import 'tabs/top_snackbar_variants.dart';

/// Metadados canônicos de documentação do componente legado `TrTopSnackbar`.
const topSnackbarInfo = ComponentDocumentationInfo(
  title: 'TrTopSnackbar (Deprecado)',
  description:
      'Notificação rápida exibida no topo da tela via OverlayEntry. '
      'Este componente está depreciado em favor de TrToast e showTrToast, '
      'que oferecem suporte completo a acessibilidade, empilhamento e TrTheme.',
  componentPath: 'lib/src/components/top_snackbar/tr_top_snackbar.dart',
  routePath: 'notificacao-superior',
);

/// Página de documentação do componente legado `TrTopSnackbar` (migrado para `TrToast`).
final class TopSnackbarPage extends ComponentDocumentationPage<TrToast> {
  /// Cria uma [TopSnackbarPage].
  const TopSnackbarPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => topSnackbarInfo;

  @override
  ComponentOverviewTab<TrToast> get overview =>
      const TopSnackbarOverview(info: topSnackbarInfo);

  @override
  ComponentVariantsTab<TrToast> get variants =>
      const TopSnackbarVariants(info: topSnackbarInfo);

  @override
  ComponentCodeTab<TrToast> get code =>
      const TopSnackbarCode(info: topSnackbarInfo);

  @override
  ComponentAccessibilityTab<TrToast> get accessibility =>
      const TopSnackbarAccessibility(info: topSnackbarInfo);

  @override
  ComponentStorybookTab<TrToast> get storybook =>
      const TopSnackbarStorybook(info: topSnackbarInfo);
}
