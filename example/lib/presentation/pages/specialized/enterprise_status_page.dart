import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'enterprise_status/enterprise_status_accessibility.dart';
import 'enterprise_status/enterprise_status_code.dart';
import 'enterprise_status/enterprise_status_overview.dart';
import 'enterprise_status/enterprise_status_storybook.dart';
import 'enterprise_status/enterprise_status_variants.dart';

/// Documentation page for the domain-exclusive enterprise status widgets.
class EnterpriseStatusPage extends StatelessWidget {
  /// Creates an [EnterpriseStatusPage].
  const EnterpriseStatusPage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'especializados/enterprise-status',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const EnterpriseStatusOverviewPage(),
        ),
        ComponentDocTab(
          id: 'variants',
          label: 'Variantes',
          icon: TrIcons.palette,
          child: const EnterpriseStatusVariantsPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const EnterpriseStatusCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const EnterpriseStatusAccessibilityPage(),
        ),
        ComponentDocTab(
          id: 'storybook',
          label: 'Storybook',
          icon: TrIcons.bookOpen,
          child: const EnterpriseStatusStorybookPage(),
        ),
      ],
    );
  }
}
