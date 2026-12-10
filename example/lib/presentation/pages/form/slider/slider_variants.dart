import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrSlider].
class SliderVariantsPage extends StatelessWidget {
  /// Creates a [SliderVariantsPage].
  const SliderVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrSlider — Variantes',
      description: 'Contínuo, com marks e desabilitado.',
      child: ComponentSection(
        title: 'Configurações',
        description: 'Exemplos de TrSlider.',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const TrSlider(
              value: 40,
              min: 0,
              max: 100,
              label: Text('Contínuo'),
            ),
            SizedBox(height: ds.spacing.md),
            const TrSlider(
              value: 50,
              min: 0,
              max: 100,
              step: 25,
              marks: <double>[0, 25, 50, 75, 100],
              label: Text('Com marks (step 25)'),
            ),
            SizedBox(height: ds.spacing.md),
            const TrSlider(
              value: 60,
              min: 0,
              max: 100,
              enabled: false,
              label: Text('Desabilitado'),
            ),
          ],
        ),
      ),
    );
  }
}
