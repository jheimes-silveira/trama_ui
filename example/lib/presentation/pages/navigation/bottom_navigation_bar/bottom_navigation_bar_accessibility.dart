import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

class BottomNavigationBarAccessibilityPage extends StatelessWidget {
  const BottomNavigationBarAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return ListView(
      padding: EdgeInsets.all(ds.spacing.md),
      children: [
        Text('Acessibilidade', style: ds.typography.titleMedium),
        SizedBox(height: ds.spacing.sm),
        Text(
          'Cada destino expõe Semantics(button: true, selected, enabled, label) '
          'e respeita SafeArea inferior.',
          style: ds.typography.bodyMedium,
        ),
      ],
    );
  }
}
