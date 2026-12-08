import 'package:flutter/material.dart';
import 'package:trama_ui/src/components/collapsible/collapsible.dart';
import 'package:trama_ui/src/components/divider/divider.dart';
import 'package:trama_ui/src/components/sidebar/tr_sidebar_controller.dart';
import 'package:trama_ui/src/components/sidebar/tr_sidebar_style.dart';
import 'package:trama_ui/src/components/tappable/tappable.dart';
import 'package:trama_ui/src/iconography/tr_icon.dart';
import 'package:trama_ui/src/iconography/tr_icon_data.dart';
import 'package:trama_ui/src/iconography/tr_icons.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Um item individual de navegação dentro de [TrSidebarGroup].
@immutable
final class TrSidebarItem {
  /// Cria um [TrSidebarItem].
  const TrSidebarItem({
    required this.label,
    this.icon,
    this.selected = false,
    this.onPress,
    this.semanticsLabel,
  });

  /// Rótulo visível do item.
  final String label;

  /// Ícone inicial opcional.
  final TrIconData? icon;

  /// Indica se este item está atualmente ativo.
  final bool selected;

  /// Callback invocado quando o item é pressionado.
  final VoidCallback? onPress;

  /// Substituição opcional do rótulo de acessibilidade.
  final String? semanticsLabel;
}

/// Um grupo recolhível de [TrSidebarItem]s dentro de [TrSidebar].
@immutable
final class TrSidebarGroup {
  /// Cria um [TrSidebarGroup].
  const TrSidebarGroup({
    required this.id,
    required this.label,
    required this.children,
    this.initiallyExpanded = true,
  });

  /// Identificador estável usado por [TrSidebarController] para rastrear a expansão.
  final String id;

  /// Rótulo do cabeçalho do grupo.
  final String label;

  /// Itens pertencentes a este grupo.
  final List<TrSidebarItem> children;

  /// Indica se este grupo inicia expandido quando não definido explicitamente em
  /// [TrSidebarController].
  final bool initiallyExpanded;
}

/// Barra lateral de navegação responsiva com slots de cabeçalho/rodapé, grupos recolhíveis
/// via [TrCollapsible] e gerenciamento de estado com [TrSidebarController].
class TrSidebar extends StatefulWidget {
  /// Cria um [TrSidebar].
  const TrSidebar({
    required this.groups,
    this.controller,
    this.header,
    this.footer,
    this.style,
    this.onExpandedChanged,
    super.key,
  });

  /// Grupos de navegação recolhíveis renderizados dentro da barra lateral.
  final List<TrSidebarGroup> groups;

  /// Controlador externo opcional. Se omitido, um controlador interno é utilizado.
  final TrSidebarController? controller;

  /// Widget de cabeçalho opcional renderizado acima dos grupos roláveis.
  final Widget? header;

  /// Widget de rodapé opcional renderizado abaixo dos grupos roláveis.
  final Widget? footer;

  /// Substituição opcional de estilo. Por padrão usa [TrSidebarStyle.inherit].
  final TrSidebarStyle? style;

  /// Chamado quando o estado expandido da barra lateral muda.
  final ValueChanged<bool>? onExpandedChanged;

  @override
  State<TrSidebar> createState() => _TrSidebarState();
}

class _TrSidebarState extends State<TrSidebar> {
  TrSidebarController? _internalController;
  bool _lastExpanded = true;

  TrSidebarController get _effectiveController =>
      widget.controller ??
      (_internalController ??= TrSidebarController(
        expandedGroups: {
          for (final group in widget.groups)
            if (group.initiallyExpanded) group.id,
        },
      ));

  @override
  void initState() {
    super.initState();
    _seedInitialGroups();
    _lastExpanded = _effectiveController.expanded;
    _effectiveController.addListener(_onControllerChanged);
  }

  void _seedInitialGroups() {
    if (widget.controller != null) {
      for (final group in widget.groups) {
        if (group.initiallyExpanded &&
            !widget.controller!.isGroupExpanded(group.id)) {
          widget.controller!.setGroupExpanded(group.id, true);
        }
      }
    }
  }

