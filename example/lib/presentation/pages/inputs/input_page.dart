import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:go_router/go_router.dart';
import '../../../../app_router.dart';

import 'input/input_visao_geral.dart';
import 'input/input_codigo.dart';
import 'input/input_acessibilidade.dart';
import 'input/input_text_field.dart';
import 'input/input_mascaras.dart';

/// Página de documentação do componente Input com navegação por abas.
///
/// Esta página apresenta a documentação completa do componente TrTextField,
/// organizada em abas para facilitar a navegação e consulta.
///
/// ## URLs de Referência
/// - Visão Geral: ds/components/input?tab=visao-geral
/// - Código: ds/components/input?tab=codigos
/// - Acessibilidade: ds/components/input?tab=acessibilidade
class InputPage extends StatefulWidget {
  const InputPage({super.key});

  @override
  State<InputPage> createState() => _InputPageState();
}

class _InputPageState extends State<InputPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedTabIndex = 0;

  final List<_InputTab> _tabs = [
    _InputTab(
      id: 'visao-geral',
      label: 'Visão Geral',
      icon: TrIcons.visibility,
    ),
    _InputTab(id: 'text-field', label: 'TextField', icon: TrIcons.fileText),
    _InputTab(id: 'mascaras', label: 'Máscaras', icon: TrIcons.receipt),
    _InputTab(id: 'codigos', label: 'Código', icon: TrIcons.fileText),
    _InputTab(
      id: 'acessibilidade',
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
    context.go('/${AppRoutes.input}?tab=${currentTab.id}');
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
                InputVisaoGeralPage(),
                InputTextFieldPage(),
                InputMascarasPage(),
                InputCodigoPage(),
                InputAcessibilidadePage(),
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

class _InputTab {
  final String id;
  final String label;
  final TrIconData icon;

  const _InputTab({required this.id, required this.label, required this.icon});
}
