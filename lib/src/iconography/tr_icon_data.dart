import 'package:flutter/widgets.dart';

/// DS icon reference (PhosphorIconData + optional accessibility label).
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
