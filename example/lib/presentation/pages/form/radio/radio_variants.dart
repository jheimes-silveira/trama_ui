import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// States showcase for [TrRadio].
class RadioVariantsPage extends StatelessWidget {
  /// Creates a [RadioVariantsPage].
  const RadioVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrRadio — Estados',
      description: 'Estados selecionado, não selecionado, erro e desabilitado.',
      child: ComponentSection(
        title: 'Estados',
        description: 'Variações visuais de TrRadio.',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            TrRadio<String>(
              value: 'a',
              groupValue: 'a',
              label: const Text('Selecionado'),
              onChanged: (_) {},
            ),
            SizedBox(height: ds.spacing.sm),
            TrRadio<String>(
              value: 'b',
              groupValue: 'a',
              label: const Text('Não selecionado'),
              onChanged: (_) {},
            ),
            SizedBox(height: ds.spacing.sm),
            TrRadio<String>(
              value: 'c',
              groupValue: 'a',
              label: const Text('Desabilitado'),
              enabled: false,
              onChanged: (_) {},
            ),
          ],
        ),
      ),
    );
  }
}
