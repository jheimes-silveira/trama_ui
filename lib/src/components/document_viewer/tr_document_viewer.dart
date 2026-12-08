import 'dart:typed_data';

import 'package:trama_ui/src/components/document_viewer/tr_image_viewer.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

/// Visualizador de documento fullscreen.
///
/// Detecta automaticamente o tipo de documento (imagem ou PDF)
/// e exibe o visualizador apropriado com zoom.
///
/// Uso:
/// ```dart
/// Navigator.of(context).push(
///   MaterialPageRoute(
///     builder: (_) => TrDocumentViewer(
///       documentUrl: 'https://exemplo.com/doc.pdf',
///       mimeType: 'application/pdf',
///     ),
///   ),
/// );
/// ```
class TrDocumentViewer extends StatelessWidget {
  const TrDocumentViewer({
    super.key,
    this.documentUrl,
    this.documentBytes,
    required this.mimeType,
    this.fileName,
    this.heroTag,
  }) : assert(documentUrl != null || documentBytes != null,
            'Either documentUrl or documentBytes must be provided');

  /// URL do documento.
  final String? documentUrl;

  /// Bytes do documento.
  final Uint8List? documentBytes;

  /// MIME type do documento.
  final String mimeType;

  /// Nome do arquivo (para display).
  final String? fileName;

  /// Tag do Hero para animação de transição.
  final String? heroTag;

  /// Verifica se é um PDF.
  bool get _isPdf =>
      mimeType.toLowerCase() == 'application/pdf' ||
      (fileName?.toLowerCase().endsWith('.pdf') ?? false);

  /// Verifica se é uma imagem.
  bool get _isImage =>
      mimeType.toLowerCase().startsWith('image/') ||
      _imageExtensions.any(
          (ext) => fileName?.toLowerCase().endsWith('.$ext') ?? false);

  static const _imageExtensions = ['jpg', 'jpeg', 'png', 'webp', 'gif', 'bmp'];

