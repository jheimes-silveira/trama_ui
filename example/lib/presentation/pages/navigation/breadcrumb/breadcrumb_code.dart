import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

class BreadcrumbCodePage extends StatelessWidget {
  const BreadcrumbCodePage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return ListView(
      padding: EdgeInsets.all(ds.spacing.md),
      children: [
        Text('Exemplo de uso', style: ds.typography.titleMedium),
        SizedBox(height: ds.spacing.sm),
        const SelectableText('''TrBreadcrumb(
  children: [
    TrBreadcrumbItem(child: const Text('Home'), onPress: () {}),
    TrBreadcrumbItem(child: const Text('Catálogo'), onPress: () {}),
    const TrBreadcrumbItem(child: Text('Formulários'), current: true),
  ],
)'''),
      ],
    );
  }
}
