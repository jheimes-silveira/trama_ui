import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

class BottomNavigationBarOverviewPage extends StatefulWidget {
  const BottomNavigationBarOverviewPage({super.key});

  @override
  State<BottomNavigationBarOverviewPage> createState() =>
      _BottomNavigationBarOverviewPageState();
}

class _BottomNavigationBarOverviewPageState
    extends State<BottomNavigationBarOverviewPage> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return ListView(
      padding: EdgeInsets.all(ds.spacing.md),
      children: [
        Text('TrBottomNavigationBar', style: ds.typography.titleLarge),
        SizedBox(height: ds.spacing.xs),
        Text(
          'Barra de navegação inferior com suporte a safe area, TrIcon e Semantics.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrBottomNavigationBar(
          index: _index,
          onChange: (value) => setState(() => _index = value),
          children: [
            TrBottomNavigationBarItem(icon: TrIcons.home, label: 'Início'),
            TrBottomNavigationBarItem(icon: TrIcons.search, label: 'Busca'),
            TrBottomNavigationBarItem(icon: TrIcons.user, label: 'Perfil'),
          ],
        ),
      ],
    );
  }
}
