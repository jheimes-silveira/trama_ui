import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

class HeaderOverviewPage extends StatelessWidget {
  const HeaderOverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return ListView(
      padding: EdgeInsets.all(ds.spacing.md),
      children: [
        Text('TrHeader', style: ds.typography.titleLarge),
        SizedBox(height: ds.spacing.md),
        TrHeader(
          title: const Text('Início'),
          suffixes: [
            TrHeaderAction(
              icon: TrIcons.search,
              semanticsLabel: 'Buscar',
              onPress: () {},
            ),
          ],
        ),
      ],
    );
  }
}
