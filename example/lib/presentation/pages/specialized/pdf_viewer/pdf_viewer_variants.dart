import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';
import 'pdf_viewer_safe_preview.dart';

/// Variants showcase for [TrPdfViewer].
class PdfViewerVariantsPage extends StatelessWidget {
  /// Creates a [PdfViewerVariantsPage].
  const PdfViewerVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrPdfViewer — Variantes',
      description:
          'Com/sem toolbar, com navegação por página e estados visuais.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Com Toolbar e Navegação',
            description:
                'showToolbar: true e canJumpToPage: true (padrão).',
            child: TrCard(
              child: SizedBox(
                height: 300,
                child: PdfViewerSafePreview(
                  fileName: 'Contrato.pdf',
                  showToolbar: true,
                  canJumpToPage: true,
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'Sem Toolbar',
            description: 'showToolbar: false exibe apenas o documento.',
            child: TrCard(
              child: SizedBox(
                height: 280,
                child: PdfViewerSafePreview(
                  showToolbar: false,
                  canJumpToPage: false,
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'Indicador de Página Simples',
            description: 'canJumpToPage: false mostra apenas "Página N".',
            child: TrCard(
              child: SizedBox(
                height: 260,
                child: PdfViewerSafePreview(
                  fileName: 'Relatório Mensal.pdf',
                  showToolbar: true,
                  canJumpToPage: false,
                ),
              ),
            ),
          ),
          const ComponentSection(
            title: 'Estados Internos do Visualizador',
            description: 'Estados tratados pelo componente real.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'Carregando',
                  description: 'Indicador circular enquanto o PDF carrega.',
                ),
                VariantItem(
                  name: 'Carregado',
                  description: 'Páginas navegáveis com zoom.',
                ),
                VariantItem(
                  name: 'Erro',
                  description: 'Mensagem de erro quando o carregamento falha.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
