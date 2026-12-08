import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrPdfViewer].
class PdfViewerCodePage extends StatelessWidget {
  /// Creates a [PdfViewerCodePage].
  const PdfViewerCodePage({super.key});

  static const String _basicSnippet = '''
TrPdfViewer(
  pdfBytes: pdfBytes, // Uint8List com o conteúdo do documento
  fileName: 'Contrato de Prestação de Serviços.pdf',
  showToolbar: true,
  canJumpToPage: true,
  onPageChanged: (page, total) {
    debugPrint('Página \$page de \$total');
  },
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrPdfViewer — Código',
      description: 'Exemplo copiável e referência de propriedades.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico',
            description:
                'Forneça os bytes do PDF; o componente gerencia toolbar, páginas e erros.',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          const ComponentSection(
            title: 'Parâmetros',
            description: 'Contrato público de TrPdfViewer.',
            child: Column(
              children: <Widget>[
                ParamRow(
                  param: 'pdfBytes',
                  type: 'Uint8List',
                  isRequired: true,
                  description: 'Conteúdo binário do documento PDF.',
                ),
                ParamRow(
                  param: 'fileName',
                  type: 'String?',
                  description: 'Nome exibido na toolbar.',
                ),
                ParamRow(
                  param: 'controller',
                  type: 'PdfViewerController?',
                  description: 'Controlador externo de páginas.',
                ),
                ParamRow(
                  param: 'showToolbar',
                  type: 'bool',
                  defaultValue: 'true',
                  description: 'Exibe a barra de ferramentas.',
                ),
                ParamRow(
                  param: 'canJumpToPage',
                  type: 'bool',
                  defaultValue: 'true',
                  description: 'Mostra o indicador "atual / total".',
                ),
                ParamRow(
                  param: 'onPageChanged',
                  type: 'void Function(int, int)?',
                  description: 'Notifica a troca de página.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CopyableSnippet extends StatelessWidget {
  const _CopyableSnippet({required this.code, required this.ds});

  final String code;
  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: ds.colors.surfaceContainerHighest,
        borderRadius: ds.borderRadius.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Align(
            alignment: Alignment.centerRight,
            child: TrIconButton(
              icon: TrIcons.copy,
              tooltip: 'Copiar snippet',
              size: 18,
              onPressed: () {
                Clipboard.setData(ClipboardData(text: code));
                ScaffoldMessenger.maybeOf(context)?.showSnackBar(
                  const SnackBar(content: Text('Código copiado!')),
                );
              },
            ),
          ),
          SelectableText(
            code,
            style: ds.typography.bodySmall.copyWith(fontFamily: 'monospace'),
          ),
        ],
      ),
    );
  }
}
