import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

class HeaderAccessibilityPage extends StatelessWidget {
  const HeaderAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return ListView(
      padding: EdgeInsets.all(ds.spacing.md),
      children: [
        Text('Acessibilidade', style: ds.typography.titleMedium),
        SizedBox(height: ds.spacing.sm),
        Text(
          'Expõe Semantics(header: true) no contêiner e semanticsLabel explícito '
          'em cada TrHeaderAction.',
          style: ds.typography.bodyMedium,
        ),
      ],
    );
  }
}
