import 'package:trama_ui/src/components/layout/tr_admin_shell.dart';
import 'package:trama_ui/src/tokens/tr_breakpoints.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';
import 'package:flutter/material.dart';

/// Configuração do shell global.
class TrGlobalShellConfig {
  const TrGlobalShellConfig({
    this.sidebarExpandedWidth = 260,
    this.sidebarCollapsedWidth = 72,
    this.headerHeight = 64,
    this.mobileBreakpoint = 600,
    this.tabletBreakpoint = 900,
  });

  final double sidebarExpandedWidth;
  final double sidebarCollapsedWidth;
  final double headerHeight;
  final double mobileBreakpoint;
  final double tabletBreakpoint;
}

/// Singleton que gerencia o shell global usando Overlay.
/// Este widget persiste entre navegações porque é adicionado ao OverlayRoot.
class TrGlobalShellManager {
  TrGlobalShellManager._();
  static final TrGlobalShellManager instance = TrGlobalShellManager._();

  OverlayEntry? _overlayEntry;
  bool _isInitialized = false;

  /// Posição e dimensões do sidebar (para uso em páginas).
  TrAdminShellSidebarBuilderResult? get sidebarMetrics => _sidebarMetrics;
  TrAdminShellSidebarBuilderResult? _sidebarMetrics;

  /// Altura do header (para uso em páginas).
  double get headerHeight => _headerHeight;
  double _headerHeight = 64;

  /// Se o sidebar está colapsado.
  bool get isSidebarCollapsed => _isSidebarCollapsed;
  bool _isSidebarCollapsed = false;

  /// Callback para quando o sidebar muda de estado.
  VoidCallback? onSidebarToggle;

  /// Callback para quando um item do menu é selecionado.
  void Function(String menuId)? onMenuItemSelected;

  void show(
    BuildContext context, {
    required Widget sidebar,
    required Widget header,
    TrGlobalShellConfig config = const TrGlobalShellConfig(),
  }) {
    if (_isInitialized && _overlayEntry != null) {
      return;
    }

    final overlay = Overlay.maybeOf(context, rootOverlay: true);
    if (overlay == null) return;

    _headerHeight = config.headerHeight;
    _updateSidebarMetrics(config);

    _overlayEntry = OverlayEntry(
      builder: (context) => _DSGlobalShellOverlay(
        sidebar: sidebar,
        header: header,
        config: config,
        onToggle: () {
          _isSidebarCollapsed = !_isSidebarCollapsed;
          _updateSidebarMetrics(config);
          onSidebarToggle?.call();
          _overlayEntry?.markNeedsBuild();
        },
        onMenuItemSelected: onMenuItemSelected,
      ),
    );

    overlay.insert(_overlayEntry!);
    _isInitialized = true;
  }

  void _updateSidebarMetrics(TrGlobalShellConfig config) {
    _sidebarMetrics = TrAdminShellSidebarBuilderResult(
      width: _isSidebarCollapsed
          ? config.sidebarCollapsedWidth
          : config.sidebarExpandedWidth,
      isCollapsed: _isSidebarCollapsed,
    );
  }

  void hide() {
    _overlayEntry?.remove();
    _overlayEntry = null;
    _isInitialized = false;
    _sidebarMetrics = null;
  }

  void markDirty() {
    _overlayEntry?.markNeedsBuild();
  }

  bool get isShowing => _isInitialized && _overlayEntry != null;
}

class _DSGlobalShellOverlay extends StatefulWidget {
  const _DSGlobalShellOverlay({
    required this.sidebar,
    required this.header,
    required this.config,
    required this.onToggle,
    required this.onMenuItemSelected,
  });

  final Widget sidebar;
  final Widget header;
  final TrGlobalShellConfig config;
  final VoidCallback onToggle;
  final void Function(String menuId)? onMenuItemSelected;

  @override
  State<_DSGlobalShellOverlay> createState() => _DSGlobalShellOverlayState();
}

class _DSGlobalShellOverlayState extends State<_DSGlobalShellOverlay> {
  final bool _isSidebarCollapsed = false;

  @override
  void initState() {
    super.initState();
    TrGlobalShellManager.instance._isSidebarCollapsed = _isSidebarCollapsed;
  }

  double get _sidebarWidth => _isSidebarCollapsed
      ? widget.config.sidebarCollapsedWidth
      : widget.config.sidebarExpandedWidth;

  @override
  Widget build(BuildContext context) {
    final isLargeScreen =
        MediaQuery.of(context).size.width > widget.config.tabletBreakpoint;
    if (!isLargeScreen) {
      return const SizedBox.shrink();
    }

    return Stack(
      children: [
        // Sidebar fixo à esquerda
        Positioned(
          left: 0,
          top: 0,
          bottom: 0,
          child: SizedBox(
            width: _sidebarWidth,
            child: widget.sidebar,
          ),
        ),

        // Header fixo no topo
        Positioned(
          left: _sidebarWidth,
          top: 0,
          right: 0,
          child: SizedBox(
            height: widget.config.headerHeight,
            child: widget.header,
          ),
        ),
      ],
    );
  }
}

/// Widget helper para calcular a área de conteúdo disponível.
/// Use este widget para delimitar o conteúdo da página.
class TrShellContentBounds extends StatelessWidget {
  const TrShellContentBounds({
    required this.child,
    super.key,
    this.additionalPadding,
  });

  final Widget child;
  final EdgeInsetsGeometry? additionalPadding;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < TrBreakpoints.mobile;

    if (isMobile) {
      return _buildMobileLayout(ds, context);
    }

    return _buildDesktopLayout(ds, context);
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

  Widget _buildDesktopLayout(TrTheme ds, BuildContext context) {
    final metrics = TrGlobalShellManager.instance.sidebarMetrics;
    final headerHeight = TrGlobalShellManager.instance.headerHeight;

    final leftPadding = metrics?.width ?? 260.0;

    return Padding(
      padding: EdgeInsets.only(
        left: leftPadding,
        top: headerHeight,
        right: ds.spacing.md,
        bottom: ds.spacing.md,
      ).add(additionalPadding ?? EdgeInsets.zero),
      child: child,
    );
  }
}

/// Widget que envolve o conteúdo e permite overlays (snackbars, banners)
/// que ficam dentro dos limites do shell.
class TrShellOverlayWrapper extends StatelessWidget {
  const TrShellOverlayWrapper({
    required this.content,
    super.key,
    this.topOverlay,
    this.bottomOverlay,
  });

  final Widget content;
  final Widget? topOverlay;
  final Widget? bottomOverlay;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Conteúdo principal
        Positioned.fill(child: content),

        // Overlay no topo
        if (topOverlay != null)
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            child: topOverlay!,
          ),

        // Overlay na base
        if (bottomOverlay != null)
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: bottomOverlay!,
          ),
      ],
    );
  }
}
