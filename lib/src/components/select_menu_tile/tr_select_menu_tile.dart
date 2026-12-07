import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/item/item.dart';
import 'package:trama_ui/src/components/item_group/item_group.dart';
import 'package:trama_ui/src/components/popover/popover.dart';
import 'package:trama_ui/src/components/popover_menu/popover_menu.dart';
import 'package:trama_ui/src/components/select_menu_tile/tr_select_menu_tile_style.dart';
import 'package:trama_ui/src/components/tile/tile.dart';
import 'package:trama_ui/src/iconography/tr_icon.dart';
import 'package:trama_ui/src/iconography/tr_icons.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Descritor de opção exibido dentro do [TrPopoverMenu] ancorado de um
/// [TrSelectMenuTile].
@immutable
class TrSelectMenuTileOption<T> {
  /// Cria um [TrSelectMenuTileOption].
  const TrSelectMenuTileOption({
    required this.value,
    required this.title,
    this.subtitle,
    this.prefix,
    this.enabled = true,
    this.semanticsLabel,
  });

  /// Valor lógico representado por esta opção.
  final T value;

  /// Widget de rótulo primário exibido no menu e refletido em [TrTile.details]
  /// por padrão quando selecionado.
  final Widget title;

  /// Linha secundária opcional exibida no menu.
  final Widget? subtitle;

  /// Widget inicial opcional de ícone/avatar.
  final Widget? prefix;

  /// Indica se esta opção aceita interação do usuário.
  final bool enabled;

  /// Rótulo acessível opcional para esta opção.
  final String? semanticsLabel;
}

/// Tile interativo que abre um [TrPopoverMenu] ancorado de opções selecionáveis
/// e reflete o valor escolhido em [TrTile.details].
class TrSelectMenuTile<T> extends StatefulWidget {
  /// Cria um [TrSelectMenuTile].
  const TrSelectMenuTile({
    required this.title,
    required this.options,
    this.subtitle,
    this.prefix,
    this.suffix,
    this.value,
    this.initialValue,
    this.onChange,
    this.detailsBuilder,
    this.enabled = true,
    this.controller,
    this.style,
    this.targetAnchor = AlignmentDirectional.bottomEnd,
    this.followerAnchor = AlignmentDirectional.topEnd,
    this.semanticsLabel,
    super.key,
  });

  /// Widget de rótulo primário renderizado no [TrTile] gatilho.
  final Widget title;

  /// Linha secundária opcional renderizada no [TrTile] gatilho.
  final Widget? subtitle;

  /// Widget inicial opcional de ícone/avatar renderizado no [TrTile] gatilho.
  final Widget? prefix;

  /// Widget final personalizado opcional que substitui o ícone chevron padrão.
  final Widget? suffix;

  /// Opções selecionáveis renderizadas dentro do [TrPopoverMenu] ancorado.
  final List<TrSelectMenuTileOption<T>> options;

  /// Valor selecionado controlado. Quando não nulo, tem precedência sobre o estado
  /// interno.
  final T? value;

  /// Valor inicial selecionado usado quando [value] é `null`.
  final T? initialValue;

  /// Callback invocado quando o usuário seleciona uma opção.
  final ValueChanged<T>? onChange;

  /// Construtor opcional que personaliza o widget [TrTile.details] para a seleção
  /// ativa. Por padrão exibe o [title] da opção selecionada.
  final Widget? Function(BuildContext context, T? value)? detailsBuilder;

  /// Indica se este tile aceita interação do usuário.
  final bool enabled;

  /// [TrPopoverController] externo opcional.
  final TrPopoverController? controller;

  /// Substituição opcional de estilo. Por padrão usa [TrSelectMenuTileStyle.inherit].
  final TrSelectMenuTileStyle? style;

  /// Ponto de ancoragem no tile gatilho.
  final AlignmentGeometry targetAnchor;

  /// Ponto de ancoragem no menu popover alinhado a [targetAnchor].
  final AlignmentGeometry followerAnchor;

  /// Rótulo acessível opcional para o tile gatilho.
  final String? semanticsLabel;

  @override
  State<TrSelectMenuTile<T>> createState() => _TrSelectMenuTileState<T>();
}

class _TrSelectMenuTileState<T> extends State<TrSelectMenuTile<T>> {
  T? _internalValue;
  TrPopoverController? _internalController;

  T? get _effectiveValue => widget.value ?? _internalValue;

  TrPopoverController get _effectiveController =>
      widget.controller ?? _internalController!;

  @override
  void initState() {
    super.initState();
    _internalValue = widget.value ?? widget.initialValue;
    if (widget.controller == null) {
      _internalController = TrPopoverController();
    }
  }

  @override
  void didUpdateWidget(covariant TrSelectMenuTile<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != null && widget.value != _internalValue) {
      _internalValue = widget.value;
    }
    if (oldWidget.controller != widget.controller) {
      if (widget.controller == null) {
        _internalController ??= TrPopoverController();
      } else {
        _internalController?.dispose();
        _internalController = null;
      }
    }
  }

  @override
  void dispose() {
    _internalController?.dispose();
    super.dispose();
  }

  Widget? _resolveDetails(BuildContext context) {
    final current = _effectiveValue;
    if (widget.detailsBuilder != null) {
      return widget.detailsBuilder!(context, current);
    }
    if (current == null) {
      return null;
    }
    for (final option in widget.options) {
      if (option.value == current) {
        return option.title;
      }
    }
    return null;
  }

  void _handleSelect(TrSelectMenuTileOption<T> option) {
    if (!widget.enabled || !option.enabled) {
      return;
    }
    if (widget.value == null) {
      setState(() {
        _internalValue = option.value;
      });
    }
    widget.onChange?.call(option.value);
    _effectiveController.hide();
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle = widget.style ?? TrSelectMenuTileStyle.inherit(theme);
    final current = _effectiveValue;

    return TrPopoverMenu(
      controller: _effectiveController,
      style: effectiveStyle.popoverMenuStyle,
      targetAnchor: widget.targetAnchor,
      followerAnchor: widget.followerAnchor,
      closeOnSelect: false,
      menu: <Widget>[
        TrItemGroup(
          style: effectiveStyle.itemGroupStyle,
          children: widget.options.map((option) {
            final isSelected = option.value == current;
            final isOptionEnabled = widget.enabled && option.enabled;
            return TrItem(
              title: option.title,
              subtitle: option.subtitle,
              prefix: option.prefix,
              suffix: isSelected
                  ? TrIcon(
                      TrIcons.check,
                      size: effectiveStyle.checkIconSize,
                      color: effectiveStyle.checkIconColor,
                    )
                  : null,
              enabled: isOptionEnabled,
              selected: isSelected,
              style: effectiveStyle.itemStyle,
              semanticsLabel: option.semanticsLabel,
              onPress: isOptionEnabled ? () => _handleSelect(option) : null,
            );
          }).toList(),
        ),
      ],
      builder: (context, popoverController, _) {
        return TrTile(
          title: widget.title,
          subtitle: widget.subtitle,
          prefix: widget.prefix,
          details: _resolveDetails(context),
          suffix:
              widget.suffix ??
              TrIcon(
                TrIcons.chevronDown,
                size: effectiveStyle.chevronSize,
                color: widget.enabled
                    ? effectiveStyle.chevronColor
                    : effectiveStyle.disabledChevronColor,
              ),
          enabled: widget.enabled,
          style: effectiveStyle.tileStyle,
          semanticsLabel: widget.semanticsLabel,
          onPress: widget.enabled ? popoverController.toggle : null,
        );
      },
    );
  }
}
