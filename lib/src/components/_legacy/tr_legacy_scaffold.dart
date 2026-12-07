import 'package:flutter/material.dart';
import 'package:flutter_appbar/flutter_appbar.dart' as fa;
import 'package:trama_ui/src/components/scaffold/scaffold.dart';
import 'package:trama_ui/src/components/tr_app_bar.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Implementação legada do scaffold de tela preservada para compatibilidade
/// retroativa durante a transição do catálogo da Trama UI.
@Deprecated('Use TrScaffold instead. Will be removed in a future major version.')
class TrLegacyScaffold extends StatelessWidget {
  /// Cria um [TrLegacyScaffold].
  const TrLegacyScaffold({
    required this.body,
    super.key,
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
  });

  /// Conteúdo principal da tela.
  final Widget body;

  /// Lista de [TrAppBar] sincronizada com a rolagem (ignorada quando [appBar] é fornecido).
  final List<TrAppBar>? appBars;

  /// AppBar padrão do Flutter ([PreferredSizeWidget]) que sobrescreve [appBars].
  final PreferredSizeWidget? appBar;

  /// Barra de navegação inferior padrão.
  final Widget? bottomNavigationBar;

  /// Barra de ações fixa exibida acima de [bottomNavigationBar].
  final TrFixedBottomBar? fixedBottomBar;

  /// Indica se [appBars] sincronizam com a rolagem do corpo.
  final bool isScrollable;

  /// Widget opcional de bottom sheet.
  final Widget? bottomSheet;

  /// Botão de ação flutuante opcional.
  final Widget? floatingActionButton;

  /// Sobrescrita opcional da cor de fundo.
  final Color? backgroundColor;

  /// Indica se deve redimensionar quando o teclado virtual aparecer.
  final bool? resizeToAvoidBottomInset;

  /// Controlador de rolagem opcional sincronizado com [appBars].
  final TrScrollController? controller;

  /// Indica se as barras inferiores são ocultadas/exibidas durante a rolagem.
  final bool isBottomBarScrollable;

  /// Drawer opcional à esquerda/início.
  final Widget? drawer;

  /// Drawer opcional à direita/fim.
  final Widget? endDrawer;

  /// Callback invocado quando o estado de [drawer] muda.
  final DrawerCallback? onDrawerChanged;

  /// Callback invocado quando o estado de [endDrawer] muda.
  final DrawerCallback? onEndDrawerChanged;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    var effectiveBody = body;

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

      effectiveBody = fa.AppBarConnection(
        appBars: faAppBars,
        controller: controller?.appBarController,
        scrollController: controller,
        child: body,
      );
    }

    return Scaffold(
      backgroundColor: backgroundColor ?? ds.colors.background,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      appBar: useAppBar
          ? appBar
          : (!isScrollable && appBars != null && appBars!.isNotEmpty
                ? appBars!.first
                : null),
      body: effectiveBody,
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
    if (fixedBottomBar == null && bottomNavigationBar == null) return null;

    final Widget child = Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        ?fixedBottomBar,
        ?bottomNavigationBar,
      ],
    );

    if (isBottomBarScrollable && controller != null) {
      return ListenableBuilder(
        listenable: controller!.appBarController,
        builder: (context, child) {
          final percent = controller!.getShrinkedPercent(0);
          return Align(
            heightFactor: 1.0 - percent,
            alignment: Alignment.topCenter,
            child: Opacity(
              opacity: (1.0 - (percent * 1.5)).clamp(0.0, 1.0),
              child: child,
            ),
          );
        },
        child: child,
      );
    }

    return child;
  }
}
