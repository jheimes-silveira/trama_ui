import 'package:material_ui/material_ui.dart';
import 'package:flutter_appbar/flutter_appbar.dart' as fa;
import 'package:flutter_nested_scroll/flutter_nested_scroll.dart' as fns;
import 'package:trama_ui/src/components/scaffold/tr_fixed_bottom_bar.dart';
import 'package:trama_ui/src/components/scaffold/tr_scaffold_style.dart';
import 'package:trama_ui/src/components/tr_app_bar.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Scaffold estrutural de página que combina slots de layout (`header`,
/// `child`/`body`, `sidebar`, `footer`) com [appBars] sincronizadas,
/// [fixedBottomBar], [bottomNavigationBar], [drawer] e [endDrawer] do Trama UI.
class TrScaffold extends StatelessWidget {
  /// Cria um [TrScaffold].
  ///
  /// É obrigatório informar [body] ou [child].
  const TrScaffold({
    super.key,
    this.body,
    this.child,
    this.header,
    this.sidebar,
    this.footer,
    this.childPad = false,
    this.style,
    this.appBars,
    this.appBar,
    this.bottomNavigationBar,
    this.fixedBottomBar,
    this.isScrollable = true,
    this.bottomSheet,
    this.floatingActionButton,
    this.backgroundColor,
    this.resizeToAvoidBottomInset,
    this.controller,
    this.isBottomBarScrollable = false,
    this.drawer,
    this.endDrawer,
    this.onDrawerChanged,
    this.onEndDrawerChanged,
  }) : assert(
         body != null || child != null,
         'Either body or child must be provided to TrScaffold.',
       );

  /// Conteúdo principal da tela (alias de [child] mantido para compatibilidade).
  final Widget? body;

  /// Conteúdo principal da tela.
  final Widget? child;

  /// Slot opcional de cabeçalho superior renderizado acima do conteúdo principal.
  final Widget? header;

  /// Barra lateral persistente opcional renderizada ao lado da coluna principal.
  final Widget? sidebar;

  /// Slot estrutural opcional de rodapé renderizado abaixo do conteúdo principal.
  final Widget? footer;

  /// Indica se [body]/[child] deve ser envolvido por [TrScaffoldStyle.childPadding].
  final bool childPad;

  /// Sobrescrita opcional de estilo visual. Por padrão usa [TrScaffoldStyle.inherit].
  final TrScaffoldStyle? style;

  /// Lista de [TrAppBar] sincronizadas com a rolagem (ignorada quando [appBar] é informada).
  final List<TrAppBar>? appBars;

  /// Barra superior padrão do Flutter ([PreferredSizeWidget]) que sobrescreve [appBars].
  final PreferredSizeWidget? appBar;

  /// Barra de navegação inferior padrão posicionada abaixo de [fixedBottomBar].
  final Widget? bottomNavigationBar;

  /// Barra de ações fixa exibida acima de [bottomNavigationBar].
  final TrFixedBottomBar? fixedBottomBar;

  /// Indica se [appBars] sincronizam a rolagem com o conteúdo principal.
  final bool isScrollable;

  /// Folha inferior (bottom sheet) persistente opcional.
  final Widget? bottomSheet;

  /// Botão de ação flutuante (FAB) opcional.
  final Widget? floatingActionButton;

  /// Cor de fundo opcional que sobrescreve [TrScaffoldStyle.backgroundColor].
  final Color? backgroundColor;

  /// Indica se o scaffold redimensiona quando o teclado virtual está visível.
  final bool? resizeToAvoidBottomInset;

  /// Controlador de rolagem sincronizado com [appBars] e [isBottomBarScrollable].
  final TrScrollController? controller;

  /// Indica se [fixedBottomBar] / [bottomNavigationBar] recolhem com a rolagem.
  final bool isBottomBarScrollable;

  /// Menu lateral (drawer) opcional à esquerda/início.
  final Widget? drawer;

  /// Menu lateral (drawer) opcional à direita/fim.
  final Widget? endDrawer;

  /// Callback acionado quando [drawer] abre ou fecha.
  final DrawerCallback? onDrawerChanged;

  /// Callback acionado quando [endDrawer] abre ou fecha.
  final DrawerCallback? onEndDrawerChanged;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final effectiveStyle = style ?? TrScaffoldStyle.inherit(ds);
    final resolvedChild = body ?? child!;