  @override
  void didUpdateWidget(covariant TrSidebar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      final previous = oldWidget.controller ?? _internalController;
      previous?.removeListener(_onControllerChanged);
      if (widget.controller != null) {
        _internalController?.dispose();
        _internalController = null;
      }
      _lastExpanded = _effectiveController.expanded;
      _effectiveController.addListener(_onControllerChanged);
    }
  }

  @override
  void dispose() {
    _effectiveController.removeListener(_onControllerChanged);
    _internalController?.dispose();
    super.dispose();
  }

  void _onControllerChanged() {
    final currentExpanded = _effectiveController.expanded;
    if (currentExpanded != _lastExpanded) {
      _lastExpanded = currentExpanded;
      widget.onExpandedChanged?.call(currentExpanded);
    }
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle = widget.style ?? TrSidebarStyle.inherit(theme);
    final controller = _effectiveController;
    final isExpanded = controller.expanded;
    final targetWidth = isExpanded
        ? effectiveStyle.expandedWidth
        : effectiveStyle.collapsedWidth;

    return Semantics(
      container: true,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: targetWidth,
        decoration: BoxDecoration(
          color: effectiveStyle.backgroundColor,
          border: theme.borderWidth > 0
              ? Border(
                  right: BorderSide(
                    color: effectiveStyle.borderColor,
                    width: theme.borderWidth,
                  ),
                )
              : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (widget.header != null) ...[
              Padding(
                padding: effectiveStyle.padding,
                child: widget.header,
              ),
              const TrDivider(),
            ],
            Expanded(
              child: ListView(
                padding: effectiveStyle.padding,
                children: [
                  for (final group in widget.groups)
                    _TrSidebarGroupWidget(
                      group: group,
                      sidebarExpanded: isExpanded,
                      groupExpanded: controller.isGroupExpanded(group.id),
                      onToggleGroup: () => controller.toggleGroup(group.id),
                      style: effectiveStyle,
                    ),
                ],
              ),
            ),
            if (widget.footer != null) ...[
              const TrDivider(),
              Padding(
                padding: effectiveStyle.padding,
                child: widget.footer,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _TrSidebarGroupWidget extends StatelessWidget {
  const _TrSidebarGroupWidget({
    required this.group,
    required this.sidebarExpanded,
    required this.groupExpanded,
    required this.onToggleGroup,
    required this.style,
  });

  final TrSidebarGroup group;
  final bool sidebarExpanded;
  final bool groupExpanded;
  final VoidCallback onToggleGroup;
  final TrSidebarStyle style;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (sidebarExpanded)
          Semantics(
            button: true,
            expanded: groupExpanded,
            label: group.label,
            child: TrTappable(
              onPress: onToggleGroup,
              child: Padding(
                padding: style.itemPadding,
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        group.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: style.groupLabelStyle,
                      ),
                    ),
                    TrIcon(
                      groupExpanded ? TrIcons.caretUp : TrIcons.caretDown,
                      size: 14,
                      color: style.iconColor,
                    ),
                  ],
                ),
              ),
            ),
          ),
        TrCollapsible(
          value: (!sidebarExpanded || groupExpanded) ? 1.0 : 0.0,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final item in group.children)
                _TrSidebarItemTile(
                  item: item,
                  sidebarExpanded: sidebarExpanded,
                  style: style,
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _TrSidebarItemTile extends StatelessWidget {
  const _TrSidebarItemTile({
    required this.item,
    required this.sidebarExpanded,
    required this.style,
  });

  final TrSidebarItem item;
  final bool sidebarExpanded;
  final TrSidebarStyle style;

  @override
  Widget build(BuildContext context) {
    final iconColor = item.selected ? style.selectedIconColor : style.iconColor;
    final textStyle = item.selected
        ? style.itemSelectedTextStyle
        : style.itemTextStyle;

    return Semantics(
      button: true,
      selected: item.selected,
      enabled: item.onPress != null,
      label: item.semanticsLabel ?? item.label,
      child: TrTappable(
        onPress: item.onPress,
        child: Container(
          padding: style.itemPadding,
          decoration: BoxDecoration(
            color: item.selected
                ? style.itemSelectedBackgroundColor
                : Colors.transparent,
            borderRadius: style.borderRadius,
          ),
          child: Row(
            mainAxisAlignment: sidebarExpanded
                ? MainAxisAlignment.start
                : MainAxisAlignment.center,
            children: [
              if (item.icon != null)
                TrIcon(
                  item.icon!,
                  size: 18,
                  color: iconColor,
                ),
              if (sidebarExpanded) ...[
                if (item.icon != null) const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    item.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textStyle,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
