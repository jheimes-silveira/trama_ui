import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

class TabsAccessibilityPage extends StatelessWidget {
  const TabsAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return ListView(
      padding: EdgeInsets.all(ds.spacing.md),
      children: [
        Text('Acessibilidade', style: ds.typography.titleMedium),
        SizedBox(height: ds.spacing.sm),
        Text(
          'Suporta navegação por teclado (ArrowLeft, ArrowRight, Home, End) '
          'pulando abas desabilitadas e expõe Semantics(button, selected, enabled).',
          style: ds.typography.bodyMedium,
        ),
      ],
    );
  }
}
