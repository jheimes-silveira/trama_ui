import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/progress_accessibility.dart';
import 'tabs/progress_code.dart';
import 'tabs/progress_overview.dart';
import 'tabs/progress_storybook.dart';
import 'tabs/progress_variants.dart';

/// Metadados canônicos de documentação do componente `TrProgress`.
const progressInfo = ComponentDocumentationInfo(
  title: 'TrProgress',
  description:
      'Indicador de progresso linear ou circular com suporte aos modos '
      'determinado (0.0 a 1.0) e indeterminado, respeitando redução de '
      'movimento e tokens do TrTheme.',
  componentPath: 'lib/src/components/progress/tr_progress.dart',
  routePath: 'components/feedback/progress',
);

/// Página de documentação do componente `TrProgress`.
final class ProgressPage extends ComponentDocumentationPage<TrProgress> {
  /// Cria uma [ProgressPage].
  const ProgressPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => progressInfo;

  @override
  ComponentOverviewTab<TrProgress> get overview =>
      const ProgressOverview(info: progressInfo);

  @override
  ComponentVariantsTab<TrProgress> get variants =>
      const ProgressVariants(info: progressInfo);

  @override
  ComponentCodeTab<TrProgress> get code =>
      const ProgressCode(info: progressInfo);

  @override
  ComponentAccessibilityTab<TrProgress> get accessibility =>
      const ProgressAccessibility(info: progressInfo);

  @override
  ComponentStorybookTab<TrProgress> get storybook =>
      const ProgressStorybook(info: progressInfo);
}