  /// Abre o visualizador de documento em fullscreen.
  ///
  /// [mimeType] - MIME type do documento
  /// [fileName] - Nome do arquivo
  /// [heroTag] - Tag para animação Hero (opcional)
  ///
  /// Retorna um Future que completa quando o visualizador é fechado.
  static Future<void> open({
    required BuildContext context,
    required String mimeType,
    String? documentUrl,
    Uint8List? documentBytes,
    String? fileName,
    String? heroTag,
  }) {
    final ds = TrTheme.of(context);
    return Navigator.of(context).push(
      PageRouteBuilder(
        opaque: false,
        barrierColor: ds.colors.scrim.withValues(alpha: 0.87),
        pageBuilder: (context, animation, secondaryAnimation) {
          return TrDocumentViewer(
            documentUrl: documentUrl,
            documentBytes: documentBytes,
            mimeType: mimeType,
            fileName: fileName,
            heroTag: heroTag,
          );
        },
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isPdf) {
      return _buildPdfViewer(context);
    }

    if (_isImage) {
      return _buildImageViewer(context);
    }

    return _buildUnsupportedViewer(context);
  }

  Widget _buildImageViewer(BuildContext context) {
    if (documentBytes != null) {
      return TrImageViewer(
        imageBytes: documentBytes,
        heroTag: heroTag,
      );
    }

    return TrImageViewer(
      imageUrl: documentUrl,
      heroTag: heroTag,
    );
  }

  Widget _buildPdfViewer(BuildContext context) {
    final ds = TrTheme.of(context);
    final stageForeground = Theme.of(context).brightness == Brightness.dark
        ? ds.colors.onSurface
        : ds.colors.onInverseSurface;

    return Scaffold(
      backgroundColor: ds.colors.scrim,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: ds.colors.scrim.withValues(alpha: 0.54),
        foregroundColor: stageForeground,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.of(context).pop(),
          tooltip: 'Fechar',
        ),
        title: fileName != null
            ? Text(
                fileName!,
                style: const TextStyle(fontSize: 14),
                overflow: TextOverflow.ellipsis,
              )
            : null,
        centerTitle: true,
      ),
      body: _PdfViewerContent(
        documentBytes: documentBytes,
        documentUrl: documentUrl,
        fileName: fileName,
      ),
    );
  }

  Widget _buildUnsupportedViewer(BuildContext context) {
    final ds = TrTheme.of(context);

    return Scaffold(
      backgroundColor: ds.colors.surface,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: ds.colors.surface,
        foregroundColor: ds.colors.onSurface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(PhosphorIcons.x),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          fileName ?? 'Documento',
          style: const TextStyle(fontSize: 16),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              PhosphorIcons.fileDoc,
              size: 80,
              color: ds.colors.onSurfaceVariant,
            ),
            const SizedBox(height: 16),
            Text(
              'Tipo de arquivo não suportado',
              style: ds.typography.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              mimeType,
              style: ds.typography.bodySmall.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
            if (documentUrl != null) ...[
              const SizedBox(height: 24),
              TextButton.icon(
                onPressed: () {
                  // TODO(fixme): Implementar download
                },
                icon: const Icon(Icons.download),
                label: const Text('Baixar arquivo'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Widget interno para visualizar PDFs.
///
/// Usa SfPdfViewer do Syncfusion para renderizar PDFs.
class _PdfViewerContent extends StatefulWidget {
  const _PdfViewerContent({
    this.documentBytes,
    this.documentUrl,
    this.fileName,
  });

  final Uint8List? documentBytes;
  final String? documentUrl;
  final String? fileName;

  @override
  State<_PdfViewerContent> createState() => _PdfViewerContentState();
}

class _PdfViewerContentState extends State<_PdfViewerContent> {
  final PdfViewerController _controller = PdfViewerController();
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        _buildPdfViewer(),
        if (_isLoading) _buildLoading(),
        if (_errorMessage != null) _buildError(),
      ],
    );
  }

  Widget _buildPdfViewer() {
    // Para URLs, precisamos primeiro baixar os bytes
    if (widget.documentBytes == null && widget.documentUrl != null) {
      return FutureBuilder<Uint8List>(
        future: _downloadPdf(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError || snapshot.data == null) {
            return Center(
              child: Text('Erro ao baixar PDF: ${snapshot.error}'),
            );
          }
          return _buildPdfViewerWithBytes(snapshot.data!);
        },
      );
    }

    if (widget.documentBytes != null) {
      return _buildPdfViewerWithBytes(widget.documentBytes!);
    }

    return const Center(child: Text('Nenhum conteúdo disponível'));
  }

  Widget _buildPdfViewerWithBytes(Uint8List bytes) {
    return SfPdfViewer.memory(
      bytes,
      controller: _controller,
      enableDoubleTapZooming: true,
      canShowScrollStatus: false,
      onPageChanged: (PdfPageChangedDetails details) {
        // Página alterada — pode atualizar a UI se necessário
      },
      onDocumentLoaded: (PdfDocumentLoadedDetails details) {
        setState(() {
          _isLoading = false;
        });
      },
      onDocumentLoadFailed: (PdfDocumentLoadFailedDetails details) {
        setState(() {
          _isLoading = false;
          _errorMessage = details.error;
        });
      },
    );
  }

  Future<Uint8List> _downloadPdf() async {
    // Implementação simples — em produção, use o pacote http
    throw UnimplementedError('Download PDF not implemented');
  }

  Widget _buildLoading() {
    final ds = TrTheme.of(context);
    final stageForeground = Theme.of(context).brightness == Brightness.dark
        ? ds.colors.onSurface
        : ds.colors.onInverseSurface;

    return ColoredBox(
      color: ds.colors.scrim.withValues(alpha: 0.54),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(color: stageForeground),
            const SizedBox(height: 16),
            Text(
              'Carregando PDF...',
              style: ds.typography.bodyMedium.copyWith(color: stageForeground),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildError() {
    final ds = TrTheme.of(context);
    final stageForeground = Theme.of(context).brightness == Brightness.dark
        ? ds.colors.onSurface
        : ds.colors.onInverseSurface;

    return ColoredBox(
      color: ds.colors.scrim.withValues(alpha: 0.87),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline, color: ds.colors.error, size: 64),
            const SizedBox(height: 16),
            Text(
              'Erro ao carregar PDF',
              style: ds.typography.titleMedium.copyWith(color: stageForeground),
            ),
            const SizedBox(height: 8),
            Text(
              _errorMessage ?? '',
              style: ds.typography.bodySmall.copyWith(
                color: stageForeground.withValues(alpha: 0.7),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
