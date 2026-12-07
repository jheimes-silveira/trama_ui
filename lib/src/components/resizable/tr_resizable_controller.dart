import 'dart:math' as math;

import 'package:flutter/foundation.dart';

/// Controlador que gerencia proporções normalizadas de painéis para [TrResizable].
///
/// Garante que [ratios] contenha sempre ao menos 2 entradas, permaneça não negativo,
/// some `1.0` e respeite as restrições de `minExtent` por painel.
class TrResizableController extends ChangeNotifier {
  /// Cria um [TrResizableController].
  ///
  /// [initialRatios] deve conter ao menos 2 valores finitos e não negativos cuja
  /// soma seja estritamente positiva; eles são normalizados automaticamente para somar `1.0`.
  TrResizableController({
    List<double> initialRatios = const <double>[0.5, 0.5],
    List<double>? minExtents,
    this.minExtent = 0.0,
    this.minRatio = 0.0,
  }) : assert(minExtent >= 0.0, 'minExtent must not be negative'),
       assert(
         minRatio >= 0.0 && minRatio < 0.5,
         'minRatio must be in [0.0, 0.5)',
       ),
       _minExtents = minExtents != null ? List<double>.from(minExtents) : null {
    if (initialRatios.length < 2) {
      throw ArgumentError.value(
        initialRatios,
        'initialRatios',
        'TrResizableController requires at least 2 panels.',
      );
    }
    if (_minExtents != null) {
      for (var i = 0; i < _minExtents!.length; i++) {
        if (_minExtents![i] < 0 || !_minExtents![i].isFinite) {
          throw ArgumentError.value(
            _minExtents![i],
            'minExtents[$i]',
            'Minimum extent must be finite and non-negative.',
          );
        }
      }
    }

    final normalized = _normalizeRatios(initialRatios);
    _initialRatios = List<double>.unmodifiable(normalized);
    _ratios = List<double>.from(normalized);
  }

  static const double _epsilon = 1e-12;

  late final List<double> _initialRatios;
  late List<double> _ratios;
  List<double>? _minExtents;

  /// Extensão mínima padrão do painel em pixels lógicos quando [minExtents] não
  /// especifica um valor para determinado índice de painel.
  final double minExtent;

  /// Proporção mínima normalizada de fallback usada quando [resize] é invocado sem
  /// `totalExtent`.
  final double minRatio;

  /// Visão não modificável das proporções normalizadas atuais dos painéis com soma `1.0`.
  List<double> get ratios => List<double>.unmodifiable(_ratios);

  /// Visão não modificável das proporções normalizadas iniciais dos painéis.
  List<double> get initialRatios => _initialRatios;

  /// Número de painéis gerenciados.
  int get panelCount => _ratios.length;

  /// Retorna a extensão mínima configurada em pixels para o painel [index].
  double minExtentFor(int index) {
    RangeError.checkValidIndex(index, _ratios, 'index');
    final list = _minExtents;
    if (list != null && index < list.length) {
      return list[index];
    }
    return minExtent;
  }

  /// Atualiza as extensões mínimas em pixels por painel sem notificar listeners.
  void updateMinExtents(List<double>? minExtents) {
    if (minExtents != null) {
      for (var i = 0; i < minExtents.length; i++) {
        if (minExtents[i] < 0 || !minExtents[i].isFinite) {
          throw ArgumentError.value(
            minExtents[i],
            'minExtents[$i]',
            'Minimum extent must be finite and non-negative.',
          );
        }
      }
      _minExtents = List<double>.from(minExtents);
    } else {
      _minExtents = null;
    }
  }

  /// Ajusta a divisão em [index] (`0 .. panelCount - 2`) pela variação normalizada
  /// [deltaRatio], deslocando espaço entre os painéis `index` e `index + 1`
  /// enquanto aplica as restrições de `minExtent` e preserva a soma `1.0`.
  ///
  /// Não notifica listeners quando o estado efetivo não muda.
  void resize(
    int index,
    double deltaRatio, {
    double? totalExtent,
    List<double>? minExtents,
    double? minExtentOverride,
  }) {
    RangeError.checkValueInInterval(index, 0, _ratios.length - 2, 'index');
    if (!deltaRatio.isFinite || deltaRatio.abs() <= _epsilon) {
      return;
    }

    final currentLeft = _ratios[index];
    final currentRight = _ratios[index + 1];
    final pairSum = currentLeft + currentRight;

    var minLeft = _effectiveMinRatio(
      index,
      totalExtent: totalExtent,
      minExtents: minExtents,
      minExtentOverride: minExtentOverride,
    );
    var minRight = _effectiveMinRatio(
      index + 1,
      totalExtent: totalExtent,
      minExtents: minExtents,
      minExtentOverride: minExtentOverride,
    );

    if (minLeft + minRight > pairSum) {
      final minTotal = minLeft + minRight;
      if (minTotal > 0) {
        final scale = pairSum / minTotal;
        minLeft *= scale;
        minRight *= scale;
      } else {
        minLeft = 0.0;
        minRight = 0.0;
      }
    }

    final maxLeft = math.max(minLeft, pairSum - minRight);
    final newLeft = (currentLeft + deltaRatio).clamp(minLeft, maxLeft);
    final newRight = pairSum - newLeft;

    if ((newLeft - currentLeft).abs() <= _epsilon) {
      return;
    }

    _ratios[index] = newLeft;
    _ratios[index + 1] = newRight;
    _reconcileSum();
    notifyListeners();
  }

