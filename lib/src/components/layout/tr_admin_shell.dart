import 'package:trama_ui/src/components/layout/tr_overlay_notification_manager.dart';
import 'package:trama_ui/src/tokens/tr_breakpoints.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';
import 'package:flutter/material.dart';

/// Configuração de dimensões do AdminShell.
class TrAdminShellConfig {
  const TrAdminShellConfig({
    this.sidebarExpandedWidth = 260,
    this.sidebarCollapsedWidth = 72,
    this.headerHeight = 64,
    this.mobileBreakpoint = TrBreakpoints.mobile,
    this.tabletBreakpoint = TrBreakpoints.tablet,
  });

  /// Largura do sidebar expandido.
  final double sidebarExpandedWidth;

  /// Largura do sidebar colapsado.
  final double sidebarCollapsedWidth;

  /// Altura do header.
  final double headerHeight;

  /// Breakpoint para mobile.
  final double mobileBreakpoint;

  /// Breakpoint para tablet.
  final double tabletBreakpoint;

  /// Cria uma cópia com valores customizados.
  TrAdminShellConfig copyWith({
    double? sidebarExpandedWidth,
    double? sidebarCollapsedWidth,
    double? headerHeight,
    double? mobileBreakpoint,
    double? tabletBreakpoint,
  }) {
    return TrAdminShellConfig(
      sidebarExpandedWidth: sidebarExpandedWidth ?? this.sidebarExpandedWidth,
      sidebarCollapsedWidth:
          sidebarCollapsedWidth ?? this.sidebarCollapsedWidth,
      headerHeight: headerHeight ?? this.headerHeight,
      mobileBreakpoint: mobileBreakpoint ?? this.mobileBreakpoint,
      tabletBreakpoint: tabletBreakpoint ?? this.tabletBreakpoint,
    );
  }
}

/// Callback para quando o estado de collapse do sidebar muda.
typedef TrAdminShellSidebarCallback = void Function({
  required bool isCollapsed,
});

/// Callback para quando um item do menu é selecionado.
typedef TrAdminShellMenuCallback = void Function({
  required String menuId,
});

/// Item de menu para o sidebar.
class TrAdminShellMenuItem {
  const TrAdminShellMenuItem({
    required this.id,
    required this.label,
    this.icon,
    this.badge,
    this.children,
  });

  /// Identificador único do item.
  final String id;

  /// Label exibido no menu.
  final String label;

  /// Ícone opcional (pode ser IconData ou TrIconData).
  final dynamic icon;

  /// Badge opcional (ex: contador de notificações).
  final String? badge;

  /// Itens filhos (para submenus).
  final List<TrAdminShellMenuItem>? children;
}

/// Seção de menu (grupo de itens).
class TrAdminShellMenuSection {
  const TrAdminShellMenuSection({required this.label});

  final String label;
}

/// Espaçador visual no menu.
class TrAdminShellMenuSpacer {
  const TrAdminShellMenuSpacer();
}

/// Entrada do menu (pode ser item, seção ou espaçador).
typedef TrAdminShellMenuEntry = dynamic;

/// Resultado do build do sidebar.
class TrAdminShellSidebarBuilderResult {
  const TrAdminShellSidebarBuilderResult({
    required this.width,
    required this.isCollapsed,
  });

  final double width;
  final bool isCollapsed;
}

/// Widget base estrutural para painéis administrativos.
///
/// Este widget resolve o problema de sobreposição de conteúdo ao fornecer:
/// - Layout baseado em Row/Column com limites claros de viewport
/// - Sidebar fixo à esquerda com suporte a collapse
/// - Header fixo no topo
/// - Área de conteúdo central delimitada que não vaza
/// - Área segura para notificações/overlays
///
/// Uso básico:
/// ```dart
/// AdminShell(
///   sidebarBuilder: (context, result) => MySidebar(
///     isCollapsed: result.isCollapsed,
///     width: result.width,
///   ),
///   headerBuilder: (context) => MyHeader(),
///   content: MyPageContent(),
/// )
/// ```
class TrAdminShell extends StatefulWidget {
  const TrAdminShell({
    required this.content,
    required this.sidebarBuilder,
    required this.headerBuilder,
    super.key,
    this.config = const TrAdminShellConfig(),
    this.isSidebarCollapsed = false,
    this.onSidebarToggle,
    this.onMenuItemSelected,
    this.floatingNotifications,
  });

  /// Conteúdo da página ativa.
  final Widget content;

  /// Builder para o sidebar. Recebe o contexto e informações de dimensões.
  final Widget Function(
    BuildContext context,
    TrAdminShellSidebarBuilderResult result,
  )
  sidebarBuilder;

  /// Builder para o header. Recebe apenas o contexto.
  final Widget Function(BuildContext context) headerBuilder;

  /// Configuração de dimensões do shell.
  final TrAdminShellConfig config;

  /// Se o sidebar está colapsado.
  final bool isSidebarCollapsed;

