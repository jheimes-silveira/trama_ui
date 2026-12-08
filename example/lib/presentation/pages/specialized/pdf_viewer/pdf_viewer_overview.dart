import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';
import 'pdf_viewer_safe_preview.dart';

/// Overview and interactive playground for [TrPdfViewer].
class PdfViewerOverviewPage extends StatefulWidget {
  /// Creates a [PdfViewerOverviewPage].
  const PdfViewerOverviewPage({super.key});

  @override
  State<PdfViewerOverviewPage> createState() => _PdfViewerOverviewPageState();
}

class _PdfViewerOverviewPageState extends State<PdfViewerOverviewPage> {
  bool _showToolbar = true;
  bool _canJumpToPage = true;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrPdfViewer',
      description:
          'Visualizador de documentos PDF exclusivo do domínio Trama UI, com '
          'toolbar, navegação por páginas e estados de carregamento/erro. '
          'Requer renderização nativa (Syncfusion).',
      componentPath: 'lib/src/components/pdf_viewer/tr_pdf_viewer.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Alterne a toolbar e o indicador de página. Em ambientes sem '
                'suporte nativo, é exibido um fallback visual seguro.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: <Widget>[
                      TrButton(
                        label: _showToolbar ? 'Toolbar: Ligada' : 'Toolbar: Desligada',
                        variant: TrButtonVariant.outline,
                        onPressed: () =>
                            setState(() => _showToolbar = !_showToolbar),
                      ),
                      TrButton(
                        label: _canJumpToPage
                            ? 'Páginas: atual/total'
                            : 'Páginas: simples',
                        variant: TrButtonVariant.outline,
                        onPressed: () =>
                            setState(() => _canJumpToPage = !_canJumpToPage),
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.md),
                  SizedBox(
                    height: 320,
                    child: PdfViewerSafePreview(
                      fileName: 'Contrato de Prestação de Serviços.pdf',
                      showToolbar: _showToolbar,
                      canJumpToPage: _canJumpToPage,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Onde usar e onde não usar',
            description:
                'Diretrizes para exibir documentos PDF no fluxo do produto.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use para leitura de documentos contratuais e fiscais',
                  description:
                      'Ideal quando o usuário precisa inspecionar o conteúdo completo de um PDF dentro do app.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Ofereça estados de carregamento e erro',
                  description:
                      'Documentos remotos podem falhar; informe carregamento e erro de forma clara.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Garanta um fallback quando a plataforma não suporta',
                  description:
                      'Em ambientes sem renderização nativa, exiba uma representação segura e um caminho alternativo (baixar/abrir externo).',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use para exibir trechos curtos de texto',
                  description:
                      'Para conteúdo textual simples, prefira HtmlText ou texto estruturado em vez de um PDF pesado.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não monte o visualizador em telas que não precisam dele',
                  description:
                      'A renderização é custosa; monte apenas quando o usuário abre o documento.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
