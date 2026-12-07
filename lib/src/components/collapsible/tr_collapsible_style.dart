import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Configuração visual e de animação para [TrCollapsible].
@immutable
final class TrCollapsibleStyle {
  /// Cria um [TrCollapsibleStyle].
  const TrCollapsibleStyle({
    this.duration = const Duration(milliseconds: 200),
    this.curve = Curves.easeInOutCubic,
    this.clipBehavior = Clip.hardEdge,
  });

  /// Deriva um [TrCollapsibleStyle] a partir de [theme].
  factory TrCollapsibleStyle.inherit(TrTheme theme) {
    return const TrCollapsibleStyle();
  }

  /// Duração da transição de expandir/recolher.
  final Duration duration;

  /// Curva aplicada à transição de expandir/recolher.
  final Curve curve;

  /// Comportamento de recorte aplicado durante a animação entre os estados recolhido e expandido.
  final Clip clipBehavior;

  /// Retorna uma cópia deste estilo com os campos informados substituídos.
  TrCollapsibleStyle copyWith({
    Duration? duration,
    Curve? curve,
    Clip? clipBehavior,
  }) {
    return TrCollapsibleStyle(
      duration: duration ?? this.duration,
      curve: curve ?? this.curve,
      clipBehavior: clipBehavior ?? this.clipBehavior,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrCollapsibleStyle &&
            other.duration == duration &&
            other.curve == curve &&
            other.clipBehavior == clipBehavior);
  }

  @override
  int get hashCode => Object.hash(duration, curve, clipBehavior);
}
