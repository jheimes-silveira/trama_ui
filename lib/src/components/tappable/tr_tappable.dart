import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/_internal/internal.dart';
import 'package:trama_ui/src/components/focused_outline/focused_outline.dart';
import 'package:trama_ui/src/components/tappable/tr_tappable_style.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Assinatura de builder para renderização personalizada sensível ao estado dentro de [TrTappable].
typedef TrTappableWidgetBuilder =
    Widget Function(
      BuildContext context,
      Set<WidgetState> states,
      Widget? child,
    );

/// Uma superfície primitiva interativa que gerencia os estados `hovered`,
/// `pressed`, `focused` e `disabled` com [TrFocusedOutline] integrado,
/// [Semantics], ativação por ponteiro/teclado (`Enter`/`Space`) e feedback tátil opcional.
class TrTappable extends StatefulWidget {
  /// Cria um [TrTappable].
  const TrTappable({
    this.child,
    this.builder,
    this.style,
    this.onPress,
    this.onLongPress,
    this.onSecondaryPress,
    this.onHoverChange,
    this.onFocusChange,
    this.onStateChange,
    this.focusNode,
    this.autofocus = false,
    this.excludeFocus = false,
    this.enabled,
    this.selected = false,
    this.semanticsButton = true,
    this.semanticsLabel,
    this.behavior = HitTestBehavior.opaque,
    this.enableFeedback = false,
    this.bounce = false,
    this.alwaysShowFocusOutline = false,
    this.borderRadius,
    super.key,
  }) : assert(
         child != null || builder != null,
         'Either child or builder must be provided to TrTappable',
       );

  /// Cria um [TrTappable] com animação tátil de escala (bounce) habilitada ao pressionar.
  const TrTappable.animated({
    this.child,
    this.builder,
    this.style,
    this.onPress,
    this.onLongPress,
    this.onSecondaryPress,
    this.onHoverChange,
    this.onFocusChange,
    this.onStateChange,
    this.focusNode,
    this.autofocus = false,
    this.excludeFocus = false,
    this.enabled,
    this.selected = false,
    this.semanticsButton = true,
    this.semanticsLabel,
    this.behavior = HitTestBehavior.opaque,
    this.enableFeedback = false,
    this.alwaysShowFocusOutline = false,
    this.borderRadius,
    super.key,
  }) : bounce = true,
       assert(
         child != null || builder != null,
         'Either child or builder must be provided to TrTappable.animated',
       );

  /// Filho estático renderizado diretamente (ou encaminhado para [builder]).
  final Widget? child;

  /// Builder opcional que recebe o `Set<WidgetState>` ativo.
  final TrTappableWidgetBuilder? builder;

  /// Sobrescrita opcional de estilo. O padrão é [TrTappableStyle.inherit].
  final TrTappableStyle? style;

  /// Callback invocado ao tocar ou ativar pelo teclado (`Enter` / `Space`).
  final VoidCallback? onPress;

  /// Callback invocado em pressão longa.
  final VoidCallback? onLongPress;

  /// Callback invocado ao tocar com o botão secundário do mouse.
  final VoidCallback? onSecondaryPress;

  /// Chamado sempre que o estado de hover muda.
  final ValueChanged<bool>? onHoverChange;

  /// Chamado sempre que o estado de foco muda.
  final ValueChanged<bool>? onFocusChange;

  /// Chamado sempre que o `Set<WidgetState>` resolvido muda.
  final ValueChanged<Set<WidgetState>>? onStateChange;

  /// [FocusNode] externo opcional.
  final FocusNode? focusNode;

  /// Se este controle solicita foco automaticamente ao ser montado.
  final bool autofocus;

  /// Se a navegação de foco por teclado deve ignorar este controle.
  final bool excludeFocus;

  /// Sobrescrita explícita de habilitação. Quando `null`, fica habilitado quando
  /// pelo menos um callback de pressão (`onPress`, `onLongPress` ou
  /// `onSecondaryPress`) for não nulo.
  final bool? enabled;

