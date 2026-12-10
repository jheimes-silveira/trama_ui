import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

class PaginationCodePage extends StatelessWidget {
  const PaginationCodePage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return ListView(
      padding: EdgeInsets.all(ds.spacing.md),
      children: [
        Text('Exemplo de uso', style: ds.typography.titleMedium),
        SizedBox(height: ds.spacing.sm),
        const SelectableText('''TrPagination(
  totalPages: 5,
  initialPage: 1,
  onPageChanged: (page) => debugPrint('Página \$page'),
)'''),
      ],
    );
  }
}
