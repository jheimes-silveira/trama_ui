import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/skeleton_accessibility.dart';
import 'tabs/skeleton_code.dart';
import 'tabs/skeleton_overview.dart';
import 'tabs/skeleton_storybook.dart';
import 'tabs/skeleton_variants.dart';

/// Metadados canônicos de documentação do componente `TrSkeleton`.
const skeletonInfo = ComponentDocumentationInfo(
  title: 'TrSkeleton',
  description:
      'Efeito nativo de skeleton/shimmer para estados de carregamento. '
      'Quando enabled é true, aplica animação suave com tokens do TrTheme e '
      'bloqueia interações e semântica; quando false, renderiza child diretamente.',
  componentPath: 'lib/src/components/tr_skeleton.dart',
  routePath: 'esqueleto',
);

/// Página de documentação do componente `TrSkeleton`.
final class SkeletonPage extends ComponentDocumentationPage<TrSkeleton> {
  /// Cria uma [SkeletonPage].
  const SkeletonPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => skeletonInfo;

  @override
  ComponentOverviewTab<TrSkeleton> get overview =>
      const SkeletonOverview(info: skeletonInfo);

  @override
  ComponentVariantsTab<TrSkeleton> get variants =>
      const SkeletonVariants(info: skeletonInfo);

  @override
  ComponentCodeTab<TrSkeleton> get code =>
      const SkeletonCode(info: skeletonInfo);

  @override
  ComponentAccessibilityTab<TrSkeleton> get accessibility =>
      const SkeletonAccessibility(info: skeletonInfo);

  @override
  ComponentStorybookTab<TrSkeleton> get storybook =>
      const SkeletonStorybook(info: skeletonInfo);
}
