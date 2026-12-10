import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrDocumentViewer].
class DocumentViewerCodePage extends StatelessWidget {
  /// Creates a [DocumentViewerCodePage].
  const DocumentViewerCodePage({super.key});

  static const String _openSnippet = '''
// Abre o visualizador em fullscreen a partir de uma URL
await TrDocumentViewer.open(
  context: context,
  mimeType: 'application/pdf',
  documentUrl: 'https://exemplo.com/contrato.pdf',
  fileName: 'Contrato de Prestação de Serviços.pdf',
);''';

  static const String _bytesSnippet = '''
// Documento em memória (ex.: baixado previamente)
TrDocumentViewer(
  documentBytes: pdfBytes,
  mimeType: 'application/pdf',
  fileName: 'Relatório.pdf',
)

// Imagem com animação Hero
TrDocumentViewer(
  documentUrl: 'https://exemplo.com/foto.jpg',
  mimeType: 'image/jpeg',
  heroTag: 'doc-123',
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrDocumentViewer — Código',
      description: 'Exemplos copiáveis e referência de propriedades.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Abertura em Fullscreen',
            description: 'Helper estático com transição de fade.',
            child: _CopyableSnippet(code: _openSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Bytes e Imagem com Hero',
            description: 'Documento em memória ou imagem com transição.',
            child: _CopyableSnippet(code: _bytesSnippet, ds: ds),
          ),
          const ComponentSection(
            title: 'Parâmetros de TrDocumentViewer',
            description: 'Contrato público do visualizador.',
            child: Column(
              children: <Widget>[
                ParamRow(
                  param: 'mimeType',
                  type: 'String',
                  isRequired: true,
                  description:
                      'MIME type que define PDF, imagem ou não suportado.',
                ),
                ParamRow(
                  param: 'documentUrl',
                  type: 'String?',
                  description: 'URL do documento (URL ou bytes obrigatório).',
                ),
                ParamRow(
                  param: 'documentBytes',
                  type: 'Uint8List?',
                  description: 'Conteúdo em memória.',
                ),
                ParamRow(
                  param: 'fileName',
                  type: 'String?',
                  description: 'Nome exibido na barra superior.',
                ),
                ParamRow(
                  param: 'heroTag',
                  type: 'String?',
                  description: 'Tag para animação Hero.',
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Parâmetros de TrImageViewer',
            description: 'Visualizador de imagem fullscreen com zoom.',
            child: Column(
              children: <Widget>[
                ParamRow(
                  param: 'imageUrl',
                  type: 'String?',
                  description: 'URL da imagem (URL ou bytes obrigatório).',
                ),
                ParamRow(
                  param: 'imageBytes',
                  type: 'Uint8List?',
                  description: 'Bytes da imagem.',
                ),
                ParamRow(
                  param: 'minScale',
                  type: 'double',
                  defaultValue: '1.0',
                  description: 'Escala mínima de zoom.',
                ),
                ParamRow(
                  param: 'maxScale',
                  type: 'double',
                  defaultValue: '5.0',
                  description: 'Escala máxima de zoom.',
                ),
                ParamRow(
                  param: 'onScaleChanged',
                  type: 'ValueChanged<double>?',
                  description: 'Notifica mudanças de escala.',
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
