import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:go_router/go_router.dart';
import '../../../../app_router.dart';

import 'card/card_overview.dart';
import 'card/card_code.dart';
import 'card/card_accessibility.dart';
import 'card/card_variations.dart';

/// Documentation page for the TrCard component with tabbed navigation.
///
/// ## URLs de Referência
/// - Overview: /card?tab=overview
/// - Variations: /card?tab=variations
/// - Code: /card?tab=code
/// - Accessibility: /card?tab=accessibility
class CardPage extends StatefulWidget {
  const CardPage({super.key});

  @override
  State<CardPage> createState() => _CardPageState();
}

class _CardPageState extends State<CardPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedTabIndex = 0;

  final List<_CardTab> _tabs = [
    _CardTab(id: 'overview', label: 'Visão Geral', icon: TrIcons.visibility),
    _CardTab(id: 'variations', label: 'Variações', icon: TrIcons.gridFour),
    _CardTab(id: 'code', label: 'Código', icon: TrIcons.fileText),
    _CardTab(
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
    context.go('/${AppRoutes.card}?tab=${currentTab.id}');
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
                CardOverviewPage(),
                CardVariationsPage(),
                CardCodePage(),
                CardAccessibilityPage(),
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

class _CardTab {
  final String id;
  final String label;
  final TrIconData icon;

  const _CardTab({required this.id, required this.label, required this.icon});
}