  /// Se este controle está selecionado semanticamente.
  final bool selected;

  /// Se deve expor `Semantics(button: true)`.
  final bool semanticsButton;

  /// Rótulo de acessibilidade opcional encaminhado para [Semantics].
  final String? semanticsLabel;

  /// Comportamento de hit test para gestos de ponteiro.
  final HitTestBehavior behavior;

  /// Se deve disparar [HapticFeedback.selectionClick] ao pressionar.
  final bool enableFeedback;

  /// Se deve aplicar animação de escala (bounce) ao pressionar.
  final bool bounce;

  /// Força o anel de contorno de foco a aparecer mesmo no modo de destaque por toque.
  final bool alwaysShowFocusOutline;

  /// Sobrescrita opcional de raio de borda aplicada ao destaque de sobreposição e ao anel de foco.
  final BorderRadiusGeometry? borderRadius;

  @override
  State<TrTappable> createState() => _TrTappableState();
}

class _TrTappableState extends State<TrTappable> {
  static const Map<ShortcutActivator, Intent> _activationShortcuts =
      <ShortcutActivator, Intent>{
        SingleActivator(LogicalKeyboardKey.enter): ActivateIntent(),
        SingleActivator(LogicalKeyboardKey.numpadEnter): ActivateIntent(),
        SingleActivator(LogicalKeyboardKey.space): ActivateIntent(),
      };

  FocusNode? _internalFocusNode;
  bool _hovered = false;
  bool _pressed = false;
  bool _focused = false;
  late FocusHighlightMode _highlightMode;

  bool get _enabled =>
      (widget.enabled ?? true) &&
      (widget.onPress != null ||
          widget.onLongPress != null ||
          widget.onSecondaryPress != null);

  FocusNode get _effectiveFocusNode =>
      widget.focusNode ?? (_internalFocusNode ??= FocusNode());

  Set<WidgetState> get _states => buildTrWidgetStates(
    hovered: _enabled && _hovered,
    focused: _enabled && _focused,
    pressed: _enabled && _pressed,
    selected: widget.selected,
    disabled: !_enabled,
  );

  @override
  void initState() {
    super.initState();
    _highlightMode = FocusManager.instance.highlightMode;
    FocusManager.instance.addHighlightModeListener(_handleHighlightModeChanged);
  }

