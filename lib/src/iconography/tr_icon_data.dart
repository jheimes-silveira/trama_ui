import 'package:flutter/widgets.dart';

/// Referência de ícone do DS (`PhosphorIconData` + rótulo de acessibilidade opcional).
@immutable
class TrIconData {
  const TrIconData(this.icon, {this.semanticLabel});

  final IconData icon;
  final String? semanticLabel;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TrIconData &&
          runtimeType == other.runtimeType &&
          icon == other.icon &&
          semanticLabel == other.semanticLabel;

  @override
  int get hashCode => Object.hash(icon, semanticLabel);
}
