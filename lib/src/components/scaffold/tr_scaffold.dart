import 'package:material_ui/material_ui.dart';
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
      effectiveContent = TrScrollableAppBarHost(
        appBars: appBars!,
        controller: controller,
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

/// Controlador interno que gerencia as frações de recolhimento das barras superiores.
class TrAppBarController extends ChangeNotifier {
  final Map<int, double> _shrinkedPercents = <int, double>{};

  /// Retorna a fração de recolhimento (`0.0..1.0`) da barra superior no índice [index].
  double shrinkedPercentOf(int index) => _shrinkedPercents[index] ?? 0.0;

  /// Atualiza a fração de recolhimento (`0.0..1.0`) da barra superior no índice [index].
  void setShrinkedPercent(int index, double percent) {
    final clamped = percent.clamp(0.0, 1.0);
    if (_shrinkedPercents[index] == clamped) return;
    _shrinkedPercents[index] = clamped;
    notifyListeners();
  }
}

/// Controlador de rolagem especializado para cabeçalhos sincronizados dentro de [TrScaffold].
class TrScrollController extends ScrollController {
  /// Controlador interno que gerencia as posições sincronizadas das barras superiores.
  final TrAppBarController appBarController = TrAppBarController();

  /// Retorna a fração de recolhimento (`0.0..1.0`) da barra superior no índice [index].
  double getShrinkedPercent(int index) {
    return appBarController.shrinkedPercentOf(index);
  }

  @override
  void dispose() {
    appBarController.dispose();
    super.dispose();
  }
}

/// Host nativo e leve que sincroniza uma lista de [TrAppBar] com a rolagem do [child].
class TrScrollableAppBarHost extends StatefulWidget {
  const TrScrollableAppBarHost({
    required this.appBars,
    required this.child,
    super.key,
    this.controller,
  });

  final List<TrAppBar> appBars;
  final Widget child;
  final TrScrollController? controller;

  @override
  State<TrScrollableAppBarHost> createState() => _TrScrollableAppBarHostState();
}

class _TrScrollableAppBarHostState extends State<TrScrollableAppBarHost> {
  late List<double> _shrinkPercents;

  @override
  void initState() {
    super.initState();
    _shrinkPercents = List<double>.filled(widget.appBars.length, 0.0);
  }

  @override
  void didUpdateWidget(TrScrollableAppBarHost oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.appBars.length != widget.appBars.length) {
      _shrinkPercents = List<double>.filled(widget.appBars.length, 0.0);
    }
  }

  bool _handleScrollNotification(ScrollNotification notification) {
    if (notification.metrics.axis != Axis.vertical) return false;
    if (notification is! ScrollUpdateNotification) return false;

    final delta = notification.scrollDelta ?? 0.0;
    if (delta == 0.0) return false;

    var changed = false;
    for (var i = 0; i < widget.appBars.length; i++) {
      final appBar = widget.appBars[i];
      if (appBar.behavior == TrAppBarBehavior.pinned) continue;

      final barHeight = appBar.preferredSize.height;
      if (barHeight <= 0) continue;

      final double next;
      if (appBar.behavior == TrAppBarBehavior.floating) {
        next = (_shrinkPercents[i] + delta / barHeight).clamp(0.0, 1.0);
      } else {
        next = (notification.metrics.pixels / barHeight).clamp(0.0, 1.0);
      }

      if ((next - _shrinkPercents[i]).abs() > 0.001) {
        _shrinkPercents[i] = next;
        widget.controller?.appBarController.setShrinkedPercent(i, next);
        changed = true;
      }
    }

    if (changed && mounted) {
      setState(() {});
    }

    return false;
  }

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollNotification>(
      onNotification: _handleScrollNotification,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < widget.appBars.length; i++)
            ClipRect(
              child: Align(
                alignment: Alignment.bottomCenter,
                heightFactor: (1.0 - _shrinkPercents[i]).clamp(0.0, 1.0),
                child: widget.appBars[i],
              ),
            ),
          Expanded(child: widget.child),
        ],
      ),
    );
  }
}
