import 'package:trama_ui/src/tokens/tr_breakpoints.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';
import 'package:flutter/material.dart';

/// Widget que delimita a área de conteúdo para não vazar
/// sob o header ou sidebar do AdminShell.
///
/// Use este widget para envolver o conteúdo de cada página
/// quando a página é renderizada dentro de um contexto que já
/// tem sidebar/header (ex: via Overlay).
///
/// Exemplo de uso:
/// ```dart
/// class MyPage extends StatelessWidget {
///   @override
///   Widget build(BuildContext context) {
///     return TrContentSafeArea(
///       child: MyPageContent(),
///     );
///   }
/// }
/// ```
class TrContentSafeArea extends StatelessWidget {
  const TrContentSafeArea({
    required this.child,
    super.key,
    this.respectSidebar = true,
    this.respectHeader = true,
    this.sidebarWidth,
    this.headerHeight = 64,
    this.additionalPadding,
  });

  /// Conteúdo a ser delimitado.
  final Widget child;

  /// Se deve respeitar o espaço do sidebar.
  final bool respectSidebar;

  /// Se deve respeitar o espaço do header.
  final bool respectHeader;

  /// Largura do sidebar (se respectSidebar for true).
  /// Se null, assume 260px expandido ou 72px colapsado.
  final double? sidebarWidth;

  /// Altura do header (se respectHeader for true).
  final double headerHeight;

  /// Padding adicional ao redor do conteúdo.
  final EdgeInsetsGeometry? additionalPadding;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < TrBreakpoints.mobile;

    // Em mobile, não há sidebar nem header fixo no mesmo lugar
    if (isMobile) {
      return _buildMobileLayout(ds, context);
    }

    return _buildDesktopLayout(ds, screenWidth);
  }

  Widget _buildMobileLayout(TrTheme ds, BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top,
        left: ds.spacing.md,
        right: ds.spacing.md,
        bottom: ds.spacing.md,
      ).add(additionalPadding ?? EdgeInsets.zero),
      child: child,
    );
  }

  Widget _buildDesktopLayout(TrTheme ds, double screenWidth) {
    final effectiveSidebarWidth = sidebarWidth ?? 260.0;

    return Padding(
      padding: EdgeInsets.only(
        left: respectSidebar ? effectiveSidebarWidth : 0,
        top: respectHeader ? headerHeight : 0,
        right: ds.spacing.md,
        bottom: ds.spacing.md,
      ).add(additionalPadding ?? EdgeInsets.zero),
      child: child,
    );
  }
}

/// Widget que calcula automaticamente os insets baseado
/// no estado do sidebar (colapsado/expandido).
class TrAutoContentSafeArea extends StatefulWidget {
  const TrAutoContentSafeArea({
    required this.child,
    super.key,
    this.expandedWidth = 260,
    this.collapsedWidth = 72,
    this.headerHeight = 64,
    this.additionalPadding,
  });

  final Widget child;
  final double expandedWidth;
  final double collapsedWidth;
  final double headerHeight;
  final EdgeInsetsGeometry? additionalPadding;

  @override
  State<TrAutoContentSafeArea> createState() => _DSAutoContentSafeAreaState();
}

class _DSAutoContentSafeAreaState extends State<TrAutoContentSafeArea> {
  bool _isSidebarCollapsed = false;

  void setSidebarCollapsed({required bool collapsed}) {
    if (_isSidebarCollapsed != collapsed) {
      setState(() {
        _isSidebarCollapsed = collapsed;
      });
    }
  }

  double get _currentSidebarWidth =>
      _isSidebarCollapsed ? widget.collapsedWidth : widget.expandedWidth;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < TrBreakpoints.mobile;

    if (isMobile) {
      return _buildMobileLayout(ds);
    }

    return _buildDesktopLayout(ds);
  }

  Widget _buildMobileLayout(TrTheme ds) {
    return Padding(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top,
        left: ds.spacing.md,
        right: ds.spacing.md,
        bottom: ds.spacing.md,
      ).add(widget.additionalPadding ?? EdgeInsets.zero),
      child: widget.child,
    );
  }

  Widget _buildDesktopLayout(TrTheme ds) {
    return Padding(
      padding: EdgeInsets.only(
        left: _currentSidebarWidth,
        top: widget.headerHeight,
        right: ds.spacing.md,
        bottom: ds.spacing.md,
      ).add(widget.additionalPadding ?? EdgeInsets.zero),
      child: widget.child,
    );
  }
}

/// Widget que envolve o conteúdo em um Stack para que
/// toolbars e overlays apareçam sobre o conteúdo mas
/// dentro dos limites seguros do shell.
class TrSafeOverlayStack extends StatelessWidget {
  const TrSafeOverlayStack({
    required this.content,
    super.key,
    this.topOverlay,
    this.bottomOverlay,
    this.leftOverlay,
    this.rightOverlay,
  });

  /// Conteúdo principal.
  final Widget content;

  /// Overlay no topo (ex: barra de busca).
  final Widget? topOverlay;

  /// Overlay na parte inferior (ex: FAB ou toolbar).
  final Widget? bottomOverlay;

  /// Overlay à esquerda.
  final Widget? leftOverlay;

  /// Overlay à direita.
  final Widget? rightOverlay;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Conteúdo principal
        Positioned.fill(child: content),

        // Overlays posicionados
        if (topOverlay != null)
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            child: topOverlay!,
          ),

        if (bottomOverlay != null)
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: bottomOverlay!,
          ),

        if (leftOverlay != null)
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            child: leftOverlay!,
          ),

        if (rightOverlay != null)
          Positioned(
            right: 0,
            top: 0,
            bottom: 0,
            child: rightOverlay!,
          ),
      ],
    );
  }
}
