import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/_internal/internal.dart';
import 'package:trama_ui/src/components/popover/popover.dart';
import 'package:trama_ui/src/components/popover_menu/tr_popover_menu_style.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Menu popover ancorado que compõe [TrPopover] com [TrItemGroup]/[TrItem].
///
/// Fecha automaticamente quando um item é selecionado (quando [closeOnSelect]
/// for `true`), ao tocar fora ou ao pressionar `Escape`.
class TrPopoverMenu extends StatelessWidget {
  /// Cria um [TrPopoverMenu].
  const TrPopoverMenu({
    required this.menu,
    this.builder,
    this.child,
    this.controller,
    this.style,
    this.targetAnchor = AlignmentDirectional.bottomStart,
    this.followerAnchor = AlignmentDirectional.topStart,
    this.offset,
    this.overflow = TrPortalOverflowStrategy.flipThenShift,
    this.viewportPadding = const EdgeInsets.all(8),
    this.dismissOnTapOutside = true,
    this.dismissOnEscape = true,
    this.closeOnSelect = true,
    this.semanticsLabel,
    super.key,
  }) : assert(
         builder != null || child != null,
         'Either builder or child must be provided to TrPopoverMenu',
       );

  /// Seções ordenadas do menu (normalmente instâncias de [TrItemGroup]).
  final List<Widget> menu;

  /// Construtor opcional para o alvo de ancoragem que recebe o controlador ativo.
  final TrPopoverTargetBuilder? builder;

  /// Widget alvo de ancoragem estático opcional.
  final Widget? child;

  /// Controlador externo opcional.
  final TrPopoverController? controller;

  /// Sobrescrita opcional de estilo. O padrão é [TrPopoverMenuStyle.inherit].
  final TrPopoverMenuStyle? style;

  /// Ponto de ancoragem no widget alvo.
  final AlignmentGeometry targetAnchor;

  /// Ponto de ancoragem na superfície do menu alinhado a [targetAnchor].
  final AlignmentGeometry followerAnchor;

  /// Sobrescrita opcional de deslocamento.
  final Offset? offset;

  /// Estratégia de transbordamento encaminhada para [TrPopover].
  final TrPortalOverflowStrategy overflow;

  /// Preenchimento seguro dentro das bordas da viewport encaminhado para [TrPopover].
  final EdgeInsets viewportPadding;

  /// Indica se tocar fora fecha o menu.
  final bool dismissOnTapOutside;

  /// Indica se pressionar `Escape` fecha o menu.
  final bool dismissOnEscape;

  /// Indica se selecionar um item dentro de [menu] fecha o menu automaticamente.
  final bool closeOnSelect;

  /// Rótulo de acessibilidade opcional para a superfície do menu.
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle = style ?? TrPopoverMenuStyle.inherit(theme);
    final resolvedPopoverStyle = effectiveStyle.popoverStyle.copyWith(
      minWidth: effectiveStyle.minWidth,
      maxWidth: effectiveStyle.maxWidth,
    );

    return TrPopover(
      controller: controller,
      style: resolvedPopoverStyle,
      targetAnchor: targetAnchor,
      followerAnchor: followerAnchor,
      offset: offset,
      overflow: overflow,
      viewportPadding: viewportPadding,
      dismissOnTapOutside: dismissOnTapOutside,
      dismissOnEscape: dismissOnEscape,
      semanticsLabel: semanticsLabel,
      builder: builder,
      popoverBuilder: (overlayContext, activeController) {
        final Widget content = Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            for (var i = 0; i < menu.length; i++) ...<Widget>[
              menu[i],
              if (i < menu.length - 1)
                SizedBox(height: effectiveStyle.groupSpacing),
            ],
          ],
        );

        final Widget scrollableContent = effectiveStyle.maxHeight != null
            ? ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: effectiveStyle.maxHeight!,
                ),
                child: SingleChildScrollView(child: content),
              )
            : content;

        if (!closeOnSelect) {
          return scrollableContent;
        }

        return Listener(
          behavior: HitTestBehavior.translucent,
          onPointerUp: (_) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              activeController.hide();
            });
          },
          child: scrollableContent,
        );
      },
      child: child,
    );
  }
}
