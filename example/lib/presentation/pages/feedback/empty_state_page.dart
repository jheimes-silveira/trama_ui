import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'empty_state/empty_state_accessibility.dart';
import 'empty_state/empty_state_code.dart';
import 'empty_state/empty_state_overview.dart';
import 'empty_state/empty_state_storybook.dart';
import 'empty_state/empty_state_variants.dart';

/// Documentation page for [TrEmptyState].
class EmptyStatePage extends StatelessWidget {
  /// Creates an [EmptyStatePage].
  const EmptyStatePage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'estado-vazio',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const EmptyStateOverviewPage(),
        ),
        ComponentDocTab(
          id: 'variants',
          label: 'Variantes',
          icon: TrIcons.palette,
          child: const EmptyStateVariantsPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const EmptyStateCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const EmptyStateAccessibilityPage(),
        ),
        ComponentDocTab(
          id: 'storybook',
          label: 'Storybook',
          icon: TrIcons.bookOpen,
          child: const EmptyStateStorybookPage(),
        ),
      ],
    );
  }
}
