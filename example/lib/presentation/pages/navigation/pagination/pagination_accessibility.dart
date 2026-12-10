import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

class PaginationAccessibilityPage extends StatelessWidget {
  const PaginationAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return ListView(
      padding: EdgeInsets.all(ds.spacing.md),
      children: [
        Text('Acessibilidade', style: ds.typography.titleMedium),
        SizedBox(height: ds.spacing.sm),
        Text(
          'Rótulos localizados via TrLocalizations (Anterior/Próxima/Página) '
          'e estado disabled semântico nas extremidades 1 e totalPages.',
          style: ds.typography.bodyMedium,
        ),
      ],
    );
  }
}
