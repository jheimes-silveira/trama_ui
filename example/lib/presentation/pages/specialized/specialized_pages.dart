import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/documentation_widgets.dart';

export '../examples/data_table_example_page.dart';
export '../examples/side_menu_example_page.dart';
export '../examples/timeline_example_page.dart';

/// Documentation page for the domain-exclusive [TrPdfViewer] component.
class PdfViewerSpecializedPage extends StatelessWidget {
  /// Creates a [PdfViewerSpecializedPage].
  const PdfViewerSpecializedPage({super.key});

  static const String _usageSnippet = '''
TrPdfViewer(
  source: PdfSource.network('https://exemplo.com/documento.pdf'),
  title: 'Contrato de Prestação de Serviços',
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrPdfViewer',
      description:
          'Visualizador de documentos PDF exclusivo do domínio Trama UI, agrupado na seção Especializados.',
      componentPath: 'lib/src/components/pdf_viewer/tr_pdf_viewer.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Visão Geral',
            description:
                'Suporta visualização de documentos locais, bytes em memória e URLs remotas com toolbar e estados de erro/carregamento.',
            child: TrCard(
              child: Padding(
                padding: EdgeInsets.all(ds.spacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        TrIcon(
                          TrIcons.fileText,
                          size: 24,
                          color: ds.colors.primary,
                        ),
                        SizedBox(width: ds.spacing.sm),
                        Expanded(
                          child: Text(
                            'Visualizador PDF integrado ao TrTheme',
                            style: ds.typography.titleSmall.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: ds.spacing.sm),
                    Text(
                      'Mantido na seção Especializados junto a DataTable, Timeline e SideMenu para preservar recursos exclusivos de negócio sem sobrepor as 8 categorias canônicas.',
                      style: ds.typography.bodyMedium.copyWith(
                        color: ds.colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'Exemplo de Uso',
            description: 'Instanciação básica de TrPdfViewer.',
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.sm,
              ),
              child: SelectableText(
                _usageSnippet,
                style: ds.typography.bodySmall.copyWith(
                  fontFamily: 'monospace',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
