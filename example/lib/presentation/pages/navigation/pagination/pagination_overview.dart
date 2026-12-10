import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

class PaginationOverviewPage extends StatefulWidget {
  const PaginationOverviewPage({super.key});

  @override
  State<PaginationOverviewPage> createState() => _PaginationOverviewPageState();
}

class _PaginationOverviewPageState extends State<PaginationOverviewPage> {
  int _page = 1;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return ListView(
      padding: EdgeInsets.all(ds.spacing.md),
      children: [
        Text('TrPagination', style: ds.typography.titleLarge),
        SizedBox(height: ds.spacing.xs),
        Text('Página atual: $_page', style: ds.typography.bodySmall),
        SizedBox(height: ds.spacing.md),
        TrPagination(
          totalPages: 5,
          initialPage: _page,
          onPageChanged: (value) => setState(() => _page = value),
        ),
      ],
    );
  }
}
