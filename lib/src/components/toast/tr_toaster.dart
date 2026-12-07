import 'dart:async';

import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/toast/tr_toast.dart';
import 'package:trama_ui/src/components/toast/tr_toast_style.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Assinatura de builder para ações finais dentro de um toast gerenciado por [TrToaster].
typedef TrToastSuffixBuilder =
    Widget Function(BuildContext context, TrToastEntry entry);

/// Referência de controle para um toast ativo exibido por [TrToaster] ou [showTrToast].
final class TrToastEntry {
  const TrToastEntry._({
    required this.id,
    required VoidCallback onDismiss,
    required bool Function() isActiveCheck,
  }) : _onDismiss = onDismiss,
       _isActiveCheck = isActiveCheck;

  const TrToastEntry._inactive()
    : id = -1,
      _onDismiss = _noop,
      _isActiveCheck = _alwaysFalse;

  static void _noop() {}
  static bool _alwaysFalse() => false;

  /// Identificador único do toast dentro do host toaster ativo.
  final int id;

  final VoidCallback _onDismiss;
  final bool Function() _isActiveCheck;

  /// Se este toast está atualmente ativo na pilha do toaster.
  bool get isActive => _isActiveCheck();

  /// Dispensa este toast de forma idempotente.
  void dismiss() => _onDismiss();
}

final Expando<_TrToastOverlayHostController> _overlayHostControllers =
    Expando<_TrToastOverlayHostController>();
var _nextToastId = 1;

/// Exibe um [TrToast] no estilo Sonner no ancestral [TrToaster] mais próximo
/// ou, quando ausente, dentro de um host [OverlayEntry] raiz autolimpante.
///
/// Os timers pertencem ao estado do widget do toast montado e são cancelados
/// de forma limpa ao dispensar manualmente, deslizar para dispensar ou desmontar a árvore.
TrToastEntry showTrToast({
  required BuildContext context,
  required Widget title,
  Widget? description,
  Widget? icon,
  Widget? suffix,
  TrToastSuffixBuilder? suffixBuilder,
  TrToastVariant variant = TrToastVariant.default_,
  Duration? duration = const Duration(seconds: 4),
  AlignmentGeometry? alignment,
  TrToastStyle? style,
  bool swipeToDismiss = true,
  bool showCloseButton = false,
  String? semanticsLabel,
  VoidCallback? onDismiss,
}) {
  final toaster = TrToaster.maybeOf(context);
  if (toaster != null) {
    return toaster.show(
      title: title,
      description: description,
      icon: icon,
      suffix: suffix,
      suffixBuilder: suffixBuilder,
      variant: variant,
      duration: duration,
      alignment: alignment,
      style: style,
      swipeToDismiss: swipeToDismiss,
      showCloseButton: showCloseButton,
      semanticsLabel: semanticsLabel,
      onDismiss: onDismiss,
    );
  }

  final overlay = Overlay.maybeOf(context, rootOverlay: true);
  if (overlay == null) {
    return const TrToastEntry._inactive();
  }

  var hostController = _overlayHostControllers[overlay];
  if (hostController == null || hostController.isDisposed) {
    late final OverlayEntry overlayEntry;
    final controller = _TrToastOverlayHostController(
      onAllRemoved: () {
        if (overlayEntry.mounted) {
          overlayEntry.remove();
        }
        if (identical(_overlayHostControllers[overlay], hostController)) {
          _overlayHostControllers[overlay] = null;
        }
      },
    );
    hostController = controller;
    _overlayHostControllers[overlay] = controller;

    overlayEntry = OverlayEntry(
      builder: (overlayContext) => _TrToastOverlayHost(controller: controller),
    );
    overlay.insert(overlayEntry);
  }

  return hostController.addToast(
    title: title,
    description: description,
    icon: icon,
    suffix: suffix,
    suffixBuilder: suffixBuilder,
    variant: variant,
    duration: duration,
    alignment: alignment,
    style: style,
    swipeToDismiss: swipeToDismiss,
    showCloseButton: showCloseButton,
    semanticsLabel: semanticsLabel,
    onDismiss: onDismiss,
  );
}

