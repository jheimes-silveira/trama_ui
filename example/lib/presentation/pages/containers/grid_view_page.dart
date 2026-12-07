import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:go_router/go_router.dart';
import '../../../../app_router.dart';

import 'grid_view/grid_view_overview.dart';
import 'grid_view/grid_view_variations.dart';
import 'grid_view/grid_view_code.dart';
import 'grid_view/grid_view_accessibility.dart';

/// Documentation page for the TrGridView component with tabbed navigation.
///
/// ## URLs de Referência
/// - Overview: /grid-view?tab=overview
/// - Variations: /grid-view?tab=variations
/// - Code: /grid-view?tab=code
/// - Accessibility: /grid-view?tab=accessibility
class GridViewPage extends StatefulWidget {
  const GridViewPage({super.key});

  @override
  State<GridViewPage> createState() => _GridViewPageState();
}

class _GridViewPageState extends State<GridViewPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedTabIndex = 0;

  final List<_GridViewTab> _tabs = [
    _GridViewTab(id: 'overview', label: 'Visão Geral', icon: TrIcons.visibility),
    _GridViewTab(id: 'variations', label: 'Variações', icon: TrIcons.gridFour),
    _GridViewTab(id: 'code', label: 'Código', icon: TrIcons.fileText),
    _GridViewTab(
      id: 'accessibility',
      label: 'Acessibilidade',
      icon: TrIcons.accessibility,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);
    _tabController.addListener(_onTabChanged);
    _parseInitialTab();
  }

  void _parseInitialTab() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final uri = GoRouterState.of(context).uri;
      final tabParam = uri.queryParameters['tab'];
      if (tabParam != null) {
        final index = _tabs.indexWhere((t) => t.id == tabParam);
        if (index != -1 && index != _selectedTabIndex) {
          setState(() {
            _selectedTabIndex = index;
            _tabController.animateTo(index);
          });
        }
      }
    });
  }

  void _onTabChanged() {
    if (_tabController.indexIsChanging) return;
    final newIndex = _tabController.index;
    if (newIndex != _selectedTabIndex) {
      setState(() {
        _selectedTabIndex = newIndex;
      });
      _updateUrl();
    }
  }

  void _updateUrl() {
    final currentTab = _tabs[_selectedTabIndex];
    context.go('/${AppRoutes.gridView}?tab=${currentTab.id}');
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
        children: [
          _buildTabBar(ds),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              physics: const NeverScrollableScrollPhysics(),
              children: const [
                GridViewOverviewPage(),
                GridViewVariationsPage(),
                GridViewCodePage(),
                GridViewAccessibilityPage(),
              ],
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
        tabs: _tabs.asMap().entries.map((entry) {
          final index = entry.key;
          final tab = entry.value;
          final isSelected = index == _selectedTabIndex;

          return Tab(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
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

class _GridViewTab {
  final String id;
  final String label;
  final TrIconData icon;

  const _GridViewTab({
    required this.id,
    required this.label,
    required this.icon,
  });
}
