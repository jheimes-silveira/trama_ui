import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/toast_accessibility.dart';
import 'tabs/toast_code.dart';
import 'tabs/toast_overview.dart';
import 'tabs/toast_storybook.dart';
import 'tabs/toast_variants.dart';

/// Metadados canônicos de documentação do componente `TrToast`.
const toastInfo = ComponentDocumentationInfo(
  title: 'TrToast',
  description:
      'Notificação transitória estilizada com TrTheme e exibida via TrToaster '
      'e showTrToast, com variantes semânticas (default_, success, warning e '
      'destructive), anúncio liveRegion e botão de fechamento opcional.',
  componentPath: 'lib/src/components/toast/tr_toast.dart',
  routePath: 'components/overlay/toast',
);

/// Página de documentação do componente `TrToast`.
final class ToastPage extends ComponentDocumentationPage<TrToast> {
  /// Cria uma [ToastPage].
  const ToastPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => toastInfo;

  @override
  ComponentOverviewTab<TrToast> get overview =>
      const ToastOverview(info: toastInfo);

  @override
  ComponentVariantsTab<TrToast> get variants =>
      const ToastVariants(info: toastInfo);

  @override
  ComponentCodeTab<TrToast> get code => const ToastCode(info: toastInfo);

  @override
  ComponentAccessibilityTab<TrToast> get accessibility =>
      const ToastAccessibility(info: toastInfo);

  @override
  ComponentStorybookTab<TrToast> get storybook =>
      const ToastStorybook(info: toastInfo);
}
