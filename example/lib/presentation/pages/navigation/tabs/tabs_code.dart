import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

class TabsCodePage extends StatelessWidget {
  const TabsCodePage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return ListView(
      padding: EdgeInsets.all(ds.spacing.md),
      children: [
        Text('Exemplo de uso', style: ds.typography.titleMedium),
        SizedBox(height: ds.spacing.sm),
        const SelectableText('''TrTabs(
  children: const [
    TrTabEntry(label: Text('Geral'), child: Text('Conteúdo Geral')),
    TrTabEntry(label: Text('Detalhes'), child: Text('Detalhes')),
  ],
)'''),
      ],
    );
  }
}
