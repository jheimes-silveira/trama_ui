import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

/// Fallback visual seguro para o [TrPdfViewer].
///
/// O [TrPdfViewer] depende de renderização nativa (Syncfusion) que pode não
/// estar disponível em ambientes de preview/teste headless ou em plataformas
/// sem suporte. Este widget reproduz a estrutura visual do visualizador
/// (toolbar + área do documento) sem montar o PlatformView nativo, evitando
/// `MissingPluginException`/`UnimplementedError` e servindo como estado de
/// fallback exibido enquanto o conteúdo nativo está indisponível.
class PdfViewerSafePreview extends StatelessWidget {
  /// Cria um [PdfViewerSafePreview].
  const PdfViewerSafePreview({
    super.key,
    this.fileName = 'documento.pdf',
    this.showToolbar = true,
    this.canJumpToPage = true,
  });

  /// Nome do arquivo exibido na toolbar.
  final String fileName;

  /// Se a toolbar do visualizador é exibida.
  final bool showToolbar;

  /// Se o indicador de página mostra "atual / total".
  final bool canJumpToPage;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: ds.colors.surfaceVariant,
        borderRadius: ds.borderRadius.md,
        border: Border.all(color: ds.colors.outlineVariant),
      ),
      child: Column(
        children: <Widget>[
          if (showToolbar) _buildToolbar(ds),
          Expanded(child: _buildDocumentPlaceholder(ds)),
        ],
      ),
    );
  }

  Widget _buildToolbar(TrTheme ds) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ds.spacing.md,
        vertical: ds.spacing.sm,
      ),
      decoration: BoxDecoration(
        color: ds.colors.surface,
        borderRadius: BorderRadius.only(
          topLeft: ds.borderRadius.md.topLeft,
          topRight: ds.borderRadius.md.topRight,
        ),
      ),
      child: Row(
        children: <Widget>[
          const TrIcon(TrIcons.fileText, color: Colors.red, size: 20),
          SizedBox(width: ds.spacing.sm),
          Expanded(
            child: Text(
              fileName,
              overflow: TextOverflow.ellipsis,
              style: ds.typography.bodySmall.copyWith(
                fontWeight: FontWeight.w600,
                color: ds.colors.onSurface,
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: ds.spacing.sm,
              vertical: ds.spacing.xxs,
            ),
            decoration: BoxDecoration(
              color: ds.colors.surfaceVariant,
              borderRadius: ds.borderRadius.sm,
            ),
            child: Text(
              canJumpToPage ? '1 / 1' : 'Página 1',
              style: ds.typography.labelSmall.copyWith(
                fontWeight: FontWeight.w600,
                color: ds.colors.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentPlaceholder(TrTheme ds) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          TrIcon(
            TrIcons.fileText,
            size: 48,
            color: ds.colors.onSurfaceVariant,
          ),
          SizedBox(height: ds.spacing.md),
          Text(
            'Pré-visualização do documento',
            style: ds.typography.bodyMedium.copyWith(
              fontWeight: FontWeight.w600,
              color: ds.colors.onSurface,
            ),
          ),
          SizedBox(height: ds.spacing.xxs),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: ds.spacing.lg),
            child: Text(
              'A renderização nativa do PDF é exibida quando a plataforma suporta '
              'o visualizador. Neste ambiente, mostramos um fallback visual seguro.',
              textAlign: TextAlign.center,
              style: ds.typography.bodySmall.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
