import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

class SidebarVariantsPage extends StatefulWidget {
  const SidebarVariantsPage({super.key});

  @override
  State<SidebarVariantsPage> createState() => _SidebarVariantsPageState();
}

class _SidebarVariantsPageState extends State<SidebarVariantsPage> {
  late final TrSidebarController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TrSidebarController(initiallyExpanded: false);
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
        Text('Modo recolhido / alternável', style: ds.typography.titleMedium),
        SizedBox(height: ds.spacing.sm),
        Align(
          alignment: Alignment.centerLeft,
          child: ElevatedButton(
            onPressed: _controller.toggle,
            child: const Text('Alternar largura'),
          ),
        ),
        SizedBox(height: ds.spacing.sm),
        SizedBox(
          height: 220,
          child: Row(
            children: [
              TrSidebar(
                controller: _controller,
                groups: [
                  TrSidebarGroup(
                    id: 'g1',
                    label: 'Geral',
                    children: [
                      TrSidebarItem(
                        label: 'Perfil',
                        icon: TrIcons.user,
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
