import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// States showcase for [TrCheckbox].
class CheckboxVariantsPage extends StatelessWidget {
  /// Creates a [CheckboxVariantsPage].
  const CheckboxVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrCheckbox — Estados',
      description: 'Estados desmarcado, marcado, erro e desabilitado.',
      child: ComponentSection(
        title: 'Estados',
        description: 'Visualizações padrão de TrCheckbox.',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            TrCheckbox(
              value: false,
              label: const Text('Desmarcado'),
              onChanged: (_) {},
            ),
            SizedBox(height: ds.spacing.sm),
            TrCheckbox(
              value: true,
              label: const Text('Marcado'),
              onChanged: (_) {},
            ),
            SizedBox(height: ds.spacing.sm),
            TrCheckbox(
              value: false,
              label: const Text('Com erro'),
              error: const Text('Aceite obrigatório'),
              onChanged: (_) {},
            ),
            SizedBox(height: ds.spacing.sm),
            TrCheckbox(
              value: false,
              enabled: false,
              label: const Text('Desabilitado'),
              onChanged: (_) {},
            ),
          ],
        ),
      ),
    );
  }
}
