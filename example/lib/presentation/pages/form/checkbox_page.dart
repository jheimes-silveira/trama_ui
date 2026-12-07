import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'checkbox/checkbox_accessibility.dart';
import 'checkbox/checkbox_code.dart';
import 'checkbox/checkbox_overview.dart';
import 'checkbox/checkbox_variants.dart';

/// Documentation page for [TrCheckbox].
class CheckboxPage extends StatelessWidget {
  /// Creates a [CheckboxPage].
  const CheckboxPage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'components/form/checkbox',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const CheckboxOverviewPage(),
        ),
        ComponentDocTab(
          id: 'variants',
          label: 'Estados',
          icon: TrIcons.palette,
          child: const CheckboxVariantsPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const CheckboxCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const CheckboxAccessibilityPage(),
        ),
      ],
    );
  }
}
