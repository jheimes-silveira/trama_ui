import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:trama_ui/trama_ui.dart';

/// Represents a single tab entry inside [ComponentDocTabsScaffold].
@immutable
final class ComponentDocTab {
  /// Creates a [ComponentDocTab].
  const ComponentDocTab({
    required this.id,
    required this.label,
    required this.icon,
    required this.child,
  });

  /// Stable query parameter identifier synchronized with `?tab=<id>`.
  final String id;

  /// Visible label shown in the tab bar.
  final String label;

  /// Leading icon shown next to [label] in the tab bar.
  final TrIconData icon;

  /// Tab page content rendered inside [TabBarView].
  final Widget child;
}

/// Reusable tabbed documentation scaffold synchronized with `GoRouter` `?tab=`
/// query parameters and styled with [TrTheme].
///
/// Falls back deterministically to tab index `0` whenever `?tab=` is missing,
/// empty, or unknown.
class ComponentDocTabsScaffold extends StatefulWidget {
  /// Creates a [ComponentDocTabsScaffold].
  const ComponentDocTabsScaffold({
    super.key,
    required this.routePath,
    required this.tabs,
    this.initialTabId,
  }) : assert(
         tabs.length > 0,
         'ComponentDocTabsScaffold requires at least 1 tab',
       );

  /// Route path used when synchronizing URL query parameters (e.g.
  /// `'foundation/collapsible'`).
  final String routePath;

  /// Ordered list of tabs rendered by this documentation page.
  final List<ComponentDocTab> tabs;

  /// Optional explicit initial tab ID override (useful in standalone tests
  /// without a [GoRouter] ancestor).
  final String? initialTabId;

  @override
  State<ComponentDocTabsScaffold> createState() =>
      _ComponentDocTabsScaffoldState();
}

class _ComponentDocTabsScaffoldState extends State<ComponentDocTabsScaffold>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedTabIndex = 0;
  bool _isSyncingFromRoute = false;
  bool _hasSyncedRouteOnce = false;
  String? _lastSyncedRouteTab;

  @override
  void initState() {
    super.initState();
    _selectedTabIndex = _resolveTabIndex(widget.initialTabId);
    _tabController = TabController(
      length: widget.tabs.length,
      initialIndex: _selectedTabIndex,
      vsync: this,
    );
    _tabController.addListener(_onTabChanged);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final router = GoRouter.maybeOf(context);
    if (router == null) {
      return;
    }

    final tabParam = _readRouteTabParam(context, router);
    if (_hasSyncedRouteOnce && tabParam == _lastSyncedRouteTab) {
      return;
    }

    final isInitialSync = !_hasSyncedRouteOnce;
    _hasSyncedRouteOnce = true;
    _lastSyncedRouteTab = tabParam;

    // Preserve initialTabId on first mount when the URL has no ?tab= query.
    if (isInitialSync && tabParam == null) {
      return;
    }

    final resolvedIndex = _resolveTabIndex(tabParam);
    if (resolvedIndex != _selectedTabIndex) {
      _syncIndexWithoutNavigation(resolvedIndex);
    }
  }

  @override
  void didUpdateWidget(covariant ComponentDocTabsScaffold oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.tabs.length != oldWidget.tabs.length) {
      _tabController.removeListener(_onTabChanged);
      _tabController.dispose();
      final targetTabId = _lastSyncedRouteTab ?? widget.initialTabId;
      _selectedTabIndex = _resolveTabIndex(targetTabId)
          .clamp(0, widget.tabs.length - 1);
      _tabController = TabController(
        length: widget.tabs.length,
        initialIndex: _selectedTabIndex,
        vsync: this,
      );
      _tabController.addListener(_onTabChanged);
    } else if (widget.initialTabId != oldWidget.initialTabId) {
      final resolvedIndex = _resolveTabIndex(widget.initialTabId);
      if (resolvedIndex != _selectedTabIndex) {
        _syncIndexWithoutNavigation(resolvedIndex);
      }
    }
  }

  String? _readRouteTabParam(BuildContext context, GoRouter router) {
    try {
      return GoRouterState.of(context).uri.queryParameters['tab'];
    } on GoError {
      return router.routeInformationProvider.value.uri.queryParameters['tab'];
    }
  }

  int _resolveTabIndex(String? tabId) {
    if (tabId == null || tabId.isEmpty) {
      return 0;
    }
    final index = widget.tabs.indexWhere((tab) => tab.id == tabId);
    return index >= 0 ? index : 0;
  }

  void _syncIndexWithoutNavigation(int index) {
    _isSyncingFromRoute = true;
    _selectedTabIndex = index;
    _tabController.index = index;
    _isSyncingFromRoute = false;
  }

  void _onTabChanged() {
    if (_isSyncingFromRoute || _tabController.indexIsChanging) {
      return;
    }
    final newIndex = _tabController.index;
    if (newIndex != _selectedTabIndex) {
      setState(() {
        _selectedTabIndex = newIndex;
      });
      _updateUrl();
    }
  }

  void _updateUrl() {
    final router = GoRouter.maybeOf(context);
    if (router == null) {
      return;
    }
    final currentTab = widget.tabs[_selectedTabIndex];
    _hasSyncedRouteOnce = true;
    _lastSyncedRouteTab = currentTab.id;
    final normalizedRoute = widget.routePath.startsWith('/')
        ? widget.routePath.substring(1)
        : widget.routePath;
    context.go('/$normalizedRoute?tab=${currentTab.id}');
  }

  @override
  void dispose() {
    _tabController.removeListener(_onTabChanged);
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return TrScaffold(
      body: Column(
        children: <Widget>[
          _buildTabBar(ds),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              physics: const NeverScrollableScrollPhysics(),
              children: widget.tabs.map((tab) => tab.child).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar(TrTheme ds) {
    return Container(
      decoration: BoxDecoration(
        color: ds.colors.surface,
        border: Border(bottom: BorderSide(color: ds.colors.outlineVariant)),
      ),
      child: TabBar(
        controller: _tabController,
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: Colors.transparent,
        tabs: widget.tabs.asMap().entries.map((entry) {
          final index = entry.key;
          final tab = entry.value;
          final isSelected = index == _selectedTabIndex;

          return Tab(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                TrIcon(
                  tab.icon,
                  size: 18,
                  color: isSelected
                      ? ds.colors.primary
                      : ds.colors.onSurfaceVariant,
                ),
                SizedBox(width: ds.spacing.xs),
                Text(tab.label),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
