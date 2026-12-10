import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

class PaginationVariantsPage extends StatefulWidget {
  const PaginationVariantsPage({super.key});

  @override
  State<PaginationVariantsPage> createState() => _PaginationVariantsPageState();
}

class _PaginationVariantsPageState extends State<PaginationVariantsPage> {
  late final TrPaginationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TrPaginationController(totalPages: 12, initialPage: 6);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return ListView(
      padding: EdgeInsets.all(ds.spacing.md),
      children: [
        Text(
          'Com elipses e controller externo',
          style: ds.typography.titleMedium,
        ),
        SizedBox(height: ds.spacing.sm),
        TrPagination(controller: _controller),
      ],
    );
  }
}
