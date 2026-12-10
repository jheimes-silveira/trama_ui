import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

class HeaderCodePage extends StatelessWidget {
  const HeaderCodePage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return ListView(
      padding: EdgeInsets.all(ds.spacing.md),
      children: [
        Text('Exemplo de uso', style: ds.typography.titleMedium),
        SizedBox(height: ds.spacing.sm),
        const SelectableText('''TrHeader.nested(
  title: const Text('Detalhes'),
  prefixes: [TrHeaderAction.back(onPress: () {})],
  suffixes: [TrHeaderAction(icon: TrIcons.menu, onPress: () {})],
)'''),
      ],
    );
  }
}
