import 'package:trama_ui/src/iconography/tr_icon.dart';
import 'package:trama_ui/src/iconography/tr_icon_data.dart';
import 'package:flutter/material.dart';

/// Botão de ícone do DS com hit target padrão do Material ([IconButton]).
class TrIconButton extends StatelessWidget {
  const TrIconButton({
    required this.onPressed,
    required this.icon,
    super.key,
    this.size,
    this.color,
    this.tooltip,
    this.style,
    this.visualDensity,
    this.padding,
    this.alignment = Alignment.center,
    this.fit = BoxFit.contain,
  });

  final VoidCallback? onPressed;
  final TrIconData icon;
  final double? size;
  final Color? color;
  final String? tooltip;
  final ButtonStyle? style;
  final VisualDensity? visualDensity;
  final EdgeInsetsGeometry? padding;
  final AlignmentGeometry alignment;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      tooltip: tooltip ?? icon.semanticLabel,
      style: style,
      visualDensity: visualDensity,
      padding: padding,
      icon: TrIcon(
        icon,
        size: size,
        color: color,
      ),
    );
  }
}
