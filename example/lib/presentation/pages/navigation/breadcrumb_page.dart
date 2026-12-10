import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'breadcrumb/breadcrumb_accessibility.dart';
import 'breadcrumb/breadcrumb_code.dart';
import 'breadcrumb/breadcrumb_overview.dart';
import 'breadcrumb/breadcrumb_storybook.dart';
import 'breadcrumb/breadcrumb_variants.dart';

/// Documentation page for `TrBreadcrumb`.
class BreadcrumbPage extends StatelessWidget {
  /// Creates a [BreadcrumbPage].
  const BreadcrumbPage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'components/navigation/breadcrumb',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const BreadcrumbOverviewPage(),
        ),
        ComponentDocTab(
          id: 'variants',
          label: 'Variantes',
          icon: TrIcons.palette,
          child: const BreadcrumbVariantsPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const BreadcrumbCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const BreadcrumbAccessibilityPage(),
        ),
        ComponentDocTab(
          id: 'storybook',
          label: 'Storybook',
          icon: TrIcons.bookOpen,
          child: const BreadcrumbStorybookPage(),
        ),
      ],
    );
  }
}
