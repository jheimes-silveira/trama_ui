import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

class SidebarOverviewPage extends StatefulWidget {
  const SidebarOverviewPage({super.key});

  @override
  State<SidebarOverviewPage> createState() => _SidebarOverviewPageState();
}

class _SidebarOverviewPageState extends State<SidebarOverviewPage> {
  late final TrSidebarController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TrSidebarController(
      initiallyExpanded: true,
      expandedGroups: {'main'},
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return ListView(
      padding: EdgeInsets.all(ds.spacing.md),
      children: [
        Text('TrSidebar', style: ds.typography.titleLarge),
        SizedBox(height: ds.spacing.sm),
        SizedBox(
          height: 260,
          child: Row(
            children: [
              TrSidebar(
                controller: _controller,
                header: const Text('Trama UI'),
                footer: const Text('v1.0'),
                groups: [
                  TrSidebarGroup(
                    id: 'main',
                    label: 'Navegação',
                    children: [
                      TrSidebarItem(
                        label: 'Início',
                        icon: TrIcons.home,
                        selected: true,
                        onPress: () {},
                      ),
                      TrSidebarItem(
                        label: 'Busca',
                        icon: TrIcons.search,
                        onPress: () {},
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