/// Host de toasts no estilo Sonner que gerencia notificações empilhadas,
/// alinhamento configurável na viewport, deslizar para dispensar e cancelamento
/// automático de timers.
class TrToaster extends StatefulWidget {
  /// Cria um [TrToaster] envolvendo [child].
  const TrToaster({
    required this.child,
    this.alignment,
    this.style,
    this.maxVisible = 5,
    super.key,
  }) : assert(maxVisible > 0, 'maxVisible must be positive');

  /// Subárvore descendente que pode disparar toasts via [TrToaster.of] ou
  /// [showTrToast].
  final Widget child;

  /// Sobrescrita opcional de alinhamento na viewport para toasts empilhados.
  final AlignmentGeometry? alignment;

  /// [TrToastStyle] padrão opcional para toasts hospedados.
  final TrToastStyle? style;

  /// Número máximo de toasts empilhados visíveis simultaneamente.
  final int maxVisible;

  /// Retorna o [TrToasterState] ancestral mais próximo.
  static TrToasterState of(BuildContext context) {
    final state = maybeOf(context);
    if (state == null) {
      throw FlutterError(
        'TrToaster.of() called with a context that does not contain a TrToaster.',
      );
    }
    return state;
  }

  /// Retorna o [TrToasterState] ancestral mais próximo, ou `null` se não existir.
  static TrToasterState? maybeOf(BuildContext context) {
    return context.findAncestorStateOfType<TrToasterState>();
  }

  @override
  State<TrToaster> createState() => TrToasterState();
}

/// Controlador de estado para [TrToaster].
class TrToasterState extends State<TrToaster> {
  final List<_ToastRecord> _records = <_ToastRecord>[];

  /// Enfileira e exibe um toast neste [TrToaster].
  TrToastEntry show({
    required Widget title,
    Widget? description,
    Widget? icon,
    Widget? suffix,
    TrToastSuffixBuilder? suffixBuilder,
    TrToastVariant variant = TrToastVariant.default_,
    Duration? duration = const Duration(seconds: 4),
    AlignmentGeometry? alignment,
    TrToastStyle? style,
    bool swipeToDismiss = true,
    bool showCloseButton = false,
    String? semanticsLabel,
    VoidCallback? onDismiss,
  }) {
    final id = _nextToastId++;
    late final TrToastEntry entry;
    entry = TrToastEntry._(
      id: id,
      onDismiss: () => dismiss(id),
      isActiveCheck: () =>
          mounted && _records.any((record) => record.id == id && !record.closing),
    );

    final record = _ToastRecord(
      id: id,
      entry: entry,
      title: title,
      description: description,
      icon: icon,
      suffix: suffix,
      suffixBuilder: suffixBuilder,
      variant: variant,
      duration: duration,
      alignment: alignment,
      style: style,
      swipeToDismiss: swipeToDismiss,
      showCloseButton: showCloseButton,
      semanticsLabel: semanticsLabel,
      onDismiss: onDismiss,
    );

    _safeSetState(() {
      _records.add(record);
      while (_records.length > widget.maxVisible) {
        final dropped = _records.removeAt(0);
        dropped.onDismiss?.call();
      }
    });

    return entry;
  }

  /// Dispensa o toast correspondente a [id] se ainda estiver ativo.
  void dismiss(int id) {
    if (!mounted) {
      return;
    }
    final index = _records.indexWhere((record) => record.id == id);
    if (index == -1 || _records[index].closing) {
      return;
    }
    _safeSetState(() {
      _records[index] = _records[index].copyWith(closing: true);
    });
  }

  /// Dispensa todos os toasts ativos neste [TrToaster].
  void dismissAll() {
    if (!mounted || _records.isEmpty) {
      return;
    }
    _safeSetState(() {
      for (var i = 0; i < _records.length; i++) {
        _records[i] = _records[i].copyWith(closing: true);
      }
    });
  }

