import 'dart:typed_data';

import 'package:trama_ui/src/iconography/iconography.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class TrPdfViewer extends StatefulWidget {
  const TrPdfViewer({
    required this.pdfBytes,
    super.key,
    this.fileName,
    this.controller,
    this.onPageChanged,
    this.showToolbar = true,
    this.enableDoubleTapZooming = true,
    this.canJumpToPage = true,
  });
  final Uint8List pdfBytes;
  final String? fileName;
  final PdfViewerController? controller;
  final void Function(int page, int total)? onPageChanged;
  final bool showToolbar;
  final bool enableDoubleTapZooming;
  final bool canJumpToPage;

  @override
  State<TrPdfViewer> createState() => _DSPdfViewerState();
}

class _DSPdfViewerState extends State<TrPdfViewer> {
  late PdfViewerController _controller;
  int _currentPage = 1;
  int _totalPages = 0;
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? PdfViewerController();
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: ds.colors.surfaceVariant,
        borderRadius: ds.borderRadius.md,
      ),
      child: Column(
        children: [
          if (widget.showToolbar) _buildToolbar(ds),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                bottomLeft: ds.borderRadius.md.bottomLeft,
                bottomRight: ds.borderRadius.md.bottomRight,
              ),
              child: _buildPdfContent(ds),
            ),
          ),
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
        children: [
          TrIcon(
            TrIcons.fileText,
            color: ds.colors.error,
            size: 20,
          ),
          SizedBox(width: ds.spacing.sm),
          Expanded(
            child: Text(
              widget.fileName ?? 'documento.pdf',
              style: ds.typography.bodySmall.copyWith(
                fontWeight: FontWeight.w600,
                color: ds.colors.onSurface,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (_totalPages > 0) ...[
            _buildPageNavigation(ds),
          ],
        ],
      ),
    );
  }

  Widget _buildPageNavigation(TrTheme ds) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: TrIcon(
            TrIcons.arrowBack,
            size: 18,
            color: _currentPage > 1 ? ds.colors.onSurface : ds.colors.disabled,
          ),
          onPressed: _currentPage > 1
              ? () => _controller.jumpToPage(_currentPage - 1)
              : null,
          tooltip: 'Página anterior',
          visualDensity: VisualDensity.compact,
        ),
        if (widget.canJumpToPage)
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
              '$_currentPage / $_totalPages',
              style: ds.typography.labelSmall.copyWith(
                fontWeight: FontWeight.w600,
                color: ds.colors.onSurface,
              ),
            ),
          )
        else
          Text(
            'Página $_currentPage',
            style: ds.typography.labelSmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
        IconButton(
          icon: TrIcon(
            TrIcons.arrowForward,
            size: 18,
            color: _currentPage < _totalPages
                ? ds.colors.onSurface
                : ds.colors.disabled,
          ),
          onPressed: _currentPage < _totalPages
              ? () => _controller.jumpToPage(_currentPage + 1)
              : null,
          tooltip: 'Próxima página',
          visualDensity: VisualDensity.compact,
        ),
      ],
    );
  }

  Widget _buildPdfContent(TrTheme ds) {
    if (_errorMessage != null) {
      return _buildErrorState(ds);
    }

    return Stack(
      children: [
        SfPdfViewer.memory(
          widget.pdfBytes,
          controller: _controller,
          enableDoubleTapZooming: widget.enableDoubleTapZooming,
          canShowScrollStatus: false,
          onPageChanged: (PdfPageChangedDetails details) {
            setState(() {
              _currentPage = details.newPageNumber;
            });
            widget.onPageChanged?.call(details.newPageNumber, _totalPages);
          },
          onDocumentLoaded: (PdfDocumentLoadedDetails details) {
            setState(() {
              _isLoading = false;
              _totalPages = details.document.pages.count;
            });
          },
          onDocumentLoadFailed: (PdfDocumentLoadFailedDetails details) {
            setState(() {
              _isLoading = false;
              _errorMessage = details.error;
            });
          },
        ),
        if (_isLoading) _buildLoadingState(ds),
      ],
    );
  }

  Widget _buildLoadingState(TrTheme ds) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            color: ds.colors.primary,
          ),
          SizedBox(height: ds.spacing.md),
          Text(
            'Carregando PDF...',
            style: ds.typography.bodySmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(TrTheme ds) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TrIcon(
            TrIcons.error,
            color: ds.colors.error,
            size: 48,
          ),
          SizedBox(height: ds.spacing.md),
          Text(
            'Erro ao carregar PDF',
            style: ds.typography.bodyMedium.copyWith(
              fontWeight: FontWeight.w600,
              color: ds.colors.error,
            ),
          ),
          if (_errorMessage != null) ...[
            SizedBox(height: ds.spacing.xs),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: ds.spacing.lg),
              child: Text(
                _errorMessage!,
                style: ds.typography.bodySmall.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
