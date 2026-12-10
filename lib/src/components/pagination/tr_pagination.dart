import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/src/components/pagination/tr_pagination_controller.dart';
import 'package:trama_ui/src/components/pagination/tr_pagination_style.dart';
import 'package:trama_ui/src/components/tappable/tappable.dart';
import 'package:trama_ui/src/iconography/tr_icon.dart';
import 'package:trama_ui/src/iconography/tr_icon_data.dart';
import 'package:trama_ui/src/iconography/tr_icons.dart';
import 'package:trama_ui/src/localization/tr_localizations.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Barra de navegação por páginas baseada em [TrPaginationController],
/// [TrPaginationStyle] e [TrLocalizations], impondo limites estritos de
/// `1..totalPages`.
class TrPagination extends StatefulWidget {
  /// Cria um [TrPagination].
  const TrPagination({
    this.controller,
    this.totalPages = 1,
    this.initialPage = 1,
    this.onPageChanged,
    this.style,
    this.showEdges = true,
    super.key,
  }) : assert(
         controller != null || totalPages >= 1,
         'totalPages must be at least 1 when controller is not provided.',
       ),
       assert(
         controller != null || (initialPage >= 1 && initialPage <= totalPages),
         'initialPage must be between 1 and totalPages.',
       );

  /// Controlador externo opcional. Se omitido, um controlador interno é utilizado.
  final TrPaginationController? controller;

  /// Total de páginas quando nenhum [controller] externo é fornecido.
  final int totalPages;

  /// Página inicial (base 1) quando nenhum [controller] externo é fornecido.
  final int initialPage;

  /// Chamado sempre que a página ativa muda para uma nova página válida.
  final ValueChanged<int>? onPageChanged;

  /// Sobrescrita opcional de estilo. O padrão é [TrPaginationStyle.inherit].
  final TrPaginationStyle? style;

  /// Indica se os controles de anterior/próxima são exibidos.
  final bool showEdges;

  @override
  State<TrPagination> createState() => _TrPaginationState();
}

class _TrPaginationState extends State<TrPagination> {
  TrPaginationController? _internalController;

  TrPaginationController get _effectiveController =>
      widget.controller ??
      (_internalController ??= TrPaginationController(
        totalPages: widget.totalPages,
        initialPage: widget.initialPage,
      ));

  @override
  void initState() {
    super.initState();
    _effectiveController.addListener(_onControllerChanged);
  }

  @override
  void didUpdateWidget(covariant TrPagination oldWidget) {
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
        widget.totalPages != oldWidget.totalPages) {
      _effectiveController.updateTotalPages(widget.totalPages);
    }
  }

  @override
  void dispose() {
    _effectiveController.removeListener(_onControllerChanged);
    _internalController?.dispose();
    super.dispose();
  }

  void _onControllerChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  void _handlePageTap(int targetPage) {
    if (_effectiveController.goTo(targetPage)) {
      widget.onPageChanged?.call(_effectiveController.page);
    }
  }

  void _handlePrevious() {
    if (_effectiveController.previous()) {
      widget.onPageChanged?.call(_effectiveController.page);
    }
  }

  void _handleNext() {
    if (_effectiveController.next()) {
      widget.onPageChanged?.call(_effectiveController.page);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle = widget.style ?? TrPaginationStyle.inherit(theme);
    final l10n = TrLocalizations.of(context);
    final controller = _effectiveController;
    final pages = controller.visiblePages;

    return Semantics(
      container: true,
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: effectiveStyle.itemSpacing,
        runSpacing: effectiveStyle.itemSpacing,
        children: [
          if (widget.showEdges)
            _PaginationEdgeButton(
              label: l10n.paginationPrevious,
              icon: TrIcons.chevronLeft,
              iconLeading: true,
              enabled: controller.hasPrevious,
              onPress: controller.hasPrevious ? _handlePrevious : null,
              style: effectiveStyle,
              borderWidth: theme.borderWidth,
            ),
          for (final entry in pages)
            if (entry == null)
              _PaginationEllipsis(style: effectiveStyle)
            else
              _PaginationPageButton(
                page: entry,
                selected: entry == controller.page,
                semanticsLabel: '${l10n.paginationPagePrefix} $entry',
                onPress: () => _handlePageTap(entry),
                style: effectiveStyle,
                borderWidth: theme.borderWidth,
              ),
          if (widget.showEdges)
            _PaginationEdgeButton(
              label: l10n.paginationNext,
              icon: TrIcons.chevronRight,
              iconLeading: false,
              enabled: controller.hasNext,
              onPress: controller.hasNext ? _handleNext : null,
              style: effectiveStyle,
              borderWidth: theme.borderWidth,
            ),
        ],
      ),
    );
  }
}

class _PaginationEdgeButton extends StatelessWidget {
  const _PaginationEdgeButton({
    required this.label,
    required this.icon,
    required this.iconLeading,
    required this.enabled,
    required this.onPress,
    required this.style,
    required this.borderWidth,
  });

  final String label;
  final TrIconData icon;
  final bool iconLeading;
  final bool enabled;
  final VoidCallback? onPress;
  final TrPaginationStyle style;
  final double borderWidth;

  @override
  Widget build(BuildContext context) {
    final textStyle = enabled
        ? style.inactiveTextStyle
        : style.disabledTextStyle;

    return Semantics(
      button: true,
      enabled: enabled,
      label: label,
      child: TrTappable(
        onPress: enabled ? onPress : null,
        child: Container(
          constraints: BoxConstraints(minHeight: style.minItemSize),
          padding: style.itemPadding,
          decoration: BoxDecoration(
            color: style.inactiveBackgroundColor,
            borderRadius: style.borderRadius,
            border: borderWidth > 0
                ? Border.all(
                    color: enabled
                        ? style.borderColor
                        : style.borderColor.withValues(alpha: 0.4),
                    width: borderWidth,
                  )
                : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (iconLeading) ...[
                TrIcon(icon, size: 16, color: textStyle.color),
                const SizedBox(width: 4),
              ],
              Text(label, style: textStyle),
              if (!iconLeading) ...[
                const SizedBox(width: 4),
                TrIcon(icon, size: 16, color: textStyle.color),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _PaginationPageButton extends StatelessWidget {
  const _PaginationPageButton({
    required this.page,
    required this.selected,
    required this.semanticsLabel,
    required this.onPress,
    required this.style,
    required this.borderWidth,
  });

  final int page;
  final bool selected;
  final String semanticsLabel;
  final VoidCallback onPress;
  final TrPaginationStyle style;
  final double borderWidth;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: semanticsLabel,
      child: TrTappable(
        onPress: onPress,
        child: Container(
          constraints: BoxConstraints(
            minWidth: style.minItemSize,
            minHeight: style.minItemSize,
          ),
          padding: style.itemPadding,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected
                ? style.activeBackgroundColor
                : style.inactiveBackgroundColor,
            borderRadius: style.borderRadius,
            border: borderWidth > 0
                ? Border.all(
                    color: selected
                        ? style.activeBorderColor
                        : style.borderColor,
                    width: borderWidth,
                  )
                : null,
          ),
          child: Text(
            '$page',
            style: selected ? style.activeTextStyle : style.inactiveTextStyle,
          ),
        ),
      ),
    );
  }
}

class _PaginationEllipsis extends StatelessWidget {
  const _PaginationEllipsis({required this.style});

  final TrPaginationStyle style;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        minWidth: style.minItemSize,
        minHeight: style.minItemSize,
      ),
      alignment: Alignment.center,
      child: Text('...', style: style.inactiveTextStyle),
    );
  }
}
