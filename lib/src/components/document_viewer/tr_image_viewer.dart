import 'dart:typed_data';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:photo_view/photo_view.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Visualizador de imagem fullscreen com zoom e gestos.
///
/// Suporta:
/// - Pinch para zoom (1x a 5x)
/// - Pan/arrastar quando ampliado
/// - Duplo toque para zoom rápido
/// - Indicador de carregamento
/// - Tratamento de erros
///
/// Uso:
/// ```dart
/// Navigator.of(context).push(
///   MaterialPageRoute(
///     builder: (_) => TrImageViewer(
///       imageUrl: 'https://exemplo.com/imagem.jpg',
///       heroTag: 'doc-123',
///     ),
///   ),
/// );
/// ```
class TrImageViewer extends StatefulWidget {
  const TrImageViewer({
    super.key,
    this.imageUrl,
    this.imageBytes,
    this.heroTag,
    this.backgroundColor,
    this.minScale = 1.0,
    this.maxScale = 5.0,
    this.initialScale,
    this.onScaleChanged,
  }) : assert(
         imageUrl != null || imageBytes != null,
         'Either imageUrl or imageBytes must be provided',
       );

  /// URL da imagem para carregar.
  final String? imageUrl;

  /// Bytes da imagem (alternativa a URL).
  final Uint8List? imageBytes;

  /// Tag do Hero para animação de transição.
  final String? heroTag;

  /// Cor de fundo do visualizador.
  final Color? backgroundColor;

  /// Escala mínima de zoom.
  final double minScale;

  /// Escala máxima de zoom.
  final double maxScale;

  /// Escala inicial (se null, usa minScale).
  final double? initialScale;

  /// Callback chamado quando a escala muda.
  final ValueChanged<double>? onScaleChanged;

  @override
  State<TrImageViewer> createState() => _DSImageViewerState();
}

class _DSImageViewerState extends State<TrImageViewer> {
  late PhotoViewController _controller;
  late double _currentScale;
  final bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _controller = PhotoViewController();
    _currentScale = widget.initialScale ?? widget.minScale;
    _controller.outputStateStream.listen(_onScaleChanged);
  }

  void _onScaleChanged(PhotoViewControllerValue state) {
    if (mounted && state.scale != null) {
      setState(() {
        _currentScale = state.scale!.clamp(widget.minScale, widget.maxScale);
      });
      widget.onScaleChanged?.call(_currentScale);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onDoubleTap(TapDownDetails details) {
    if (_currentScale > widget.minScale) {
      _controller.scale = widget.minScale;
      _controller.position = Offset.zero;
    } else {
      final screenSize = MediaQuery.of(context).size;
      final position = details.localPosition;
      const newScale = 2.5;
      _controller.scale = newScale.clamp(widget.minScale, widget.maxScale);
      _controller.position = Offset(
        (screenSize.width / 2 - position.dx) * (newScale - 1) / newScale,
        (screenSize.height / 2 - position.dy) * (newScale - 1) / newScale,
      );
    }
  }

  void _resetZoom() {
    _controller.scale = widget.minScale;
    _controller.position = Offset.zero;
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final stageForeground = Theme.of(context).brightness == Brightness.dark
        ? ds.colors.onSurface
        : ds.colors.onInverseSurface;
    final backgroundColor = widget.backgroundColor ?? ds.colors.scrim;

    return Scaffold(
      backgroundColor: backgroundColor,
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
        actions: [
          // Indicador de zoom
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Center(
              child: Text(
                '${(_currentScale * 100).toInt()}%',
                style: ds.typography.bodyMedium.copyWith(
                  color: stageForeground,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          // Botão de reset
          IconButton(
            icon: const Icon(Icons.crop_free),
            onPressed: _currentScale != widget.minScale ? _resetZoom : null,
            tooltip: 'Resetar zoom',
          ),
        ],
      ),
      body: Stack(
        children: [
          GestureDetector(
            onDoubleTapDown: _onDoubleTap,
            child: PhotoView(
              controller: _controller,
              backgroundDecoration: BoxDecoration(color: backgroundColor),
              minScale: PhotoViewComputedScale.contained * widget.minScale,
              maxScale: PhotoViewComputedScale.covered * widget.maxScale,
              initialScale: PhotoViewComputedScale.contained * _currentScale,
              heroAttributes: widget.heroTag != null
                  ? PhotoViewHeroAttributes(tag: widget.heroTag!)
                  : null,
              imageProvider: _getImageProvider(),
              loadingBuilder: (context, event) => _buildLoading(),
              errorBuilder: (context, error, stackTrace) =>
                  _buildError(error.toString()),
            ),
          ),
          if (_isLoading) _buildLoadingOverlay(),
        ],
      ),
    );
  }

  ImageProvider _getImageProvider() {
    if (widget.imageBytes != null) {
      return MemoryImage(widget.imageBytes!);
    }
    if (widget.imageUrl != null) {
      return CachedNetworkImageProvider(widget.imageUrl!);
    }
    return const AssetImage('assets/placeholder.png');
  }

  Widget _buildLoading() {
    return const SizedBox.shrink();
  }

  Widget _buildLoadingOverlay() {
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
              'Carregando imagem...',
              style: ds.typography.bodyMedium.copyWith(color: stageForeground),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildError(String message) {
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
              'Erro ao carregar imagem',
              style: ds.typography.titleMedium.copyWith(
                color: stageForeground,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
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
