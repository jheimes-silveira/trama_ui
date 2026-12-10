import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

class HeaderVariantsPage extends StatelessWidget {
  const HeaderVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return ListView(
      padding: EdgeInsets.all(ds.spacing.md),
      children: [
        Text('Variante Nested', style: ds.typography.titleMedium),
        SizedBox(height: ds.spacing.sm),
        TrHeader.nested(
          title: const Text('Detalhes do Pedido'),
          prefixes: [TrHeaderAction.back(onPress: () {})],
          suffixes: [
            TrHeaderAction(
              icon: TrIcons.menu,
              semanticsLabel: 'Menu',
              onPress: () {},
            ),
          ],
        ),
      ],
    );
  }
}
