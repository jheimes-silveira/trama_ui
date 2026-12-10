import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'text_form_field/text_form_field_accessibility.dart';
import 'text_form_field/text_form_field_code.dart';
import 'text_form_field/text_form_field_overview.dart';
import 'text_form_field/text_form_field_storybook.dart';
import 'text_form_field/text_form_field_variants.dart';

/// Documentation page for [TrTextFormField].
class TextFormFieldPage extends StatelessWidget {
  /// Creates a [TextFormFieldPage].
  const TextFormFieldPage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'components/form/text-form-field',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const TextFormFieldOverviewPage(),
        ),
        ComponentDocTab(
          id: 'variants',
          label: 'Variantes',
          icon: TrIcons.palette,
          child: const TextFormFieldVariantsPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const TextFormFieldCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const TextFormFieldAccessibilityPage(),
        ),
        ComponentDocTab(
          id: 'storybook',
          label: 'Storybook',
          icon: TrIcons.bookOpen,
          child: const TextFormFieldStorybookPage(),
        ),
      ],
    );
  }
}
