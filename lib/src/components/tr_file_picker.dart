import 'dart:typed_data';

import 'package:trama_ui/src/iconography/tr_icon_button.dart';
import 'package:trama_ui/src/iconography/tr_icons.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:super_drag_and_drop/super_drag_and_drop.dart';

class TrFilePicker extends StatefulWidget {
  const TrFilePicker({
    required this.label,
    required this.onChanged,
    super.key,
    this.imageUrl,
    this.isUploading = false,
    this.height,
    this.maxSizeInMB = 5,
  });
  final String? imageUrl;
  final String label;
  final void Function(Uint8List? bytes, String? fileName) onChanged;
  final bool isUploading;
  final double? height;
  final int maxSizeInMB;

  @override
  State<TrFilePicker> createState() => _DSFilePickerState();
}

class _DSFilePickerState extends State<TrFilePicker> {
  Uint8List? _selectedBytes;
  String? _selectedFileName;
  String? _errorMessage;

  static const _allowedExtensions = [
    'jpg',
    'jpeg',
    'png',
    'gif',
    'webp',
    'pdf',
    'doc',
    'docx',
  ];

  Future<void> _pickFile() async {
    if (widget.isUploading) return;

    setState(() => _errorMessage = null);

    final result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: _allowedExtensions,
      withData: true,
    );

