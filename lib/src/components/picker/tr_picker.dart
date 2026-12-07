import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/picker/tr_picker_controller.dart';
import 'package:trama_ui/src/components/picker/tr_picker_style.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Descritor de uma única coluna de roda dentro de [TrPicker].
class TrPickerWheel {
  /// Cria um [TrPickerWheel] apoiado por uma lista estática de [children].
  const TrPickerWheel({
    required List<Widget> this.children,
    this.flex = 1,
    this.loop = false,
    this.semanticsLabel,
  }) : _itemCount = null,
       builder = null;

  /// Cria um [TrPickerWheel] com carregamento sob demanda apoiado por um [IndexedWidgetBuilder].
  const TrPickerWheel.builder({
    required int itemCount,
    required IndexedWidgetBuilder this.builder,
    this.flex = 1,
    this.loop = false,
    this.semanticsLabel,
  }) : children = null,
       _itemCount = itemCount;

  /// Lista estática de widgets de itens.
  final List<Widget>? children;

  /// Construtor de itens sob demanda quando construído via [TrPickerWheel.builder].
  final IndexedWidgetBuilder? builder;

  final int? _itemCount;

  /// Número de itens nesta roda.
  int get itemCount => _itemCount ?? children!.length;

  /// Fator flex que controla a largura relativa da roda.
  final int flex;

  /// Indica se a roda faz rolagem infinita em loop.
  final bool loop;

  /// Rótulo semântico opcional para esta roda.
  final String? semanticsLabel;

  /// Constrói o widget do item no índice [index].
  Widget buildItem(BuildContext context, int index) {
    if (builder != null) {
      return builder!(context, index);
    }
    return children![index];
  }
}

/// Seletor baseado em rodas com suporte a uma ou múltiplas rodas sob demanda,
/// com navegação por toque, roda do mouse e setas do teclado.
class TrPicker extends StatefulWidget {
  /// Cria um [TrPicker] com uma ou mais [wheels].
  const TrPicker({
    required this.wheels,
    this.controller,
    this.style,
    this.onChanged,
    this.enabled = true,
    this.semanticsLabel,
    super.key,
  }) : assert(wheels.length > 0, 'TrPicker requires at least one wheel.');

  /// Fábrica de conveniência que cria um seletor de roda única a partir de [items] de texto.
  factory TrPicker.items({
    required List<String> items,
    TrPickerController? controller,
    TrPickerStyle? style,
    ValueChanged<List<int>>? onChanged,
    bool loop = false,
    bool enabled = true,
    String? semanticsLabel,
    Key? key,
  }) {
    return TrPicker(
      key: key,
      controller: controller,
      style: style,
      onChanged: onChanged,
      enabled: enabled,
      semanticsLabel: semanticsLabel,
      wheels: <TrPickerWheel>[
        TrPickerWheel.builder(
          itemCount: items.length,
          loop: loop,
          semanticsLabel: semanticsLabel,
          builder: (context, index) => Text(items[index]),
        ),
      ],
    );
  }

  /// Colunas de rodas exibidas horizontalmente.
  final List<TrPickerWheel> wheels;

  /// Controlador externo opcional que gerencia os índices selecionados.
  final TrPickerController? controller;

  /// Sobrescrita opcional de estilo visual. O padrão é [TrPickerStyle.inherit].
  final TrPickerStyle? style;

  /// Chamado sempre que o índice selecionado de qualquer roda mudar.
  final ValueChanged<List<int>>? onChanged;

  /// Indica se o seletor responde à entrada do usuário.
  final bool enabled;

  /// Rótulo semântico opcional para o contêiner do seletor.
  final String? semanticsLabel;

  @override
  State<TrPicker> createState() => _TrPickerState();
}

class _TrPickerState extends State<TrPicker> {
  TrPickerController? _internalController;
  late List<FixedExtentScrollController> _scrollControllers;
  bool _syncingFromController = false;

  TrPickerController get _effectiveController =>
      widget.controller ?? _internalController!;

  @override
  void initState() {
    super.initState();
    if (widget.controller == null) {
      _internalController = TrPickerController(
        initialIndexes: List<int>.filled(widget.wheels.length, 0),
      );
    }
    _scrollControllers = _createScrollControllers();
    _effectiveController.addListener(_onControllerChanged);
  }

  List<FixedExtentScrollController> _createScrollControllers() {
    final indexes = _effectiveController.value;
    return List<FixedExtentScrollController>.generate(widget.wheels.length, (
      i,
    ) {
      final initial = i < indexes.length ? indexes[i] : 0;
      return FixedExtentScrollController(initialItem: initial);
    });
  }

