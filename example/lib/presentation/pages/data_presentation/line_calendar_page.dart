import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'line_calendar/line_calendar_accessibility.dart';
import 'line_calendar/line_calendar_code.dart';
import 'line_calendar/line_calendar_overview.dart';
import 'line_calendar/line_calendar_storybook.dart';
import 'line_calendar/line_calendar_variants.dart';

/// Documentation page for [TrLineCalendar].
class LineCalendarPage extends StatelessWidget {
  /// Creates a [LineCalendarPage].
  const LineCalendarPage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'components/data-presentation/line-calendar',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const LineCalendarOverviewPage(),
        ),
        ComponentDocTab(
          id: 'variants',
          label: 'Variantes',
          icon: TrIcons.palette,
          child: const LineCalendarVariantsPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const LineCalendarCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const LineCalendarAccessibilityPage(),
        ),
        ComponentDocTab(
          id: 'storybook',
          label: 'Storybook',
          icon: TrIcons.bookOpen,
          child: const LineCalendarStorybookPage(),
        ),
      ],
    );
  }
}
