import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'tr_json_view/tr_json_view_accessibility.dart';
import 'tr_json_view/tr_json_view_code.dart';
import 'tr_json_view/tr_json_view_overview.dart';
import 'tr_json_view/tr_json_view_storybook.dart';
import 'tr_json_view/tr_json_view_variants.dart';

/// Documentation page for [TrJsonView].
class TrJsonViewPage extends StatelessWidget {
  /// Creates a [TrJsonViewPage].
  const TrJsonViewPage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'components/data-presentation/json-view',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const TrJsonViewOverviewPage(),
        ),
        ComponentDocTab(
          id: 'variants',
          label: 'Variantes',
          icon: TrIcons.palette,
          child: const TrJsonViewVariantsPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const TrJsonViewCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const TrJsonViewAccessibilityPage(),
        ),
        ComponentDocTab(
          id: 'storybook',
          label: 'Storybook',
          icon: TrIcons.bookOpen,
          child: const TrJsonViewStorybookPage(),
        ),
      ],
    );
  }
}
