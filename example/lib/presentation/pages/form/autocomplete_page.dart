import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'autocomplete/autocomplete_accessibility.dart';
import 'autocomplete/autocomplete_code.dart';
import 'autocomplete/autocomplete_overview.dart';
import 'autocomplete/autocomplete_storybook.dart';
import 'autocomplete/autocomplete_variants.dart';

/// Documentation page for `TrAutocomplete`.
class AutocompletePage extends StatelessWidget {
  /// Creates an [AutocompletePage].
  const AutocompletePage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'components/form/autocomplete',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const AutocompleteOverviewPage(),
        ),
        ComponentDocTab(
          id: 'variants',
          label: 'Variantes',
          icon: TrIcons.palette,
          child: const AutocompleteVariantsPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const AutocompleteCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const AutocompleteAccessibilityPage(),
        ),
        ComponentDocTab(
          id: 'storybook',
          label: 'Storybook',
          icon: TrIcons.bookOpen,
          child: const AutocompleteStorybookPage(),
        ),
      ],
    );
  }
}
