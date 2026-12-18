import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/resizable_accessibility.dart';
import 'tabs/resizable_code.dart';
import 'tabs/resizable_overview.dart';
import 'tabs/resizable_storybook.dart';
import 'tabs/resizable_variants.dart';

/// Metadados canônicos de documentação do componente `TrResizable`.
const resizableInfo = ComponentDocumentationInfo(
  title: 'TrResizable',
  description:
      'Contêiner multipainel com alças divisoras arrastáveis e acessíveis por '
      'teclado. Mantém proporções normalizadas (soma 1.0), respeita limites '
      'mínimos por painel e herda cores, foco e dimensões do TrTheme.',
  componentPath: 'lib/src/components/resizable/tr_resizable.dart',
  routePath: 'components/layout/resizable',
);

/// Página de documentação do componente `TrResizable`.
final class ResizablePage extends ComponentDocumentationPage<TrResizable> {
  /// Cria uma [ResizablePage].
  const ResizablePage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => resizableInfo;

  @override
  ComponentOverviewTab<TrResizable> get overview =>
      const ResizableOverview(info: resizableInfo);

  @override
  ComponentVariantsTab<TrResizable> get variants =>
      const ResizableVariants(info: resizableInfo);

  @override
  ComponentCodeTab<TrResizable> get code =>
      const ResizableCode(info: resizableInfo);

  @override
  ComponentAccessibilityTab<TrResizable> get accessibility =>
      const ResizableAccessibility(info: resizableInfo);

  @override
  ComponentStorybookTab<TrResizable> get storybook =>
      const ResizableStorybook(info: resizableInfo);
}
