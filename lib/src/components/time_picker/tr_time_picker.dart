import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/_internal/tr_local_time.dart';
import 'package:trama_ui/src/components/picker/picker.dart';
import 'package:trama_ui/src/components/time_picker/tr_time_picker_controller.dart';
import 'package:trama_ui/src/components/time_picker/tr_time_picker_style.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Seletor de horário baseado em roletas construído sobre [TrPicker] e
/// [TrLocalTime], suportando tanto o modo de 24 horas (`hour24: true`) quanto
/// o de 12 horas (`AM`/`PM`, `hour24: false`).
class TrTimePicker extends StatefulWidget {
  /// Cria um [TrTimePicker].
  const TrTimePicker({
    this.controller,
    this.style,
    this.hour24 = true,
    this.hourInterval = 1,
    this.minuteInterval = 1,
    this.onChanged,
    this.enabled = true,
    this.semanticsLabel,
    super.key,
  }) : assert(hourInterval > 0, 'hourInterval must be positive'),
       assert(minuteInterval > 0, 'minuteInterval must be positive');

  /// Controlador externo opcional que gerencia o [TrLocalTime] selecionado.
  final TrTimePickerController? controller;

  /// Sobrescrita opcional de estilo visual. O padrão é [TrTimePickerStyle.inherit].
  final TrTimePickerStyle? style;

  /// Se deve usar o formato de 24 horas (`00..23`) ou de 12 horas (`01..12` + `AM`/`PM`).
  final bool hour24;

  /// Intervalo de passo entre horas selecionáveis.
  final int hourInterval;

  /// Intervalo de passo entre minutos selecionáveis.
  final int minuteInterval;

  /// Chamado quando o horário selecionado muda.
  final ValueChanged<TrLocalTime>? onChanged;

  /// Se o seletor é interativo.
  final bool enabled;

  /// Rótulo semântico opcional.
  final String? semanticsLabel;

  @override
  State<TrTimePicker> createState() => _TrTimePickerState();
}

class _TrTimePickerState extends State<TrTimePicker> {
  TrTimePickerController? _internalController;
  late TrPickerController _pickerController;
  bool _syncing = false;

  TrTimePickerController get _effectiveController =>
      widget.controller ?? _internalController!;

  List<int> get _hours {
    if (widget.hour24) {
      return <int>[
        for (var h = 0; h < 24; h += widget.hourInterval) h,
      ];
    }
    return <int>[
      for (var h = 1; h <= 12; h += widget.hourInterval) h,
    ];
  }

  List<int> get _minutes => <int>[
    for (var m = 0; m < 60; m += widget.minuteInterval) m,
  ];

  @override
  void initState() {
    super.initState();
    if (widget.controller == null) {
      _internalController = TrTimePickerController();
    }
    _pickerController = TrPickerController(
      initialIndexes: _indexesForTime(_effectiveController.value),
    );
    _effectiveController.addListener(_onTimeControllerChanged);
  }

  @override
  void didUpdateWidget(covariant TrTimePicker oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      final previous = oldWidget.controller ?? _internalController;
      previous?.removeListener(_onTimeControllerChanged);
      if (widget.controller != null) {
        _internalController?.dispose();
        _internalController = null;
      } else {
        _internalController = TrTimePickerController();
      }
      _effectiveController.addListener(_onTimeControllerChanged);
    }
    if (widget.hour24 != oldWidget.hour24 ||
        widget.hourInterval != oldWidget.hourInterval ||
        widget.minuteInterval != oldWidget.minuteInterval ||
        widget.controller != oldWidget.controller) {
      _syncPickerFromTime(_effectiveController.value);
    }
  }

  @override
  void dispose() {
    _effectiveController.removeListener(_onTimeControllerChanged);
    _internalController?.dispose();
    _internalController = null;
    _pickerController.dispose();
    super.dispose();
  }

  List<int> _indexesForTime(TrLocalTime time) {
    final hours = _hours;
    final minutes = _minutes;
    final minuteIdx = _closestIndex(minutes, time.minute);

    if (widget.hour24) {
      final hourIdx = _closestIndex(hours, time.hour);
      return <int>[hourIdx, minuteIdx];
    }

    final isPm = time.hour >= 12;
    final hour12 = time.hour % 12 == 0 ? 12 : time.hour % 12;
    final hourIdx = _closestIndex(hours, hour12);
    return <int>[hourIdx, minuteIdx, isPm ? 1 : 0];
  }

  int _closestIndex(List<int> values, int target) {
    var bestIndex = 0;
    var bestDiff = (values.first - target).abs();
    for (var i = 1; i < values.length; i++) {
      final diff = (values[i] - target).abs();
      if (diff < bestDiff) {
        bestDiff = diff;
        bestIndex = i;
      }
    }
    return bestIndex;
  }

  TrLocalTime _timeForIndexes(List<int> indexes) {
    final hours = _hours;
    final minutes = _minutes;
    final hourVal = hours[indexes[0].clamp(0, hours.length - 1)];
    final minuteVal = minutes[indexes[1].clamp(0, minutes.length - 1)];

    if (widget.hour24) {
      return TrLocalTime(hourVal, minuteVal);
    }

    final isPm = indexes.length > 2 && indexes[2] == 1;
    final hour24 = switch ((hourVal, isPm)) {
      (12, false) => 0,
      (12, true) => 12,
      (final h, true) => h + 12,
      (final h, false) => h,
    };
    return TrLocalTime(hour24, minuteVal);
  }

  void _onTimeControllerChanged() {
    if (_syncing) return;
    _syncPickerFromTime(_effectiveController.value);
  }

  void _syncPickerFromTime(TrLocalTime time) {
    _syncing = true;
    try {
      _pickerController.setIndexes(_indexesForTime(time));
    } finally {
      _syncing = false;
    }
  }

  void _handlePickerChanged(List<int> indexes) {
    if (_syncing) return;
    final resolved = _timeForIndexes(indexes);
    _syncing = true;
    try {
      _effectiveController.setTime(resolved);
    } finally {
      _syncing = false;
    }
    widget.onChanged?.call(resolved);
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle = widget.style ?? TrTimePickerStyle.inherit(theme);
    final hours = _hours;
    final minutes = _minutes;

    final wheels = <TrPickerWheel>[
      TrPickerWheel.builder(
        itemCount: hours.length,
        builder: (context, index) => Text(
          hours[index].toString().padLeft(2, '0'),
        ),
      ),
      TrPickerWheel.builder(
        itemCount: minutes.length,
        builder: (context, index) => Text(
          minutes[index].toString().padLeft(2, '0'),
        ),
      ),
      if (!widget.hour24)
        const TrPickerWheel(
          children: <Widget>[
            Text('AM'),
            Text('PM'),
          ],
        ),
    ];

    return Padding(
      padding: effectiveStyle.padding,
      child: TrPicker(
        controller: _pickerController,
        style: effectiveStyle.pickerStyle,
        enabled: widget.enabled,
        semanticsLabel: widget.semanticsLabel,
        onChanged: _handlePickerChanged,
        wheels: wheels,
      ),
    );
  }
}
