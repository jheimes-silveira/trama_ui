import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

class SidebarAccessibilityPage extends StatelessWidget {
  const SidebarAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return ListView(
      padding: EdgeInsets.all(ds.spacing.md),
      children: [
        Text('Acessibilidade', style: ds.typography.titleMedium),
        SizedBox(height: ds.spacing.sm),
        Text(
          'Grupos colapsáveis usam TrCollapsible (excluindo foco e semântica '
          'quando recolhidos) e expõem Semantics(expanded).',
          style: ds.typography.bodyMedium,
        ),
      ],
    );
  }
}
