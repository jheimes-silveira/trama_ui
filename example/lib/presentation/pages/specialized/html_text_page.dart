import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'html_text/html_text_accessibility.dart';
import 'html_text/html_text_code.dart';
import 'html_text/html_text_overview.dart';
import 'html_text/html_text_storybook.dart';
import 'html_text/html_text_variants.dart';

/// Documentation page for the domain-exclusive [TrHtmlText].
class HtmlTextPage extends StatelessWidget {
  /// Creates a [HtmlTextPage].
  const HtmlTextPage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'especializados/html-text',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const HtmlTextOverviewPage(),
        ),
        ComponentDocTab(
          id: 'variants',
          label: 'Variantes',
          icon: TrIcons.palette,
          child: const HtmlTextVariantsPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const HtmlTextCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const HtmlTextAccessibilityPage(),
        ),
        ComponentDocTab(
          id: 'storybook',
          label: 'Storybook',
          icon: TrIcons.bookOpen,
          child: const HtmlTextStorybookPage(),
        ),
      ],
    );
  }
}
