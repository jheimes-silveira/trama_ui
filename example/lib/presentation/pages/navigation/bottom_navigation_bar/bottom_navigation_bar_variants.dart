import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

class BottomNavigationBarVariantsPage extends StatefulWidget {
  const BottomNavigationBarVariantsPage({super.key});

  @override
  State<BottomNavigationBarVariantsPage> createState() =>
      _BottomNavigationBarVariantsPageState();
}

class _BottomNavigationBarVariantsPageState
    extends State<BottomNavigationBarVariantsPage> {
  int _index = 1;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final customStyle = TrBottomNavigationBarStyle.inherit(ds).copyWith(
      selectedIndicatorColor: ds.colors.secondary.withValues(alpha: 0.16),
      selectedIconColor: ds.colors.secondary,
    );
    return ListView(
      padding: EdgeInsets.all(ds.spacing.md),
      children: [
        Text('Estilo customizado', style: ds.typography.titleMedium),
        SizedBox(height: ds.spacing.sm),
        TrBottomNavigationBar(
          index: _index,
          style: customStyle,
          onChange: (value) => setState(() => _index = value),
          children: [
            TrBottomNavigationBarItem(icon: TrIcons.home, label: 'Início'),
            TrBottomNavigationBarItem(icon: TrIcons.search, label: 'Busca'),
            TrBottomNavigationBarItem(
              icon: TrIcons.user,
              label: 'Bloqueado',
              enabled: false,
            ),
          ],
        ),
      ],
    );
  }
}
