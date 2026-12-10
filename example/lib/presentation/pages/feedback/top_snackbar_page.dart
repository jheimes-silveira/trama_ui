// ignore_for_file: deprecated_member_use

import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'top_snackbar/top_snackbar_accessibility.dart';
import 'top_snackbar/top_snackbar_code.dart';
import 'top_snackbar/top_snackbar_overview.dart';
import 'top_snackbar/top_snackbar_storybook.dart';
import 'top_snackbar/top_snackbar_variants.dart';

/// Documentation page for [TrTopSnackbar].
class TopSnackbarPage extends StatelessWidget {
  /// Creates a [TopSnackbarPage].
  const TopSnackbarPage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'notificacao-superior',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const TopSnackbarOverviewPage(),
        ),
        ComponentDocTab(
          id: 'variants',
          label: 'Variantes',
          icon: TrIcons.palette,
          child: const TopSnackbarVariantsPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const TopSnackbarCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const TopSnackbarAccessibilityPage(),
        ),
        ComponentDocTab(
          id: 'storybook',
          label: 'Storybook',
          icon: TrIcons.bookOpen,
          child: const TopSnackbarStorybookPage(),
        ),
      ],
    );
  }
}
