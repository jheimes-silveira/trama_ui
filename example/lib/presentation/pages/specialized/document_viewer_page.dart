import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'document_viewer/document_viewer_accessibility.dart';
import 'document_viewer/document_viewer_code.dart';
import 'document_viewer/document_viewer_overview.dart';
import 'document_viewer/document_viewer_storybook.dart';
import 'document_viewer/document_viewer_variants.dart';

/// Documentation page for the domain-exclusive [TrDocumentViewer].
class DocumentViewerPage extends StatelessWidget {
  /// Creates a [DocumentViewerPage].
  const DocumentViewerPage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'especializados/document-viewer',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const DocumentViewerOverviewPage(),
        ),
        ComponentDocTab(
          id: 'variants',
          label: 'Variantes',
          icon: TrIcons.palette,
          child: const DocumentViewerVariantsPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const DocumentViewerCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const DocumentViewerAccessibilityPage(),
        ),
        ComponentDocTab(
          id: 'storybook',
          label: 'Storybook',
          icon: TrIcons.bookOpen,
          child: const DocumentViewerStorybookPage(),
        ),
      ],
    );
  }
}