  /// Define a proporção do painel [index] em relação à extensão combinada de
  /// `[index, index + 1]`, aplicando restrições e preservando a soma `1.0`.
  void setPairRatio(
    int index,
    double targetLeftRatio, {
    double? totalExtent,
    List<double>? minExtents,
    double? minExtentOverride,
  }) {
    RangeError.checkValueInInterval(index, 0, _ratios.length - 2, 'index');
    if (!targetLeftRatio.isFinite) {
      return;
    }
    resize(
      index,
      targetLeftRatio - _ratios[index],
      totalExtent: totalExtent,
      minExtents: minExtents,
      minExtentOverride: minExtentOverride,
    );
  }

  /// Redimensiona a divisão em [index] por [deltaPixels] dado [totalExtent] em
  /// pixels lógicos.
  void resizeByPixels(
    int index,
    double deltaPixels,
    double totalExtent, {
    List<double>? minExtents,
    double? minExtentOverride,
  }) {
    if (!totalExtent.isFinite || totalExtent <= 0 || !deltaPixels.isFinite) {
      return;
    }
    resize(
      index,
      deltaPixels / totalExtent,
      totalExtent: totalExtent,
      minExtents: minExtents,
      minExtentOverride: minExtentOverride,
    );
  }

  /// Restaura [ratios] de volta para [initialRatios], notificando listeners apenas se
  /// alguma proporção realmente mudar.
  void reset() {
    var changed = false;
    for (var i = 0; i < _ratios.length; i++) {
      if ((_ratios[i] - _initialRatios[i]).abs() > _epsilon) {
        changed = true;
        break;
      }
    }
    if (!changed) {
      return;
    }
    _ratios = List<double>.from(_initialRatios);
    notifyListeners();
  }

  double _effectiveMinRatio(
    int index, {
    required double? totalExtent,
    required List<double>? minExtents,
    required double? minExtentOverride,
  }) {
    final controllerPixelMin = minExtentFor(index);
    final widgetPixelMin =
        (minExtents != null && index < minExtents.length)
            ? minExtents[index]
            : (minExtentOverride ?? 0.0);
    final resolvedPixelMin = math.max(controllerPixelMin, widgetPixelMin);

    if (totalExtent != null && totalExtent > 0) {
      final pixelRatio = (resolvedPixelMin / totalExtent).clamp(0.0, 1.0);
      return math.max(minRatio, pixelRatio);
    }
    return minRatio;
  }

  static List<double> _normalizeRatios(List<double> raw) {
    var sum = 0.0;
    for (var i = 0; i < raw.length; i++) {
      final value = raw[i];
      if (!value.isFinite || value < 0.0) {
        throw ArgumentError.value(
          value,
          'initialRatios[$i]',
          'Panel ratios must be finite and non-negative.',
        );
      }
      sum += value;
    }
    if (sum <= 0.0) {
      throw ArgumentError.value(
        raw,
        'initialRatios',
        'Sum of initialRatios must be strictly positive.',
      );
    }

    final normalized = List<double>.filled(raw.length, 0.0);
    var prefixSum = 0.0;
    for (var i = 0; i < raw.length - 1; i++) {
      final ratio = raw[i] / sum;
      normalized[i] = ratio;
      prefixSum += ratio;
    }
    normalized[raw.length - 1] = math.max(0.0, 1.0 - prefixSum);
    return normalized;
  }

  void _reconcileSum() {
    var prefixSum = 0.0;
    for (var i = 0; i < _ratios.length - 1; i++) {
      prefixSum += _ratios[i];
    }
    _ratios[_ratios.length - 1] = math.max(0.0, 1.0 - prefixSum);
  }
}
