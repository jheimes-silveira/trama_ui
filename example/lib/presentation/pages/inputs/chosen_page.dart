import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:go_router/go_router.dart';
import '../../../../app_router.dart';

import 'chosen/chosen_overview.dart';
import 'chosen/chosen_single_select.dart';
import 'chosen/chosen_multiple_select.dart';
import 'chosen/chosen_groups.dart';
import 'chosen/chosen_code.dart';
import 'chosen/chosen_accessibility.dart';

/// Página de documentação do componente TrChosen com navegação por abas.
///
/// Esta página apresenta a documentação completa do componente TrChosen,
/// organizada em abas para facilitar a navegação e consulta.
///
/// ## URLs de Referência
/// - Visão Geral: ds/components/chosen?tab=overview
/// - Single Select: ds/components/chosen?tab=single
/// - Multiple Select: ds/components/chosen?tab=multiple
/// - Grupos: ds/components/chosen?tab=groups
/// - Código: ds/components/chosen?tab=code
/// - Acessibilidade: ds/components/chosen?tab=accessibility
class ChosenPage extends StatefulWidget {
  const ChosenPage({super.key});

  @override
  State<ChosenPage> createState() => _ChosenPageState();
}

class _ChosenPageState extends State<ChosenPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedTabIndex = 0;

  final List<_ChosenTab> _tabs = [
    _ChosenTab(id: 'overview', label: 'Visão Geral', icon: TrIcons.visibility),
    _ChosenTab(id: 'single', label: 'Single Select', icon: TrIcons.checkCircle),
    _ChosenTab(
      id: 'multiple',
      label: 'Multiple Select',
      icon: TrIcons.checkCircle,
    ),
    _ChosenTab(id: 'groups', label: 'Grupos', icon: TrIcons.folder),
    _ChosenTab(id: 'code', label: 'Código', icon: TrIcons.fileText),
    _ChosenTab(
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
    context.go('/${AppRoutes.chosen}?tab=${currentTab.id}');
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
                ChosenOverviewPage(),
                ChosenSingleSelectPage(),
                ChosenMultipleSelectPage(),
                ChosenGroupsPage(),
                ChosenCodePage(),
                ChosenAccessibilityPage(),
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

class _ChosenTab {
  final String id;
  final String label;
  final TrIconData icon;

  const _ChosenTab({required this.id, required this.label, required this.icon});
}