  void _removeRecord(int id) {
    if (!mounted) {
      return;
    }
    final index = _records.indexWhere((record) => record.id == id);
    if (index == -1) {
      return;
    }
    final removed = _records[index];
    _safeSetState(() {
      _records.removeAt(index);
    });
    removed.onDismiss?.call();
  }

  void _safeSetState(VoidCallback update) {
    if (!mounted) {
      return;
    }
    final phase = SchedulerBinding.instance.schedulerPhase;
    if (phase == SchedulerPhase.persistentCallbacks ||
        phase == SchedulerPhase.midFrameMicrotasks) {
      update();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          setState(() {});
        }
      });
    } else {
      setState(update);
    }
  }

  @override
  void dispose() {
    _records.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final baseStyle = widget.style ?? TrToastStyle.inherit(theme);
    final activeAlignment =
        (_records.isNotEmpty ? _records.last.alignment : null) ??
        widget.alignment ??
        baseStyle.alignment;

    Widget content = Stack(
      children: <Widget>[
        widget.child,
        if (_records.isNotEmpty)
          _TrToastStackLayer(
            records: List<_ToastRecord>.unmodifiable(_records),
            baseStyle: baseStyle,
            alignment: activeAlignment,
            onRemove: _removeRecord,
            onRequestDismiss: dismiss,
          ),
      ],
    );

    if (Directionality.maybeOf(context) == null) {
      content = Directionality(
        textDirection: TextDirection.ltr,
        child: content,
      );
    }

    return content;
  }
}

class _TrToastOverlayHostController extends ChangeNotifier {
  _TrToastOverlayHostController({required this.onAllRemoved});

  final VoidCallback onAllRemoved;
  final List<_ToastRecord> records = <_ToastRecord>[];
  bool _disposed = false;

  bool get isDisposed => _disposed;

  TrToastEntry addToast({
    required Widget title,
    Widget? description,
    Widget? icon,
    Widget? suffix,
    TrToastSuffixBuilder? suffixBuilder,
    required TrToastVariant variant,
    required Duration? duration,
    AlignmentGeometry? alignment,
    TrToastStyle? style,
    required bool swipeToDismiss,
    required bool showCloseButton,
    String? semanticsLabel,
    VoidCallback? onDismiss,
  }) {
    final id = _nextToastId++;
    late final TrToastEntry entry;
    entry = TrToastEntry._(
      id: id,
      onDismiss: () => requestDismiss(id),
      isActiveCheck: () =>
          !_disposed &&
          records.any((record) => record.id == id && !record.closing),
    );

    records.add(
      _ToastRecord(
        id: id,
        entry: entry,
        title: title,
        description: description,
        icon: icon,
        suffix: suffix,
        suffixBuilder: suffixBuilder,
        variant: variant,
        duration: duration,
        alignment: alignment,
        style: style,
        swipeToDismiss: swipeToDismiss,
        showCloseButton: showCloseButton,
        semanticsLabel: semanticsLabel,
        onDismiss: onDismiss,
      ),
    );

    while (records.length > 5) {
      final dropped = records.removeAt(0);
      dropped.onDismiss?.call();
    }

    _notifySafe();
    return entry;
  }

  void requestDismiss(int id) {
    if (_disposed) {
      return;
    }
    final index = records.indexWhere((record) => record.id == id);
    if (index == -1 || records[index].closing) {
      return;
    }
    records[index] = records[index].copyWith(closing: true);
    _notifySafe();
  }

  void completeRemoval(int id) {
    if (_disposed) {
      return;
    }
    final index = records.indexWhere((record) => record.id == id);
    if (index == -1) {
      return;
    }
    final removed = records.removeAt(index);
    removed.onDismiss?.call();

    if (records.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!_disposed && records.isEmpty) {
          onAllRemoved();
          dispose();
        }
      });
    } else {
      _notifySafe();
    }
  }

  void _notifySafe() {
    if (_disposed) {
      return;
    }
    final phase = SchedulerBinding.instance.schedulerPhase;
    if (phase == SchedulerPhase.persistentCallbacks ||
        phase == SchedulerPhase.midFrameMicrotasks) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!_disposed) {
          notifyListeners();
        }
      });
    } else {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    records.clear();
    super.dispose();
  }
}

