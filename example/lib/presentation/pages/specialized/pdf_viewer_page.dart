import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'pdf_viewer/pdf_viewer_accessibility.dart';
import 'pdf_viewer/pdf_viewer_code.dart';
import 'pdf_viewer/pdf_viewer_overview.dart';
import 'pdf_viewer/pdf_viewer_storybook.dart';
import 'pdf_viewer/pdf_viewer_variants.dart';

/// Documentation page for the domain-exclusive [TrPdfViewer].
class PdfViewerPage extends StatelessWidget {
  /// Creates a [PdfViewerPage].
  const PdfViewerPage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'especializados/pdf-viewer',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const PdfViewerOverviewPage(),
        ),
        ComponentDocTab(
          id: 'variants',
          label: 'Variantes',
          icon: TrIcons.palette,
          child: const PdfViewerVariantsPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const PdfViewerCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const PdfViewerAccessibilityPage(),
        ),
        ComponentDocTab(
          id: 'storybook',
          label: 'Storybook',
          icon: TrIcons.bookOpen,
          child: const PdfViewerStorybookPage(),
        ),
      ],
    );
  }
}
