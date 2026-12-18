import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/focused_outline_accessibility.dart';
import 'tabs/focused_outline_code.dart';
import 'tabs/focused_outline_overview.dart';
import 'tabs/focused_outline_storybook.dart';
import 'tabs/focused_outline_variants.dart';

/// Metadados canônicos de documentação do componente `TrFocusedOutline`.
const focusedOutlineInfo = ComponentDocumentationInfo(
  title: 'TrFocusedOutline',
  description:
      'Primitiva que desenha um anel de contorno de foco acessível ao redor '
      'de qualquer widget sem deslocar seu layout. Expande concentricamente o '
      'borderRadius conforme o spacing e herda cor e espessura do TrTheme.',
  componentPath: 'lib/src/components/focused_outline/tr_focused_outline.dart',
  routePath: 'components/foundation/focused-outline',
);

/// Página de documentação do componente `TrFocusedOutline`.
final class FocusedOutlinePage
    extends ComponentDocumentationPage<TrFocusedOutline> {
  /// Cria uma [FocusedOutlinePage].
  const FocusedOutlinePage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => focusedOutlineInfo;

  @override
  ComponentOverviewTab<TrFocusedOutline> get overview =>
      const FocusedOutlineOverview(info: focusedOutlineInfo);

  @override
  ComponentVariantsTab<TrFocusedOutline> get variants =>
      const FocusedOutlineVariants(info: focusedOutlineInfo);

  @override
  ComponentCodeTab<TrFocusedOutline> get code =>
      const FocusedOutlineCode(info: focusedOutlineInfo);

  @override
  ComponentAccessibilityTab<TrFocusedOutline> get accessibility =>
      const FocusedOutlineAccessibility(info: focusedOutlineInfo);

  @override
  ComponentStorybookTab<TrFocusedOutline> get storybook =>
      const FocusedOutlineStorybook(info: focusedOutlineInfo);
}
