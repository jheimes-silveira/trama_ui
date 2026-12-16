import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'tr_scheduler/tr_scheduler_accessibility.dart';
import 'tr_scheduler/tr_scheduler_code.dart';
import 'tr_scheduler/tr_scheduler_overview.dart';
import 'tr_scheduler/tr_scheduler_storybook.dart';
import 'tr_scheduler/tr_scheduler_variants.dart';

/// Documentation page for [TrScheduler].
class TrSchedulerPage extends StatelessWidget {
  /// Creates a [TrSchedulerPage].
  const TrSchedulerPage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'components/data-presentation/scheduler',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const TrSchedulerOverviewPage(),
        ),
        ComponentDocTab(
          id: 'variants',
          label: 'Variantes',
          icon: TrIcons.palette,
          child: const TrSchedulerVariantsPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const TrSchedulerCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const TrSchedulerAccessibilityPage(),
        ),
        ComponentDocTab(
          id: 'storybook',
          label: 'Storybook',
          icon: TrIcons.bookOpen,
          child: const TrSchedulerStorybookPage(),
        ),
      ],
    );
  }
}