  @override
  void didUpdateWidget(covariant TrPicker oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      final previous = oldWidget.controller ?? _internalController;
      previous?.removeListener(_onControllerChanged);
      if (widget.controller != null) {
        _internalController?.dispose();
        _internalController = null;
      } else {
        _internalController = TrPickerController(
          initialIndexes: List<int>.filled(widget.wheels.length, 0),
        );
      }
      _effectiveController.addListener(_onControllerChanged);
      _syncScrollControllers();
    }
    if (widget.wheels.length != oldWidget.wheels.length) {
      for (final controller in _scrollControllers) {
        controller.dispose();
      }
      _scrollControllers = _createScrollControllers();
    }
  }

  @override
  void dispose() {
    _effectiveController.removeListener(_onControllerChanged);
    _internalController?.dispose();
    _internalController = null;
    for (final controller in _scrollControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _onControllerChanged() {
    _syncScrollControllers();
    if (mounted) {
      setState(() {});
    }
  }

  void _syncScrollControllers() {
    final indexes = _effectiveController.value;
    _syncingFromController = true;
    try {
      for (var i = 0; i < _scrollControllers.length; i++) {
        final target = i < indexes.length ? indexes[i] : 0;
        final scrollController = _scrollControllers[i];
        if (scrollController.hasClients &&
            scrollController.selectedItem != target) {
          scrollController.jumpToItem(target);
        }
      }
    } finally {
      _syncingFromController = false;
    }
  }

  void _handleWheelItemChanged(int wheelIndex, int rawIndex) {
    if (_syncingFromController || !widget.enabled) {
      return;
    }
    final wheel = widget.wheels[wheelIndex];
    if (wheel.itemCount == 0) {
      return;
    }
    final normalized = wheel.loop
        ? ((rawIndex % wheel.itemCount) + wheel.itemCount) % wheel.itemCount
        : rawIndex.clamp(0, wheel.itemCount - 1);

    final current = _effectiveController.value;
    if (wheelIndex < current.length && current[wheelIndex] == normalized) {
      return;
    }

    final next = List<int>.generate(
      widget.wheels.length,
      (i) => i == wheelIndex ? normalized : (i < current.length ? current[i] : 0),
    );
    _effectiveController.setIndexes(next);
    widget.onChanged?.call(next);
  }

  void _stepWheel(int wheelIndex, int delta) {
    if (!widget.enabled) {
      return;
    }
    final wheel = widget.wheels[wheelIndex];
    if (wheel.itemCount == 0) {
      return;
    }
    final current = wheelIndex < _effectiveController.value.length
        ? _effectiveController.value[wheelIndex]
        : 0;
    final next = wheel.loop
        ? ((current + delta) % wheel.itemCount + wheel.itemCount) %
              wheel.itemCount
        : (current + delta).clamp(0, wheel.itemCount - 1);
    if (next == current) {
      return;
    }
    final scrollController = _scrollControllers[wheelIndex];
    if (scrollController.hasClients) {
      scrollController.jumpToItem(next);
    }
    _handleWheelItemChanged(wheelIndex, next);
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle = widget.style ?? TrPickerStyle.inherit(theme);

    final Widget content = Container(
      height: effectiveStyle.height,
      decoration: BoxDecoration(
        color: effectiveStyle.backgroundColor,
        borderRadius: effectiveStyle.borderRadius,
      ),
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          IgnorePointer(
            child: Container(
              height: effectiveStyle.itemExtent,
              decoration: BoxDecoration(
                color: effectiveStyle.selectionOverlayColor,
                borderRadius: effectiveStyle.borderRadius,
                border: Border.symmetric(
                  horizontal: BorderSide(
                    color: effectiveStyle.selectionBorderColor,
                  ),
                ),
              ),
            ),
          ),
          Row(
            children: <Widget>[
              for (var i = 0; i < widget.wheels.length; i++) ...<Widget>[
                Expanded(
                  flex: widget.wheels[i].flex,
                  child: _buildWheel(
                    context: context,
                    wheelIndex: i,
                    wheel: widget.wheels[i],
                    style: effectiveStyle,
                  ),
                ),
                if (i < widget.wheels.length - 1)
                  SizedBox(width: effectiveStyle.spacing),
              ],
            ],
          ),
        ],
      ),
    );

    if (widget.semanticsLabel != null) {
      return Semantics(
        container: true,
        label: widget.semanticsLabel,
        child: content,
      );
    }
    return content;
  }

  Widget _buildWheel({
    required BuildContext context,
    required int wheelIndex,
    required TrPickerWheel wheel,
    required TrPickerStyle style,
  }) {
    final selectedIndex = wheelIndex < _effectiveController.value.length
        ? _effectiveController.value[wheelIndex]
        : 0;

    final ListWheelChildDelegate delegate = wheel.loop
        ? ListWheelChildLoopingListDelegate(
            children: List<Widget>.generate(
              wheel.itemCount,
              (index) => _buildWheelItem(
                context: context,
                wheel: wheel,
                index: index,
                selected: index == selectedIndex,
                style: style,
              ),
            ),
          )
        : ListWheelChildBuilderDelegate(
            childCount: wheel.itemCount,
            builder: (context, index) => _buildWheelItem(
              context: context,
              wheel: wheel,
              index: index,
              selected: index == selectedIndex,
              style: style,
            ),
          );

    return Focus(
      canRequestFocus: widget.enabled,
      onKeyEvent: (node, event) {
        if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
          return KeyEventResult.ignored;
        }
        if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
          _stepWheel(wheelIndex, 1);
          return KeyEventResult.handled;
        }
        if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
          _stepWheel(wheelIndex, -1);
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: Listener(
        onPointerSignal: (signal) {
          if (signal is PointerScrollEvent && widget.enabled) {
            final delta = signal.scrollDelta.dy > 0 ? 1 : -1;
            _stepWheel(wheelIndex, delta);
          }
        },
        child: ListWheelScrollView.useDelegate(
          controller: _scrollControllers[wheelIndex],
          itemExtent: style.itemExtent,
          diameterRatio: style.diameterRatio,
          magnification: style.magnification,
          useMagnifier: style.magnification != 1.0,
          squeeze: style.squeeze,
          physics: widget.enabled
              ? const FixedExtentScrollPhysics()
              : const NeverScrollableScrollPhysics(),
          onSelectedItemChanged: (index) =>
              _handleWheelItemChanged(wheelIndex, index),
          childDelegate: delegate,
        ),
      ),
    );
  }

  Widget _buildWheelItem({
    required BuildContext context,
    required TrPickerWheel wheel,
    required int index,
    required bool selected,
    required TrPickerStyle style,
  }) {
    return Center(
      child: DefaultTextStyle.merge(
        style: selected ? style.selectedTextStyle : style.textStyle,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        child: wheel.buildItem(context, index),
      ),
    );
  }
}
