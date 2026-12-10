import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

class TabsOverviewPage extends StatelessWidget {
  const TabsOverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return ListView(
      padding: EdgeInsets.all(ds.spacing.md),
      children: [
        Text('TrTabs', style: ds.typography.titleLarge),
        SizedBox(height: ds.spacing.md),
        TrTabs(
          children: const [
            TrTabEntry(label: Text('Geral'), child: Text('Conteúdo Geral')),
            TrTabEntry(
              label: Text('Detalhes'),
              child: Text('Conteúdo de Detalhes'),
            ),
            TrTabEntry(
              label: Text('Configurações'),
              child: Text('Conteúdo de Configurações'),
            ),
          ],
        ),
      ],
    );
  }
}
