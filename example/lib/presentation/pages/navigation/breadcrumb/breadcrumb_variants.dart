import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

class BreadcrumbVariantsPage extends StatelessWidget {
  const BreadcrumbVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return ListView(
      padding: EdgeInsets.all(ds.spacing.md),
      children: [
        Text(
          'Com item colapsado (TrPopover) e separador customizado',
          style: ds.typography.titleMedium,
        ),
        SizedBox(height: ds.spacing.sm),
        TrBreadcrumb(
          divider: const Text('/'),
          children: [
            TrBreadcrumbItem(child: const Text('Home'), onPress: () {}),
            TrBreadcrumbItem.collapsed(
              items: [
                TrBreadcrumbItem(child: const Text('Nível 1'), onPress: () {}),
                TrBreadcrumbItem(child: const Text('Nível 2'), onPress: () {}),
              ],
            ),
            const TrBreadcrumbItem(child: Text('Atual'), current: true),
          ],
        ),
      ],
    );
  }
}
