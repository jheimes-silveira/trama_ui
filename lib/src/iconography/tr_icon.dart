import 'package:trama_ui/src/iconography/tr_icon_data.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// Ícone do DS a partir de um [TrIconData] (Phosphor Icons).
class TrIcon extends StatelessWidget {
  const TrIcon(
    this.data, {
    super.key,
    this.size,
    this.color,
    this.weight,
  });

  final TrIconData data;
  final double? size;
  final Color? color;
  final double? weight;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final iconTheme = IconTheme.of(context);
    final effectiveSize = size ?? iconTheme.size ?? 24;
    final ink = color ?? iconTheme.color ?? ds.colors.onSurface;

    return PhosphorIcon(
      data.icon,
      size: effectiveSize,
      color: ink,
      semanticLabel: data.semanticLabel,
    );
  }
}
