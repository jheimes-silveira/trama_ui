import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

class SidebarCodePage extends StatelessWidget {
  const SidebarCodePage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return ListView(
      padding: EdgeInsets.all(ds.spacing.md),
      children: [
        Text('Exemplo de uso', style: ds.typography.titleMedium),
        SizedBox(height: ds.spacing.sm),
        const SelectableText('''TrSidebar(
  controller: sidebarController,
  header: const Text('Trama UI'),
  groups: [
    TrSidebarGroup(
      id: 'main',
      label: 'Navegação',
      children: [
        TrSidebarItem(label: 'Início', icon: TrIcons.home, onPress: () {}),
      ],
    ),
  ],
)'''),
      ],
    );
  }
}
