import 'package:flutter/foundation.dart';

/// Controlador que gerencia o valor de um [TrSlider] com limitação estrita em
/// `[min..max]` e ajuste opcional ao [step] discreto.
class TrSliderController extends ChangeNotifier {
  /// Cria um [TrSliderController].
  ///
  /// Qualquer [value] inicial fora de `[min..max]` é limitado de forma determinística.
  TrSliderController({
    double value = 0.0,
    this.min = 0.0,
    this.max = 1.0,
    this.step,
  }) : assert(max > min, 'max must be strictly greater than min'),
       assert(step == null || step > 0.0, 'step must be positive'),
       _value = clampValue(value, min: min, max: max, step: step);

  /// Limite inferior do intervalo do controle deslizante.
  final double min;

  /// Limite superior do intervalo do controle deslizante.
  final double max;

  /// Passo discreto de incremento opcional.
  final double? step;

  double _value;

  /// Valor atual do controle deslizante, sempre garantido a satisfazer `min <= value <= max`.
  double get value => _value;

  /// Valor normalizado em `[0.0..1.0]`.
  double get normalizedValue => ((_value - min) / (max - min)).clamp(0.0, 1.0);

  /// Passo efetivo usado para incrementos pelo teclado quando [step] é `null`.
  double get keyboardStep => step ?? ((max - min) / 20.0);

  /// Define [next] após aplicar limitação estrita em `[min..max]` e ajuste opcional
  /// ao [step]. Notifica os listeners apenas se o valor limitado tiver mudado.
  set value(double next) {
    final clamped = clampValue(next, min: min, max: max, step: step);
    if (clamped == _value) return;
    _value = clamped;
    notifyListeners();
  }

  /// Atualiza [value] a partir de uma fração normalizada em `[0.0..1.0]`.
  void setNormalizedValue(double normalized) {
    final safeNorm = normalized.isNaN
        ? 0.0
        : normalized.clamp(0.0, 1.0).toDouble();
    value = min + safeNorm * (max - min);
  }

  /// Incrementa [value] por [keyboardStep], limitado a [max].
  void increment() {
    value = _value + keyboardStep;
  }

  /// Decrementa [value] por [keyboardStep], limitado a [min].
  void decrement() {
    value = _value - keyboardStep;
  }

  /// Limita [raw] de forma determinística em `[min..max]` e ajusta para [step] se
  /// fornecido.
  static double clampValue(
    double raw, {
    required double min,
    required double max,
    double? step,
  }) {
    if (raw.isNaN) {
      return min;
    }
    if (raw.isInfinite) {
      return raw.isNegative ? min : max;
    }
    var result = raw.clamp(min, max).toDouble();
    if (step != null && step > 0.0) {
      final steps = ((result - min) / step).round();
      result = (min + steps * step).clamp(min, max).toDouble();
    }
    return result;
  }
}