  @override
  void didUpdateWidget(covariant TrTappable oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.focusNode != oldWidget.focusNode) {
      if (widget.focusNode != null && _internalFocusNode != null) {
        _internalFocusNode!.dispose();
        _internalFocusNode = null;
      }
    }
    if (!_enabled && (_hovered || _pressed || _focused)) {
      _hovered = false;
      _pressed = false;
      _focused = false;
    }
  }

  @override
  void dispose() {
    FocusManager.instance.removeHighlightModeListener(
      _handleHighlightModeChanged,
    );
    _internalFocusNode?.dispose();
    _internalFocusNode = null;
    super.dispose();
  }

  void _handleHighlightModeChanged(FocusHighlightMode mode) {
    if (mounted && mode != _highlightMode) {
      setState(() {
        _highlightMode = mode;
      });
    }
  }

  void _notifyStates() {
    widget.onStateChange?.call(_states);
  }

  void _setHovered(bool value) {
    if (_hovered == value) return;
    setState(() {
      _hovered = value;
    });
    widget.onHoverChange?.call(value);
    _notifyStates();
  }

  void _setPressed(bool value) {
    if (_pressed == value) return;
    setState(() {
      _pressed = value;
    });
    _notifyStates();
  }

  void _handleFocusChange(bool value) {
    if (_focused == value) return;
    setState(() {
      _focused = value;
    });
    widget.onFocusChange?.call(value);
    _notifyStates();
  }

  void _handlePress() {
    if (!_enabled) return;
    if (widget.enableFeedback) {
      HapticFeedback.selectionClick();
    }
    widget.onPress?.call();
  }

  void _handleLongPress() {
    if (!_enabled) return;
    if (widget.enableFeedback) {
      HapticFeedback.selectionClick();
    }
    widget.onLongPress?.call();
  }

  void _handleSecondaryPress() {
    if (!_enabled) return;
    widget.onSecondaryPress?.call();
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle = widget.style ?? TrTappableStyle.inherit(theme);
    final states = _states;
    final effectiveCursor = effectiveStyle.cursor.resolve(states);
    final effectiveRadius = widget.borderRadius ?? effectiveStyle.borderRadius;
    final showFocusOutline =
        _enabled &&
        shouldShowTrFocusOutline(
          hasFocus: _focused,
          highlightMode: _highlightMode,
          alwaysShow: widget.alwaysShowFocusOutline,
        );

    Widget content;
    if (widget.builder != null) {
      content = widget.builder!(context, states, widget.child);
    } else {
      final overlayColor = effectiveStyle.overlayColor.resolve(states);
      content = DecoratedBox(
        decoration: BoxDecoration(
          color: overlayColor,
          borderRadius: effectiveRadius,
        ),
        child: widget.child,
      );
    }

    if (widget.bounce) {
      final disableAnimations =
          MediaQuery.maybeDisableAnimationsOf(context) ?? false;
      final duration = disableAnimations
          ? Duration.zero
          : (_pressed && _enabled
                ? effectiveStyle.pressedEnterDuration
                : effectiveStyle.pressedExitDuration);
      content = AnimatedScale(
        scale: (_pressed && _enabled) ? effectiveStyle.pressedScale : 1.0,
        duration: duration,
        curve: Curves.easeOutCubic,
        child: content,
      );
    }

    final outlined = TrFocusedOutline(
      focused: showFocusOutline,
      style: effectiveStyle.focusedOutlineStyle,
      borderRadius: effectiveRadius,
      child: content,
    );

    final canFocus = _enabled && !widget.excludeFocus;

    return Semantics(
      enabled: _enabled,
      button: widget.semanticsButton,
      selected: widget.selected,
      focusable: canFocus,
      focused: canFocus && _focused,
      label: widget.semanticsLabel,
      onTap: _enabled && widget.onPress != null ? _handlePress : null,
      onLongPress: _enabled && widget.onLongPress != null
          ? _handleLongPress
          : null,
      child: MouseRegion(
        cursor: effectiveCursor,
        onEnter: _enabled ? (_) => _setHovered(true) : null,
        onExit: _enabled ? (_) => _setHovered(false) : null,
        child: Shortcuts(
          shortcuts: _enabled && widget.onPress != null
              ? _activationShortcuts
              : const <ShortcutActivator, Intent>{},
          child: Actions(
            actions: <Type, Action<Intent>>{
              ActivateIntent: CallbackAction<ActivateIntent>(
                onInvoke: (_) {
                  if (_enabled && widget.onPress != null) {
                    _handlePress();
                  }
                  return null;
                },
              ),
            },
            child: Focus(
              focusNode: _effectiveFocusNode,
              autofocus: widget.autofocus,
              canRequestFocus: canFocus,
              skipTraversal: !canFocus,
              includeSemantics: false,
              onFocusChange: _handleFocusChange,
              child: GestureDetector(
                excludeFromSemantics: true,
                behavior: widget.behavior,
                onTapDown: _enabled ? (_) => _setPressed(true) : null,
                onTapUp: _enabled ? (_) => _setPressed(false) : null,
                onTapCancel: _enabled ? () => _setPressed(false) : null,
                onTap: _enabled && widget.onPress != null ? _handlePress : null,
                onLongPress: _enabled && widget.onLongPress != null
                    ? _handleLongPress
                    : null,
                onSecondaryTap: _enabled && widget.onSecondaryPress != null
                    ? _handleSecondaryPress
                    : null,
                child: outlined,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
