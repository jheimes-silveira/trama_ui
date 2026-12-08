import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';
import 'document_viewer_safe_preview.dart';

/// Variants showcase for [TrDocumentViewer] and [TrImageViewer].
class DocumentViewerVariantsPage extends StatelessWidget {
  /// Creates a [DocumentViewerVariantsPage].
  const DocumentViewerVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrDocumentViewer — Variantes',
      description:
          'Detecção automática de tipo, viewer de imagem e tela de não suportado.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Documento PDF',
            description: 'mimeType: application/pdf ou extensão .pdf.',
            child: TrCard(
              child: SizedBox(
                height: 300,
                child: const DocumentViewerSafePreview(
                  fileName: 'Contrato.pdf',
                  kind: DocumentViewerKind.pdf,
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'Documento de Imagem',
            description: 'mimeType: image/* ou extensões de imagem.',
            child: TrCard(
              child: SizedBox(
                height: 300,
                child: const DocumentViewerSafePreview(
                  fileName: 'foto-produto.jpg',
                  kind: DocumentViewerKind.image,
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'Tipo Não Suportado',
            description:
                'MimeTypes desconhecidos exibem uma tela com opção de download.',
            child: TrCard(
              child: SizedBox(
                height: 280,
                child: const DocumentViewerSafePreview(
                  fileName: 'anexo.zip',
                  kind: DocumentViewerKind.unsupported,
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'Viewer de Imagem com Zoom',
            description:
                'TrImageViewer suporta pinch, pan e duplo toque (1x a 5x).',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Gestos suportados',
                    style: ds.typography.titleSmall.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: ds.spacing.sm),
                  const VariantList(
                    variants: <VariantItem>[
                      VariantItem(
                        name: 'Pinch zoom',
                        description: '1x a 5x por gesto de pinça.',
                      ),
                      VariantItem(
                        name: 'Pan',
                        description: 'Arrastar quando ampliado.',
                      ),
                      VariantItem(
                        name: 'Duplo toque',
                        description: 'Zoom rápido para 2.5x.',
                      ),
                      VariantItem(
                        name: 'Reset',
                        description: 'Botão restaura o zoom inicial.',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Variantes',
            description: 'Entradas suportadas pelo visualizador.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'documentUrl',
                  description: 'Documento remoto (PDF ou imagem).',
                ),
                VariantItem(
                  name: 'documentBytes',
                  description: 'Documento em memória (Uint8List).',
                ),
                VariantItem(
                  name: 'heroTag',
                  description: 'Animação Hero entre lista e viewer.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