    Widget effectiveContent = childPad
        ? Padding(padding: effectiveStyle.childPadding, child: resolvedChild)
        : resolvedChild;

    final useAppBar = appBar != null;

    if (!useAppBar && isScrollable && appBars != null && appBars!.isNotEmpty) {
      final faAppBars = appBars!.map((trAppBar) {
        final behavior = switch (trAppBar.behavior) {
          TrAppBarBehavior.floating => const fa.MaterialAppBarBehavior(
            floating: true,
            bouncing: true,
          ),
          TrAppBarBehavior.pinned => const fa.AbsoluteAppBarBehavior(),
          TrAppBarBehavior.normal => const fa.MaterialAppBarBehavior(
            bouncing: true,
          ),
        };

        return fa.AppBar(behavior: behavior, body: trAppBar);
      }).toList();

      effectiveContent = fa.AppBarConnection(
        appBars: faAppBars,
        controller: controller?.appBarController,
        scrollController: controller,
        child: effectiveContent,
      );
    }

    Widget structuredBody;
    if (header != null || footer != null || sidebar != null) {
      Widget mainColumn = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          if (header != null)
            effectiveStyle.headerDecoration != null
                ? DecoratedBox(
                    decoration: effectiveStyle.headerDecoration!,
                    child: header,
                  )
                : header!,
          Expanded(child: effectiveContent),
          if (footer != null)
            effectiveStyle.footerDecoration != null
                ? DecoratedBox(
                    decoration: effectiveStyle.footerDecoration!,
                    child: footer,
                  )
                : footer!,
        ],
      );

      if (sidebar != null) {
        mainColumn = Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            DecoratedBox(
              decoration: BoxDecoration(
                color: effectiveStyle.sidebarBackgroundColor,
                border: ds.borderWidth > 0
                    ? BorderDirectional(
                        end: BorderSide(
                          color: effectiveStyle.sidebarBorderColor,
                          width: ds.borderWidth,
                        ),
                      )
                    : null,
              ),
              child: sidebar,
            ),
            Expanded(child: mainColumn),
          ],
        );
      }

      structuredBody = mainColumn;
    } else {
      structuredBody = effectiveContent;
    }

    return Scaffold(
      backgroundColor: backgroundColor ?? effectiveStyle.backgroundColor,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      appBar: useAppBar
          ? appBar
          : (!isScrollable && appBars != null && appBars!.isNotEmpty
                ? appBars!.first
                : null),
      body: structuredBody,
      bottomNavigationBar: _buildBottomStack(),
      bottomSheet: bottomSheet,
      floatingActionButton: floatingActionButton,
      drawer: drawer,
      endDrawer: endDrawer,
      onDrawerChanged: onDrawerChanged,
      onEndDrawerChanged: onEndDrawerChanged,
    );
  }

  Widget? _buildBottomStack() {
    if (fixedBottomBar == null && bottomNavigationBar == null) {
      return null;
    }

    final Widget stack = Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[?fixedBottomBar, ?bottomNavigationBar],
    );

    if (isBottomBarScrollable && controller != null) {
      return ListenableBuilder(
        listenable: controller!.appBarController,
        builder: (context, child) {
          final percent = controller!.getShrinkedPercent(0);
          return Align(
            heightFactor: (1.0 - percent).clamp(0.0, 1.0),
            alignment: Alignment.topCenter,
            child: Opacity(
              opacity: (1.0 - (percent * 1.5)).clamp(0.0, 1.0),
              child: child,
            ),
          );
        },
        child: stack,
      );
    }

    return stack;
  }
}

/// Controlador de rolagem especializado para cabeçalhos sincronizados dentro de [TrScaffold].
class TrScrollController extends fns.NestedScrollController {
  /// Controlador interno que gerencia as posições sincronizadas das barras superiores.
  final fa.AppBarController appBarController = fa.AppBarController();

  /// Retorna a fração de recolhimento (`0.0..1.0`) da barra superior no índice [index].
  double getShrinkedPercent(int index) {
    return appBarController.positionOf(index)?.shrinkedPercent ?? 0.0;
  }

  @override
  void dispose() {
    appBarController.dispose();
    super.dispose();
  }
}