    if (result != null && result.files.isNotEmpty) {
      final file = result.files.single;
      final bytes = file.bytes;

      if (!_validateFileSize(bytes, file.name)) return;

      setState(() {
        _selectedBytes = bytes;
        _selectedFileName = file.name;
      });
      widget.onChanged(bytes, file.name);
    }
  }

  bool _validateFileSize(Uint8List? bytes, String fileName) {
    if (bytes == null) return false;

    final sizeInMB = bytes.length / (1024 * 1024);
    if (sizeInMB > widget.maxSizeInMB) {
      setState(() {
        _errorMessage = 'Arquivo muito grande. Máximo ${widget.maxSizeInMB}MB.';
      });
      return false;
    }
    return true;
  }

  void _removeFile() {
    setState(() {
      _selectedBytes = null;
      _selectedFileName = null;
      _errorMessage = null;
    });
    widget.onChanged(null, null);
  }

  bool get _hasFile => widget.imageUrl != null || _selectedBytes != null;

  bool get _isImage {
    if (_selectedFileName == null) return true;
    final ext = _selectedFileName!.split('.').last.toLowerCase();
    return ['jpg', 'jpeg', 'png', 'gif', 'webp'].contains(ext);
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DropRegion(
      formats: Formats.standardFormats,
      onDropOver: (event) => DropOperation.copy,
      onPerformDrop: (event) async {
        await _handleDroppedFile(event);
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.label, style: ds.typography.labelLarge),
          SizedBox(height: ds.spacing.xs),
          InkWell(
            onTap: _pickFile,
            borderRadius: ds.borderRadius.md,
            child: Container(
              height: widget.height ?? 180,
              width: double.infinity,
              decoration: BoxDecoration(
                color: ds.colors.surfaceVariant.withValues(alpha: 0.5),
                borderRadius: ds.borderRadius.md,
                border: Border.all(
                  color: _errorMessage != null
                      ? ds.colors.error
                      : _hasFile
                      ? ds.colors.outlineVariant
                      : ds.colors.outlineVariant,
                  style: _hasFile ? BorderStyle.solid : BorderStyle.none,
                ),
              ),
              child: Stack(
                children: [
                  if (!_hasFile)
                    CustomPaint(
                      painter: _DashedBorderPainter(
                        color: _errorMessage != null
                            ? ds.colors.error
                            : ds.colors.outlineVariant,
                        radius: ds.borderRadius.md.topLeft.x,
                      ),
                      child: Container(),
                    ),
                  Center(
                    child: _buildContent(context),
                  ),
                  if (_hasFile && !widget.isUploading)
                    Positioned(
                      top: ds.spacing.xs,
                      right: ds.spacing.xs,
                      child: TrIconButton(
                        onPressed: _removeFile,
                        icon: TrIcons.close,
                        size: 20,
                        color: ds.colors.onSurface,
                      ),
                    ),
                  if (widget.isUploading)
                    Container(
                      decoration: BoxDecoration(
                        color: ds.colors.surface.withValues(alpha: 0.7),
                        borderRadius: ds.borderRadius.md,
                      ),
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const CircularProgressIndicator(),
                            SizedBox(height: ds.spacing.sm),
                            Text(
                              'Enviando...',
                              style: ds.typography.labelMedium,
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          if (_errorMessage != null) ...[
            SizedBox(height: ds.spacing.xs),
            Text(
              _errorMessage!,
              style: ds.typography.labelSmall.copyWith(color: ds.colors.error),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _handleDroppedFile(PerformDropEvent event) async {
    setState(() => _errorMessage = null);

    final item = event.session.items.first;
    final reader = item.dataReader;
    if (reader == null) return;

    // Try to get image formats first
    if (reader.canProvide(Formats.png)) {
      reader.getFile(Formats.png, (file) async {
        final bytes = await file.readAll();
        final name = file.fileName ?? 'file.png';
        if (_validateFileSize(bytes, name)) {
          setState(() {
            _selectedBytes = bytes;
            _selectedFileName = name;
          });
          widget.onChanged(bytes, name);
        }
      });
    } else if (reader.canProvide(Formats.jpeg)) {
      reader.getFile(Formats.jpeg, (file) async {
        final bytes = await file.readAll();
        final name = file.fileName ?? 'file.jpg';
        if (_validateFileSize(bytes, name)) {
          setState(() {
            _selectedBytes = bytes;
            _selectedFileName = name;
          });
          widget.onChanged(bytes, name);
        }
      });
    } else if (reader.canProvide(Formats.pdf)) {
      reader.getFile(Formats.pdf, (file) async {
        final bytes = await file.readAll();
        final name = file.fileName ?? 'file.pdf';
        if (_validateFileSize(bytes, name)) {
          setState(() {
            _selectedBytes = bytes;
            _selectedFileName = name;
          });
          widget.onChanged(bytes, name);
        }
      });
    }
  }

  Widget _buildContent(BuildContext context) {
    final ds = TrTheme.of(context);

    if (_selectedBytes != null) {
      if (_isImage) {
        return Image.memory(
          _selectedBytes!,
          fit: BoxFit.contain,
        );
      } else {
        return _buildFilePreview(ds);
      }
    }

    if (widget.imageUrl != null && widget.imageUrl!.isNotEmpty) {
      return Image.network(
        widget.imageUrl!,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(PhosphorIcons.warningCircle, color: ds.colors.error),
            Text('Erro ao carregar imagem', style: ds.typography.bodySmall),
          ],
        ),
      );
    }

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          PhosphorIcons.cloudArrowUp,
          size: 48,
          color: ds.colors.onSurfaceVariant,
        ),
        SizedBox(height: ds.spacing.sm),
        Text(
          'Clique ou arraste um arquivo aqui',
          style: ds.typography.bodyMedium.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
        Text(
          'Imagem, PDF, DOC • Máx. ${widget.maxSizeInMB}MB',
          style: ds.typography.labelSmall.copyWith(
            color: ds.colors.onSurfaceVariant.withValues(alpha: 0.7),
          ),
        ),
      ],
    );
  }

  Widget _buildFilePreview(TrTheme ds) {
    final ext = _selectedFileName?.split('.').last.toLowerCase() ?? '';
    IconData icon;
    Color color;

    switch (ext) {
      case 'pdf':
        icon = PhosphorIcons.filePdf;
        color = ds.colors.error;
      case 'doc':
      case 'docx':
        icon = PhosphorIcons.fileDoc;
        color = ds.colors.primary;
      default:
        icon = PhosphorIcons.file;
        color = ds.colors.onSurfaceVariant;
    }

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 48, color: color),
        SizedBox(height: ds.spacing.sm),
        Text(
          _selectedFileName ?? 'Arquivo selecionado',
          style: ds.typography.bodyMedium.copyWith(
            color: ds.colors.onSurface,
          ),
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  _DashedBorderPainter({
    required this.color,
    required this.radius,
  });
  final Color color;
  final double radius;

  static const double strokeWidth = 1.5;
  static const double dashWidth = 5;
  static const double dashSpace = 3;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(0, 0, size.width, size.height),
          Radius.circular(radius),
        ),
      );

    final dashedPath = Path();
    for (final metric in path.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        dashedPath.addPath(
          metric.extractPath(distance, distance + dashWidth),
          Offset.zero,
        );
        distance += dashWidth + dashSpace;
      }
    }
    canvas.drawPath(dashedPath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