class _TrToastOverlayHost extends StatefulWidget {
  const _TrToastOverlayHost({required this.controller});

  final _TrToastOverlayHostController controller;

  @override
  State<_TrToastOverlayHost> createState() => _TrToastOverlayHostState();
}

class _TrToastOverlayHostState extends State<_TrToastOverlayHost> {
  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onChanged);
  }

  void _onChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    if (!widget.controller.isDisposed) {
      widget.controller.removeListener(_onChanged);
      widget.controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.controller.records.isEmpty) {
      return const SizedBox.shrink();
    }
    final theme = TrTheme.of(context);
    final baseStyle = TrToastStyle.inherit(theme);
    final firstAlignment = widget.controller.records.last.alignment;

    return Stack(
      children: <Widget>[
        _TrToastStackLayer(
          records: List<_ToastRecord>.unmodifiable(widget.controller.records),
          baseStyle: baseStyle,
          alignment: firstAlignment ?? baseStyle.alignment,
          onRemove: widget.controller.completeRemoval,
          onRequestDismiss: widget.controller.requestDismiss,
        ),
      ],
    );
  }
}

class _TrToastStackLayer extends StatelessWidget {
  const _TrToastStackLayer({
    required this.records,
    required this.baseStyle,
    required this.alignment,
    required this.onRemove,
    required this.onRequestDismiss,
  });

  final List<_ToastRecord> records;
  final TrToastStyle baseStyle;
  final AlignmentGeometry alignment;
  final ValueChanged<int> onRemove;
  final ValueChanged<int> onRequestDismiss;

