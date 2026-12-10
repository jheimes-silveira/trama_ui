import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'badge/badge_accessibility.dart';
import 'badge/badge_code.dart';
import 'badge/badge_overview.dart';
import 'badge/badge_storybook.dart';
import 'badge/badge_variants.dart';

/// Documentation page for [TrBadge].
class BadgePage extends StatelessWidget {
  /// Creates a [BadgePage].
  const BadgePage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'components/data-presentation/badge',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const BadgeOverviewPage(),
        ),
        ComponentDocTab(
          id: 'variants',
          label: 'Variantes',
          icon: TrIcons.palette,
          child: const BadgeVariantsPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const BadgeCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const BadgeAccessibilityPage(),
        ),
        ComponentDocTab(
          id: 'storybook',
          label: 'Storybook',
          icon: TrIcons.bookOpen,
          child: const BadgeStorybookPage(),
        ),
      ],
    );
  }
}
