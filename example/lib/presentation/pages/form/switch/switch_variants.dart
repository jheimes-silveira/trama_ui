import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// States showcase for [TrSwitch].
class SwitchVariantsPage extends StatelessWidget {
  /// Creates a [SwitchVariantsPage].
  const SwitchVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrSwitch — Estados',
      description: 'Estados ligado, desligado e desabilitado.',
      child: ComponentSection(
        title: 'Estados',
        description: 'Variações de TrSwitch.',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            TrSwitch(
              value: false,
              label: const Text('Desligado'),
              onChanged: (_) {},
            ),
            SizedBox(height: ds.spacing.sm),
            TrSwitch(
              value: true,
              label: const Text('Ligado'),
              onChanged: (_) {},
            ),
            SizedBox(height: ds.spacing.sm),
            TrSwitch(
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
