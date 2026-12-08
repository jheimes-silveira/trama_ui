import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';
import 'document_viewer_safe_preview.dart';

/// Overview and interactive playground for [TrDocumentViewer].
class DocumentViewerOverviewPage extends StatefulWidget {
  /// Creates a [DocumentViewerOverviewPage].
  const DocumentViewerOverviewPage({super.key});

  @override
  State<DocumentViewerOverviewPage> createState() =>
      _DocumentViewerOverviewPageState();
}

class _DocumentViewerOverviewPageState
    extends State<DocumentViewerOverviewPage> {
  DocumentViewerKind _kind = DocumentViewerKind.pdf;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrDocumentViewer',
      description:
          'Visualizador fullscreen que detecta automaticamente o tipo do '
          'documento (imagem ou PDF) e exibe o viewer apropriado com zoom. '
          'Depende de renderização nativa; em ambientes sem suporte é exibido '
          'um fallback visual seguro.',
      componentPath: 'lib/src/components/document_viewer/tr_document_viewer.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description: 'Alterne o tipo do documento exibido.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: <Widget>[
                      for (final kind in DocumentViewerKind.values)
                        TrButton(
                          label: kind.name,
                          variant: _kind == kind
                              ? TrButtonVariant.primary
                              : TrButtonVariant.outline,
                          onPressed: () => setState(() => _kind = kind),
                        ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.md),
                  SizedBox(
                    height: 320,
                    child: DocumentViewerSafePreview(
                      fileName: _kind == DocumentViewerKind.image
                          ? 'foto-produto.jpg'
                          : 'contrato.pdf',
                      kind: _kind,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Onde usar e onde não usar',
            description:
                'Diretrizes para inspecionar documentos dentro do app.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use TrDocumentViewer.open para abrir em fullscreen',
                  description:
                      'O helper estático monta a rota com transição de fade e barreira escura.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Passe mimeType correto',
                  description:
                      'O componente decide entre PDF e imagem a partir do mimeType e da extensão.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Ofereça fallback quando a plataforma não suporta',
                  description:
                      'MimeTypes desconhecidos mostram uma tela de não suportado com caminho de download.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use para thumbnails de lista',
                  description:
                      'Para miniaturas, use imagens otimizadas; o viewer é para inspeção em tela cheia.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não abra documentos remotos sem estado de carregamento',
                  description:
                      'PDFs por URL podem demorar; informe carregamento e erro ao usuário.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Exemplos em Situações Reais',
            description: 'Documentos de um processo com ação de abrir.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Documentos do Processo',
                    style: ds.typography.titleSmall.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: ds.spacing.sm),
                  _documentRow(
                    ds,
                    icon: TrIcons.fileText,
                    name: 'Contrato de Prestação de Serviços.pdf',
                    kind: 'PDF',
                  ),
                  _documentRow(
                    ds,
                    icon: TrIcons.image,
                    name: 'Comprovante de Endereço.jpg',
                    kind: 'Imagem',
                  ),
                  _documentRow(
                    ds,
                    icon: TrIcons.imageBroken,
                    name: 'Anexo.zip',
                    kind: 'Não suportado',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _documentRow(
    TrTheme ds, {
    required TrIconData icon,
    required String name,
    required String kind,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.xs),
      child: Row(
        children: <Widget>[
          TrIcon(icon, size: 20, color: ds.colors.primary),
          SizedBox(width: ds.spacing.sm),
          Expanded(
            child: Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: ds.typography.bodyMedium.copyWith(
                color: ds.colors.onSurface,
              ),
            ),
          ),
          SizedBox(width: ds.spacing.sm),
          Text(
            kind,
            style: ds.typography.labelSmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
