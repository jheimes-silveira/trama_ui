import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/src/components/tabs/tr_tabs_controller.dart';
import 'package:trama_ui/src/components/tabs/tr_tabs_style.dart';
import 'package:trama_ui/src/components/tappable/tappable.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Uma única entrada de aba dentro de [TrTabs].
@immutable
final class TrTabEntry {
  /// Cria um [TrTabEntry].
  const TrTabEntry({
    required this.label,
    required this.child,
    this.enabled = true,
    this.semanticsLabel,
  });

  /// Widget de rótulo do cabeçalho da aba.
  final Widget label;

  /// Conteúdo do painel exibido quando esta aba está ativa.
  final Widget child;

  /// Se esta aba pode ser selecionada.
  final bool enabled;

  /// Sobrescrita opcional do rótulo de acessibilidade.
  final String? semanticsLabel;
}

/// Contêiner de navegação por abas que suporta abas habilitadas/desabilitadas,
/// indicador ativo animado e navegação por teclado (`ArrowLeft`, `ArrowRight`,
/// `Home`, `End`).
class TrTabs extends StatefulWidget {
  /// Cria um [TrTabs].
  const TrTabs({
    required this.children,
    this.controller,
    this.initialIndex = 0,
    this.onChange,
    this.style,
    super.key,
  }) : assert(children.length >= 1, 'TrTabs requires at least 1 tab.'),
       assert(
         controller != null ||
             (initialIndex >= 0 && initialIndex < children.length),
         'initialIndex must be within children bounds.',
       );

  /// Lista ordenada de entradas de aba.
  final List<TrTabEntry> children;

  /// Controlador externo opcional. Se omitido, um controlador interno é usado.
  final TrTabsController? controller;

  /// Índice inicial da aba ativa quando [controller] não é fornecido.
  final int initialIndex;

  /// Chamado quando o índice da aba ativa muda.
  final ValueChanged<int>? onChange;

  /// Sobrescrita opcional de estilo. O padrão é [TrTabsStyle.inherit].
  final TrTabsStyle? style;

  @override
  State<TrTabs> createState() => _TrTabsState();
}

class _TrTabsState extends State<TrTabs> {
  TrTabsController? _internalController;
  final FocusNode _tabBarFocusNode = FocusNode();

  TrTabsController get _effectiveController =>
      widget.controller ??
      (_internalController ??= TrTabsController(
        length: widget.children.length,
        initialIndex: widget.initialIndex,
      ));

  @override
  void initState() {
    super.initState();
    _effectiveController.addListener(_onControllerChanged);
  }

  @override
  void didUpdateWidget(covariant TrTabs oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      final previous = oldWidget.controller ?? _internalController;
      previous?.removeListener(_onControllerChanged);
      if (widget.controller != null) {
        _internalController?.dispose();
        _internalController = null;
      }
      _effectiveController.addListener(_onControllerChanged);
    } else if (widget.controller == null &&
        widget.children.length != oldWidget.children.length) {
      _effectiveController.updateLength(widget.children.length);
    }
  }

  @override
  void dispose() {
    _effectiveController.removeListener(_onControllerChanged);
    _internalController?.dispose();
    _tabBarFocusNode.dispose();
    super.dispose();
  }

  void _onControllerChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  void _selectIndex(int index) {
    if (index < 0 || index >= widget.children.length) {
      return;
    }
    if (!widget.children[index].enabled) {
      return;
    }
    if (_effectiveController.select(index)) {
      widget.onChange?.call(_effectiveController.index);
    }
  }

  int? _findNextEnabledIndex(int from, int step) {
    final count = widget.children.length;
    var candidate = from + step;
    while (candidate >= 0 && candidate < count) {
      if (widget.children[candidate].enabled) {
        return candidate;
      }
      candidate += step;
    }
    return null;
  }

  KeyEventResult _handleKeyEvent(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) {
      return KeyEventResult.ignored;
    }
    final key = event.logicalKey;
    final current = _effectiveController.index;

    if (key == LogicalKeyboardKey.arrowRight) {
      final next = _findNextEnabledIndex(current, 1);
      if (next != null) {
        _selectIndex(next);
        return KeyEventResult.handled;
      }
    } else if (key == LogicalKeyboardKey.arrowLeft) {
      final prev = _findNextEnabledIndex(current, -1);
      if (prev != null) {
        _selectIndex(prev);
        return KeyEventResult.handled;
      }
    } else if (key == LogicalKeyboardKey.home) {
      final first = _findNextEnabledIndex(-1, 1);
      if (first != null) {
        _selectIndex(first);
        return KeyEventResult.handled;
      }
    } else if (key == LogicalKeyboardKey.end) {
      final last = _findNextEnabledIndex(widget.children.length, -1);
      if (last != null) {
        _selectIndex(last);
        return KeyEventResult.handled;
      }
    }

    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle = widget.style ?? TrTabsStyle.inherit(theme);
    final activeIndex = _effectiveController.index.clamp(
      0,
      widget.children.length - 1,
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Focus(
          focusNode: _tabBarFocusNode,
          onKeyEvent: _handleKeyEvent,
          child: Container(
            padding: effectiveStyle.tabBarPadding,
            decoration: BoxDecoration(
              color: effectiveStyle.tabBarBackgroundColor,
              borderRadius: effectiveStyle.borderRadius,
            ),
            child: Row(
              children: [
                for (var i = 0; i < widget.children.length; i++)
                  Expanded(
                    child: _TrTabButton(
                      entry: widget.children[i],
                      selected: i == activeIndex,
                      style: effectiveStyle,
                      onPress: widget.children[i].enabled
                          ? () => _selectIndex(i)
                          : null,
                    ),
                  ),
              ],
            ),
          ),
        ),
        SizedBox(height: effectiveStyle.contentSpacing),
        widget.children[activeIndex].child,
      ],
    );
  }
}

class _TrTabButton extends StatelessWidget {
  const _TrTabButton({
    required this.entry,
    required this.selected,
    required this.style,
    required this.onPress,
  });

  final TrTabEntry entry;
  final bool selected;
  final TrTabsStyle style;
  final VoidCallback? onPress;

  @override
  Widget build(BuildContext context) {
    final textStyle = !entry.enabled
        ? style.disabledLabelStyle
        : selected
        ? style.selectedLabelStyle
        : style.unselectedLabelStyle;

    return Semantics(
      button: true,
      selected: selected,
      enabled: entry.enabled,
      label: entry.semanticsLabel,
      child: TrTappable(
        onPress: entry.enabled ? onPress : null,
        child: AnimatedContainer(
          duration: style.indicatorDuration,
          padding: style.tabPadding,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? style.indicatorColor : Colors.transparent,
            borderRadius: style.indicatorBorderRadius,
          ),
          child: DefaultTextStyle(
            style: textStyle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            child: entry.label,
          ),
        ),
      ),
    );
  }
}
