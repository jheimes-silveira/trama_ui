import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'focused_outline/focused_outline_accessibility.dart';
import 'focused_outline/focused_outline_code.dart';
import 'focused_outline/focused_outline_overview.dart';

/// Documentation page for [TrFocusedOutline].
class FocusedOutlinePage extends StatelessWidget {
  /// Creates a [FocusedOutlinePage].
  const FocusedOutlinePage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'components/foundation/focused-outline',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const FocusedOutlineOverviewPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const FocusedOutlineCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const FocusedOutlineAccessibilityPage(),
        ),
      ],
    );
  }
}
