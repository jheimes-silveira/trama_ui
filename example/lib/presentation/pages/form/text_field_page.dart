import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'text_field/text_field_accessibility.dart';
import 'text_field/text_field_code.dart';
import 'text_field/text_field_masks.dart';
import 'text_field/text_field_overview.dart';

/// Documentation page for [TrTextField].
class TextFieldPage extends StatelessWidget {
  /// Creates a [TextFieldPage].
  const TextFieldPage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'components/form/text-field',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const TextFieldOverviewPage(),
        ),
        ComponentDocTab(
          id: 'masks',
          label: 'Máscaras',
          icon: TrIcons.palette,
          child: const TextFieldMasksPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const TextFieldCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const TextFieldAccessibilityPage(),
        ),
      ],
    );
  }
}
