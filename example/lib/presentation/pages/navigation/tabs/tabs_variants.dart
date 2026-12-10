import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

class TabsVariantsPage extends StatelessWidget {
  const TabsVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return ListView(
      padding: EdgeInsets.all(ds.spacing.md),
      children: [
        Text('Com aba desabilitada', style: ds.typography.titleMedium),
        SizedBox(height: ds.spacing.sm),
        TrTabs(
          children: const [
            TrTabEntry(label: Text('Ativa'), child: Text('Painel ativo')),
            TrTabEntry(
              label: Text('Bloqueada'),
              enabled: false,
              child: Text('Indisponível'),
            ),
            TrTabEntry(label: Text('Extra'), child: Text('Painel extra')),
          ],
        ),
      ],
    );
  }
}
