import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

class BreadcrumbOverviewPage extends StatefulWidget {
  const BreadcrumbOverviewPage({super.key});

  @override
  State<BreadcrumbOverviewPage> createState() => _BreadcrumbOverviewPageState();
}

class _BreadcrumbOverviewPageState extends State<BreadcrumbOverviewPage> {
  String _lastClicked = 'Nenhum';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return ListView(
      padding: EdgeInsets.all(ds.spacing.md),
      children: [
        Text('TrBreadcrumb', style: ds.typography.titleLarge),
        SizedBox(height: ds.spacing.xs),
        Text('Último clique: $_lastClicked', style: ds.typography.bodySmall),
        SizedBox(height: ds.spacing.md),
        TrBreadcrumb(
          children: [
            TrBreadcrumbItem(
              child: const Text('Home'),
              onPress: () => setState(() => _lastClicked = 'Home'),
            ),
            TrBreadcrumbItem(
              child: const Text('Catálogo'),
              onPress: () => setState(() => _lastClicked = 'Catálogo'),
            ),
            const TrBreadcrumbItem(
              child: Text('Formulários'),
              current: true,
            ),
          ],
        ),
      ],
    );
  }
}