  /// Callback quando o sidebar é expandido/colapsado.
  final TrAdminShellSidebarCallback? onSidebarToggle;

  /// Callback quando um item do menu é selecionado.
  final TrAdminShellMenuCallback? onMenuItemSelected;

  /// Widgets de notificação flutuantes (snackbars, banners, etc).
  /// Estes são renderizados acima do conteúdo mas dentro dos limites do shell.
  final Widget? floatingNotifications;

  @override
  State<TrAdminShell> createState() => TrAdminShellState();
}

class TrAdminShellState extends State<TrAdminShell> {
  late bool _isCollapsed;

  @override
  void initState() {
    super.initState();
    _isCollapsed = widget.isSidebarCollapsed;
  }

  @override
  void didUpdateWidget(TrAdminShell oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isSidebarCollapsed != widget.isSidebarCollapsed) {
      _isCollapsed = widget.isSidebarCollapsed;
    }
  }

  double get _sidebarWidth => _isCollapsed
      ? widget.config.sidebarCollapsedWidth
      : widget.config.sidebarExpandedWidth;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < widget.config.mobileBreakpoint;
    final isTablet =
        screenWidth >= widget.config.mobileBreakpoint &&
        screenWidth < widget.config.tabletBreakpoint;

    if (isMobile) {
      return _buildMobileLayout(ds);
    }

    return _buildDesktopLayout(ds, isTablet);
  }

  Widget _buildMobileLayout(TrTheme ds) {
    return Scaffold(
      backgroundColor: ds.colors.background,
      appBar: AppBar(
        backgroundColor: ds.colors.surface,
        elevation: 0,
        title: widget.headerBuilder(context),
        automaticallyImplyLeading: false,
      ),
      drawer: Drawer(
        child: widget.sidebarBuilder(
          context,
          const TrAdminShellSidebarBuilderResult(
            width: double.infinity,
            isCollapsed: false,
          ),
        ),
      ),
      body: _buildContentArea(ds),
    );
  }

  Widget _buildDesktopLayout(TrTheme ds, bool isTablet) {
    return Material(
      color: ds.colors.background,
      child: Row(
        children: [
          // Sidebar fixo à esquerda
          SizedBox(
            width: _sidebarWidth,
            child: widget.sidebarBuilder(
              context,
              TrAdminShellSidebarBuilderResult(
                width: _sidebarWidth,
                isCollapsed: _isCollapsed,
              ),
            ),
          ),
          // Área principal (header + conteúdo)
          Expanded(
            child: Column(
              children: [
                // Header fixo no topo
                SizedBox(
                  height: widget.config.headerHeight,
                  child: widget.headerBuilder(context),
                ),
                // Conteúdo delimitado
                Expanded(
                  child: _buildContentArea(ds),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContentArea(TrTheme ds) {
    return TrOverlayNotificationManager(
      child: ColoredBox(
        color: ds.colors.background,
        child: Stack(
          children: [
            // Conteúdo principal
            Positioned.fill(
              child: widget.content,
            ),
            // Notificações flutuantes (dentro dos limites do shell)
            if (widget.floatingNotifications != null)
              Positioned.fill(
                child: IgnorePointer(
                  child: widget.floatingNotifications,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Widget utilitário para calcular a posição do conteúdo
/// quando usado fora do AdminShell (ex: em overlays).
class TrAdminShellContentInsets {
  const TrAdminShellContentInsets({
    required this.left,
    required this.top,
    required this.right,
    required this.bottom,
  });

  /// Calcula os insets baseado na configuração do shell e estado.
  factory TrAdminShellContentInsets.fromConfig(
    TrAdminShellConfig config, {
    required bool isSidebarCollapsed,
  }) {
    return TrAdminShellContentInsets(
      left: isSidebarCollapsed
          ? config.sidebarCollapsedWidth
          : config.sidebarExpandedWidth,
      top: config.headerHeight,
      right: 0,
      bottom: 0,
    );
  }

  final double left;
  final double top;
  final double right;
  final double bottom;

  /// Retorna um EdgeInsets para uso em Padding/Margin.
  EdgeInsets toEdgeInsets() {
    return EdgeInsets.only(
      left: left,
      top: top,
      right: right,
      bottom: bottom,
    );
  }
}

/// Mixin para widgets que precisam manter sincronia com o AdminShell.
mixin TrAdminShellSyncMixin<T extends StatefulWidget> on State<T> {
  /// Store/state que gerencia o estado do sidebar.
  TrAdminShellSyncState? get adminShellSyncState;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncWithAdminShell();
  }

  void _syncWithAdminShell() {
    // Método para sobrescrever no widget concreto
  }
}

/// Estado de sincronização do AdminShell.
class TrAdminShellSyncState {
  TrAdminShellSyncState({
    this.isSidebarCollapsed = false,
    this.currentMenuId = 'Dashboard',
  });

  bool isSidebarCollapsed;
  String currentMenuId;
}