  @override
  Widget build(BuildContext context) {
    final textDirection =
        Directionality.maybeOf(context) ?? TextDirection.ltr;
    final resolvedAlignment = alignment.resolve(textDirection);
    final isTop = resolvedAlignment.y < 0;

    final orderedRecords = isTop ? records.reversed.toList() : records;

    return Positioned.fill(
      child: SafeArea(
        child: Padding(
          padding: baseStyle.margin,
          child: Align(
            alignment: resolvedAlignment,
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: baseStyle.maxWidth),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: _crossAxisForAlignment(resolvedAlignment),
                  children: <Widget>[
                    for (var i = 0; i < orderedRecords.length; i++) ...<Widget>[
                      if (i > 0) SizedBox(height: baseStyle.stackSpacing),
                      _buildToastItem(orderedRecords[i], isTop),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildToastItem(_ToastRecord record, bool isTop) {
    final id = record.id;
    return _TrToastItem(
      key: ValueKey<int>(id),
      record: record,
      isTopAlignment: isTop,
      onRequestDismiss: () => onRequestDismiss(id),
      onRemoved: () => onRemove(id),
    );
  }

  CrossAxisAlignment _crossAxisForAlignment(Alignment alignment) {
    if (alignment.x < -0.25) {
      return CrossAxisAlignment.start;
    }
    if (alignment.x > 0.25) {
      return CrossAxisAlignment.end;
    }
    return CrossAxisAlignment.center;
  }
}

class _TrToastItem extends StatefulWidget {
  const _TrToastItem({
    required this.record,
    required this.isTopAlignment,
    required this.onRequestDismiss,
    required this.onRemoved,
    super.key,
  });

  final _ToastRecord record;
  final bool isTopAlignment;
  final VoidCallback onRequestDismiss;
  final VoidCallback onRemoved;

  @override
  State<_TrToastItem> createState() => _TrToastItemState();
}

class _TrToastItemState extends State<_TrToastItem>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  Timer? _autoDismissTimer;
  bool _isDismissing = false;
  bool _disableAnimations = false;
  bool _hasStarted = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
    final duration = widget.record.duration;
    if (duration != null) {
      _autoDismissTimer = Timer(duration, _beginExit);
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _disableAnimations = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    if (!_hasStarted) {
      _hasStarted = true;
      final theme = TrTheme.of(context);
      final effectiveStyle =
          widget.record.style ??
          TrToastStyle.inherit(theme, variant: widget.record.variant);
      if (_disableAnimations ||
          effectiveStyle.transitionDuration <= Duration.zero) {
        _controller.value = 1.0;
      } else {
        _controller.animateTo(
          1.0,
          duration: effectiveStyle.transitionDuration,
          curve: effectiveStyle.transitionCurve,
        );
      }
    }
  }

  @override
  void didUpdateWidget(covariant _TrToastItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!oldWidget.record.closing && widget.record.closing) {
      _beginExit();
    }
  }

  void _beginExit() {
    _autoDismissTimer?.cancel();
    _autoDismissTimer = null;
    if (_isDismissing || !mounted) {
      return;
    }
    _isDismissing = true;

    final theme = TrTheme.of(context);
    final effectiveStyle =
        widget.record.style ??
        TrToastStyle.inherit(theme, variant: widget.record.variant);

    if (_disableAnimations ||
        effectiveStyle.transitionDuration <= Duration.zero) {
      widget.onRemoved();
      return;
    }

    _controller
        .animateBack(
          0.0,
          duration: effectiveStyle.transitionDuration,
          curve: effectiveStyle.transitionCurve,
        )
        .whenComplete(() {
          if (mounted) {
            widget.onRemoved();
          }
        });
  }

  @override
  void dispose() {
    _autoDismissTimer?.cancel();
    _autoDismissTimer = null;
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final record = widget.record;
    final suffixWidget =
        record.suffixBuilder?.call(context, record.entry) ?? record.suffix;

    Widget card = TrToast(
      title: record.title,
      description: record.description,
      icon: record.icon,
      suffix: suffixWidget,
      variant: record.variant,
      style: record.style,
      showCloseButton: record.showCloseButton,
      semanticsLabel: record.semanticsLabel,
      onDismiss: widget.onRequestDismiss,
    );

    if (record.swipeToDismiss) {
      card = Dismissible(
        key: ValueKey<String>('tr_toast_dismiss_${record.id}'),
        direction: DismissDirection.horizontal,
        onDismissed: (_) {
          _autoDismissTimer?.cancel();
          _autoDismissTimer = null;
          _isDismissing = true;
          widget.onRemoved();
        },
        child: card,
      );
    }

    if (_disableAnimations) {
      return card;
    }

    final slideBegin = Offset(0.0, widget.isTopAlignment ? -0.35 : 0.35);

    return FadeTransition(
      opacity: _controller,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: slideBegin,
          end: Offset.zero,
        ).animate(_controller),
        child: card,
      ),
    );
  }
}

@immutable
final class _ToastRecord {
  const _ToastRecord({
    required this.id,
    required this.entry,
    required this.title,
    required this.variant,
    required this.swipeToDismiss,
    required this.showCloseButton,
    this.description,
    this.icon,
    this.suffix,
    this.suffixBuilder,
    this.duration,
    this.alignment,
    this.style,
    this.semanticsLabel,
    this.onDismiss,
    this.closing = false,
  });

  final int id;
  final TrToastEntry entry;
  final Widget title;
  final Widget? description;
  final Widget? icon;
  final Widget? suffix;
  final TrToastSuffixBuilder? suffixBuilder;
  final TrToastVariant variant;
  final Duration? duration;
  final AlignmentGeometry? alignment;
  final TrToastStyle? style;
  final bool swipeToDismiss;
  final bool showCloseButton;
  final String? semanticsLabel;
  final VoidCallback? onDismiss;
  final bool closing;

  _ToastRecord copyWith({bool? closing}) {
    return _ToastRecord(
      id: id,
      entry: entry,
      title: title,
      description: description,
      icon: icon,
      suffix: suffix,
      suffixBuilder: suffixBuilder,
      variant: variant,
      duration: duration,
      alignment: alignment,
      style: style,
      swipeToDismiss: swipeToDismiss,
      showCloseButton: showCloseButton,
      semanticsLabel: semanticsLabel,
      onDismiss: onDismiss,
      closing: closing ?? this.closing,
    );
  }
}
