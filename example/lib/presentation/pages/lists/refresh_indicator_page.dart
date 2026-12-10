import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'refresh_indicator/refresh_indicator_accessibility.dart';
import 'refresh_indicator/refresh_indicator_code.dart';
import 'refresh_indicator/refresh_indicator_overview.dart';
import 'refresh_indicator/refresh_indicator_storybook.dart';
import 'refresh_indicator/refresh_indicator_variants.dart';

/// Documentation page for [TrRefreshIndicator].
class RefreshIndicatorPage extends StatelessWidget {
  /// Creates a [RefreshIndicatorPage].
  const RefreshIndicatorPage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'atualizacao-indicador',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const RefreshIndicatorOverviewPage(),
        ),
        ComponentDocTab(
          id: 'variants',
          label: 'Variantes',
          icon: TrIcons.palette,
          child: const RefreshIndicatorVariantsPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const RefreshIndicatorCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const RefreshIndicatorAccessibilityPage(),
        ),
        ComponentDocTab(
          id: 'storybook',
          label: 'Storybook',
          icon: TrIcons.bookOpen,
          child: const RefreshIndicatorStorybookPage(),
        ),
      ],
    );
  }
}
