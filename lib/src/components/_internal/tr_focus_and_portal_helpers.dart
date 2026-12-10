import 'package:flutter/widgets.dart';

/// Estratégia aplicada quando um portal de sobreposição ultrapassa a viewport disponível.
enum TrPortalOverflowStrategy {
  /// Inverte os eixos de ancoragem para o lado oposto caso caiba melhor.
  flip,

  /// Mantém as âncoras e limita a sobreposição dentro dos limites seguros da viewport.
  shift,

  /// Tenta [flip] primeiro e depois aplica [shift] a qualquer excesso restante.
  flipThenShift,

  /// Mantém a posição ancorada original sem ajustes.
  none,
}

/// Resultado do cálculo de posicionamento de um portal de sobreposição em relação a um [Rect] alvo.
@immutable
final class TrPortalPlacementResult {
  const TrPortalPlacementResult({
    required this.offset,
    required this.targetAnchor,
    required this.followerAnchor,
    required this.flippedHorizontally,
    required this.flippedVertically,
  });

  /// Deslocamento superior esquerdo em coordenadas de tela para a sobreposição seguidora.
  final Offset offset;

  /// Âncora efetiva no widget alvo após qualquer ajuste de inversão.
  final Alignment targetAnchor;

  /// Âncora efetiva na sobreposição seguidora após qualquer ajuste de inversão.
  final Alignment followerAnchor;

  /// Indica se o eixo horizontal de ancoragem foi invertido.
  final bool flippedHorizontally;

  /// Indica se o eixo vertical de ancoragem foi invertido.
  final bool flippedVertically;

  /// O retângulo delimitador resultante de um seguidor com tamanho [followerSize].
  Rect followerRect(Size followerSize) => offset & followerSize;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrPortalPlacementResult &&
            other.offset == offset &&
            other.targetAnchor == targetAnchor &&
            other.followerAnchor == followerAnchor &&
            other.flippedHorizontally == flippedHorizontally &&
            other.flippedVertically == flippedVertically);
  }

  @override
  int get hashCode => Object.hash(
    offset,
    targetAnchor,
    followerAnchor,
    flippedHorizontally,
    flippedVertically,
  );
}

