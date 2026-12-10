import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

class BottomNavigationBarCodePage extends StatelessWidget {
  const BottomNavigationBarCodePage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return ListView(
      padding: EdgeInsets.all(ds.spacing.md),
      children: [
        Text('Exemplo de uso', style: ds.typography.titleMedium),
        SizedBox(height: ds.spacing.sm),
        const SelectableText('''TrBottomNavigationBar(
  index: currentIndex,
  onChange: (i) => setState(() => currentIndex = i),
  children: [
    TrBottomNavigationBarItem(icon: TrIcons.home, label: 'Início'),
    TrBottomNavigationBarItem(icon: TrIcons.search, label: 'Busca'),
    TrBottomNavigationBarItem(icon: TrIcons.user, label: 'Perfil'),
  ],
)'''),
      ],
    );
  }
}
