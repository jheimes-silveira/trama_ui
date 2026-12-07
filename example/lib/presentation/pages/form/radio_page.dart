import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'radio/radio_accessibility.dart';
import 'radio/radio_code.dart';
import 'radio/radio_overview.dart';
import 'radio/radio_variants.dart';

/// Documentation page for [TrRadio].
class RadioPage extends StatelessWidget {
  /// Creates a [RadioPage].
  const RadioPage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'components/form/radio',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const RadioOverviewPage(),
        ),
        ComponentDocTab(
          id: 'variants',
          label: 'Estados',
          icon: TrIcons.palette,
          child: const RadioVariantsPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const RadioCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const RadioAccessibilityPage(),
        ),
      ],
    );
  }
}