/// Calcula a posição de uma sobreposição ancorada com tratamento opcional de
/// inversão (flip) e deslocamento (shift) em relação a [viewportSize],
/// [viewInsets] (como o teclado na tela) e [padding].
TrPortalPlacementResult computeTrPortalPlacement({
  required Rect targetRect,
  required Size followerSize,
  required Size viewportSize,
  EdgeInsets viewInsets = EdgeInsets.zero,
  EdgeInsets padding = const EdgeInsets.all(8),
  Alignment targetAnchor = Alignment.bottomLeft,
  Alignment followerAnchor = Alignment.topLeft,
  Offset offset = Offset.zero,
  TrPortalOverflowStrategy overflow = TrPortalOverflowStrategy.flipThenShift,
}) {
  final safeBounds = Rect.fromLTRB(
    padding.left + viewInsets.left,
    padding.top + viewInsets.top,
    (viewportSize.width - padding.right - viewInsets.right).clamp(
      0.0,
      viewportSize.width,
    ),
    (viewportSize.height - padding.bottom - viewInsets.bottom).clamp(
      0.0,
      viewportSize.height,
    ),
  );

  Offset anchoredPosition(
    Alignment tAnchor,
    Alignment fAnchor,
    Offset effectiveOffset,
  ) {
    final targetPoint = tAnchor.withinRect(targetRect);
    final followerPoint = fAnchor.alongSize(followerSize);
    return targetPoint - followerPoint + effectiveOffset;
  }

  var effectiveTargetAnchor = targetAnchor;
  var effectiveFollowerAnchor = followerAnchor;
  var effectiveOffset = offset;
  var flippedHorizontally = false;
  var flippedVertically = false;

  var topLeft = anchoredPosition(
    effectiveTargetAnchor,
    effectiveFollowerAnchor,
    effectiveOffset,
  );

  final shouldFlip =
      overflow == TrPortalOverflowStrategy.flip ||
      overflow == TrPortalOverflowStrategy.flipThenShift;

  if (shouldFlip) {
    final overflowsVertically =
        topLeft.dy < safeBounds.top ||
        (topLeft.dy + followerSize.height) > safeBounds.bottom;
    if (overflowsVertically) {
      final candidateTarget = Alignment(
        effectiveTargetAnchor.x,
        -effectiveTargetAnchor.y,
      );
      final candidateFollower = Alignment(
        effectiveFollowerAnchor.x,
        -effectiveFollowerAnchor.y,
      );
      final candidateOffset = Offset(effectiveOffset.dx, -effectiveOffset.dy);
      final candidatePos = anchoredPosition(
        candidateTarget,
        candidateFollower,
        candidateOffset,
      );
      if (_verticalOverflowAmount(
            candidatePos.dy,
            followerSize.height,
            safeBounds,
          ) <
          _verticalOverflowAmount(
            topLeft.dy,
            followerSize.height,
            safeBounds,
          )) {
        effectiveTargetAnchor = candidateTarget;
        effectiveFollowerAnchor = candidateFollower;
        effectiveOffset = candidateOffset;
        topLeft = candidatePos;
        flippedVertically = true;
      }
    }

    final overflowsHorizontally =
        topLeft.dx < safeBounds.left ||
        (topLeft.dx + followerSize.width) > safeBounds.right;
    if (overflowsHorizontally) {
      final candidateTarget = Alignment(
        -effectiveTargetAnchor.x,
        effectiveTargetAnchor.y,
      );
      final candidateFollower = Alignment(
        -effectiveFollowerAnchor.x,
        effectiveFollowerAnchor.y,
      );
      final candidateOffset = Offset(-effectiveOffset.dx, effectiveOffset.dy);
      final candidatePos = anchoredPosition(
        candidateTarget,
        candidateFollower,
        candidateOffset,
      );
      if (_horizontalOverflowAmount(
            candidatePos.dx,
            followerSize.width,
            safeBounds,
          ) <
          _horizontalOverflowAmount(
            topLeft.dx,
            followerSize.width,
            safeBounds,
          )) {
        effectiveTargetAnchor = candidateTarget;
        effectiveFollowerAnchor = candidateFollower;
        effectiveOffset = candidateOffset;
        topLeft = candidatePos;
        flippedHorizontally = true;
      }
    }
  }

  final shouldShift =
      overflow == TrPortalOverflowStrategy.shift ||
      overflow == TrPortalOverflowStrategy.flipThenShift;

  if (shouldShift) {
    final maxX = safeBounds.right - followerSize.width;
    final maxY = safeBounds.bottom - followerSize.height;

    final clampedX = maxX < safeBounds.left
        ? safeBounds.left
        : topLeft.dx.clamp(safeBounds.left, maxX);
    final clampedY = maxY < safeBounds.top
        ? safeBounds.top
        : topLeft.dy.clamp(safeBounds.top, maxY);

    topLeft = Offset(clampedX, clampedY);
  }

  return TrPortalPlacementResult(
    offset: topLeft,
    targetAnchor: effectiveTargetAnchor,
    followerAnchor: effectiveFollowerAnchor,
    flippedHorizontally: flippedHorizontally,
    flippedVertically: flippedVertically,
  );
}

double _verticalOverflowAmount(double top, double height, Rect bounds) {
  final topOverflow = top < bounds.top ? bounds.top - top : 0.0;
  final bottom = top + height;
  final bottomOverflow = bottom > bounds.bottom ? bottom - bounds.bottom : 0.0;
  return topOverflow + bottomOverflow;
}

double _horizontalOverflowAmount(double left, double width, Rect bounds) {
  final leftOverflow = left < bounds.left ? bounds.left - left : 0.0;
  final right = left + width;
  final rightOverflow = right > bounds.right ? right - bounds.right : 0.0;
  return leftOverflow + rightOverflow;
}

/// Retorna `true` quando [mode] representa destaque de foco tradicional/por teclado.
bool isTrKeyboardFocusVisible(FocusHighlightMode mode) {
  return mode == FocusHighlightMode.traditional;
}

/// Determina se um contorno de foco deve ser renderizado.
bool shouldShowTrFocusOutline({
  required bool hasFocus,
  required FocusHighlightMode highlightMode,
  bool alwaysShow = false,
}) {
  if (!hasFocus) return false;
  return alwaysShow || isTrKeyboardFocusVisible(highlightMode);
}
