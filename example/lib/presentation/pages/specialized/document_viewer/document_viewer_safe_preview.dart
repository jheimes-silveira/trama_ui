import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

/// Tipo de documento representado pelo [DocumentViewerSafePreview].
enum DocumentViewerKind { pdf, image, unsupported }

/// Fallback visual seguro para o [TrDocumentViewer].
///
/// O [TrDocumentViewer] monta renderização nativa (Syncfusion para PDF) e
/// provedores de imagem de rede, que podem não estar disponíveis em ambientes
/// de preview/teste headless ou em plataformas sem suporte. Este widget
/// reproduz a estrutura visual do visualizador (barra superior + área do
/// documento) sem montar o PlatformView nativo nem acessar a rede, evitando
/// `MissingPluginException`/`UnimplementedError`/erros de rede.
class DocumentViewerSafePreview extends StatelessWidget {
  /// Cria um [DocumentViewerSafePreview].
  const DocumentViewerSafePreview({
    super.key,
    this.fileName = 'documento.pdf',
    this.kind = DocumentViewerKind.pdf,
  });

  /// Nome do arquivo exibido na barra superior.
  final String fileName;

  /// Tipo de documento representado.
  final DocumentViewerKind kind;

  TrIconData get _icon {
    switch (kind) {
      case DocumentViewerKind.pdf:
        return TrIcons.fileText;
      case DocumentViewerKind.image:
        return TrIcons.image;
      case DocumentViewerKind.unsupported:
        return TrIcons.imageBroken;
    }
  }

  String get _label {
    switch (kind) {
      case DocumentViewerKind.pdf:
        return 'Pré-visualização do PDF';
      case DocumentViewerKind.image:
        return 'Pré-visualização da imagem';
      case DocumentViewerKind.unsupported:
        return 'Tipo de arquivo não suportado';
    }
  }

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
          _buildTopBar(ds),
          Expanded(child: _buildDocumentArea(ds)),
        ],
      ),
    );
  }

  Widget _buildTopBar(TrTheme ds) {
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
          TrIcon(_icon, size: 20, color: ds.colors.primary),
          SizedBox(width: ds.spacing.sm),
          Expanded(
            child: Text(
              fileName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: ds.typography.bodySmall.copyWith(
                fontWeight: FontWeight.w600,
                color: ds.colors.onSurface,
              ),
            ),
          ),
          TrIcon(
            TrIcons.arrowsOutCardinal,
            size: 18,
            color: ds.colors.onSurfaceVariant,
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentArea(TrTheme ds) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          TrIcon(_icon, size: 48, color: ds.colors.onSurfaceVariant),
          SizedBox(height: ds.spacing.md),
          Text(
            _label,
            style: ds.typography.bodyMedium.copyWith(
              fontWeight: FontWeight.w600,
              color: ds.colors.onSurface,
            ),
          ),
          SizedBox(height: ds.spacing.xxs),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: ds.spacing.lg),
            child: Text(
              'A renderização nativa é exibida quando a plataforma suporta o '
              'visualizador. Neste ambiente, mostramos um fallback visual '
              'seguro com zoom e navegação.',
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
