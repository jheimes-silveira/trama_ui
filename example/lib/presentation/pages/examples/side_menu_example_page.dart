import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../app_router.dart';

class SideMenuExamplePage extends StatefulWidget {
  const SideMenuExamplePage({super.key});

  @override
  State<SideMenuExamplePage> createState() => _SideMenuExamplePageState();
}

class _SideMenuExamplePageState extends State<SideMenuExamplePage> {
  final SideMenuController _controller = SideMenuController();
  int _selectedIndex = 0;

  final List<_MenuEntry> _menuItems = [
    _MenuEntry.item(icon: TrIcons.home, label: 'Dashboard'),
    _MenuEntry.item(icon: TrIcons.users, label: 'Clientes'),
    _MenuEntry.section('DOCUMENTOS'),
    _MenuEntry.item(icon: TrIcons.fileText, label: 'Documentos', badge: '3'),
    _MenuEntry.item(icon: TrIcons.calendar, label: 'Calendário'),
    _MenuEntry.section('FISCAL'),
    _MenuEntry.item(icon: TrIcons.fileText, label: 'LCDPR'),
    _MenuEntry.spacer(),
    _MenuEntry.item(icon: TrIcons.signOut, label: 'Sair'),
  ];

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onMenuChange);
  }

  @override
  void dispose() {
    _controller.removeListener(_onMenuChange);
    _controller.dispose();
    super.dispose();
  }

  void _onMenuChange() {
    if (_controller.currentIndex != _selectedIndex) {
      setState(() {
        _selectedIndex = _controller.currentIndex;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final currentUrl = GoRouterState.of(context).uri.path;
    final colors = ds.colors;

    return Scaffold(
      backgroundColor: ds.colors.background,
      body: Column(
        children: [
          _buildUrlBar(context, ds, currentUrl),
          Expanded(
            child: SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isLargeScreen = constraints.maxWidth > 900;

                  return Row(
                    children: [
                      if (isLargeScreen) _buildSideMenu(colors),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildHeader(ds),
                            Expanded(child: _buildContent(ds)),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUrlBar(BuildContext context, TrTheme ds, String url) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ds.spacing.md,
        vertical: ds.spacing.sm,
      ),
      decoration: BoxDecoration(
        color: ds.colors.surfaceContainerHighest,
        border: Border(
          bottom: BorderSide(
            color: ds.colors.outlineVariant.withValues(alpha: 0.5),
          ),
        ),
      ),
      child: Row(
        children: [
          TrIcon(TrIcons.link, size: 16, color: ds.colors.onSurfaceVariant),
          SizedBox(width: ds.spacing.sm),
          Expanded(
            child: SelectableText(
              url,
              style: ds.typography.bodySmall.copyWith(
                fontFamily: 'monospace',
                color: ds.colors.primary,
              ),
            ),
          ),
          TrIconButton(
            icon: TrIcons.arrowBack,
            onPressed: () {
              if (context.canPop()) {
                context.pop();
              } else {
                context.go('/${AppRoutes.home}');
              }
            },
            tooltip: 'Voltar',
            size: 20,
          ),
        ],
      ),
    );
  }

  Widget _buildSideMenu(TrColors colors) {
    final items = <SideMenuItem>[];

    for (int i = 0; i < _menuItems.length; i++) {
      final entry = _menuItems[i];
      if (entry.isSection) {
        items.add(TrSideMenuSectionItem(label: entry.label!, colors: colors));
      } else if (entry.isSpacer) {
        items.add(TrSideMenuSpacerItem());
      } else {
        items.add(
          TrSideMenuMenuItem(
            icon: entry.icon!,
            label: entry.label!,
            badge: entry.badge,
            targetIndex: i,
            controller: _controller,
            colors: colors,
          ),
        );
      }
    }

    // Página de demonstração do componente legado TrSideMenu (substituído
    // por TrSidebar); o uso depreciado é intencional para fins de demo.
    // ignore: deprecated_member_use
    return TrSideMenu(
      controller: _controller,
      items: items,
      title: _buildMenuHeader(colors),
      footer: _buildMenuFooter(colors),
      showToggle: true,
    );
  }

  Widget _buildMenuHeader(TrColors colors) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: colors.primary,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                'DS',
                style: TextStyle(
                  color: colors.onPrimary,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Trama UI Admin',
                  style: TextStyle(
                    color: colors.onSurface,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                Text(
                  'Admin',
                  style: TextStyle(
                    color: colors.onSurfaceVariant,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuFooter(TrColors colors) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: colors.primaryContainer,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Center(
              child: Text(
                'MA',
                style: TextStyle(
                  color: colors.onPrimaryContainer,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Maria Admin',
                  style: TextStyle(
                    color: colors.onSurface,
                    fontWeight: FontWeight.w500,
                    fontSize: 13,
                  ),
                ),
                Text(
                  'admin@escritorio.com',
                  style: TextStyle(
                    color: colors.onSurfaceVariant,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(TrTheme ds) {
    return Container(
      padding: EdgeInsets.all(ds.spacing.lg),
      decoration: BoxDecoration(
        color: ds.colors.surface,
        border: Border(bottom: BorderSide(color: ds.colors.outlineVariant)),
      ),
      child: Row(
        children: [
          Text(
            _getPageTitle(),
            style: ds.typography.headlineMedium.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const Spacer(),
          TrButton(label: 'Ação', onPressed: () {}),
        ],
      ),
    );
  }

  Widget _buildContent(TrTheme ds) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(ds.spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TrCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'TrSideMenu Example',
                  style: ds.typography.titleLarge.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                Text(
                  'Este é um exemplo de como usar o componente TrSideMenu do Design System Trama UI.',
                  style: ds.typography.bodyMedium.copyWith(
                    color: ds.colors.onSurfaceVariant,
                  ),
                ),
                SizedBox(height: ds.spacing.lg),
                _buildFeatureList(ds),
              ],
            ),
          ),
          SizedBox(height: ds.spacing.lg),
          TrCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Estado Atual',
                  style: ds.typography.titleMedium.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                _InfoRow(label: 'Item selecionado', value: _getPageTitle()),
                _InfoRow(label: 'Índice', value: '$_selectedIndex'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureList(TrTheme ds) {
    final features = [
      'Menu lateral com suporte a seções',
      'Itens com ícones e badges',
      'Modo expandido e compacto',
      'Toggle para alternar modos',
      'Integração com SideMenuController',
    ];

    return Column(
      children: features.map((f) {
        return Padding(
          padding: EdgeInsets.only(bottom: ds.spacing.xs),
          child: Row(
            children: [
              TrIcon(TrIcons.check, size: 16, color: ds.colors.success),
              SizedBox(width: ds.spacing.sm),
              Expanded(child: Text(f, style: ds.typography.bodyMedium)),
            ],
          ),
        );
      }).toList(),
    );
  }

  String _getPageTitle() {
    if (_selectedIndex < 0 || _selectedIndex >= _menuItems.length) {
      return 'Menu';
    }
    final entry = _menuItems[_selectedIndex];
    return entry.label ?? 'Menu';
  }
}

abstract class _MenuEntry {
  const _MenuEntry();

  factory _MenuEntry.item({
    required TrIconData icon,
    required String label,
    String? badge,
  }) {
    return _MenuEntryItem(icon: icon, label: label, badge: badge);
  }

  factory _MenuEntry.section(String label) {
    return _MenuEntrySection(label: label);
  }

  factory _MenuEntry.spacer() {
    return _MenuEntrySpacer();
  }

  bool get isSection => false;
  bool get isSpacer => false;
  TrIconData? get icon => null;
  String? get label => null;
  String? get badge => null;
}

class _MenuEntryItem extends _MenuEntry {
  const _MenuEntryItem({required this.icon, required this.label, this.badge});

  @override
  final TrIconData icon;
  @override
  final String label;
  @override
  final String? badge;
}

class _MenuEntrySection extends _MenuEntry {
  const _MenuEntrySection({required this.label});

  @override
  final String label;

  @override
  bool get isSection => true;
}

class _MenuEntrySpacer extends _MenuEntry {
  const _MenuEntrySpacer();

  @override
  bool get isSpacer => true;
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return Padding(
      padding: EdgeInsets.only(bottom: ds.spacing.xs),
      child: Row(
        children: [
          Text(
            '$label: ',
            style: ds.typography.bodyMedium.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
          Text(
            value,
            style: ds.typography.bodyMedium.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
