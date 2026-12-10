import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// States showcase for [TrLabel].
class LabelVariantsPage extends StatelessWidget {
  /// Creates a [LabelVariantsPage].
  const LabelVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    Widget sampleBox() => Container(
      width: 220,
      height: 36,
      decoration: BoxDecoration(
        color: ds.colors.surfaceVariant,
        borderRadius: ds.borderRadius.xs,
        border: Border.all(color: ds.colors.outline),
      ),
    );

    return DocumentationPage(
      title: 'TrLabel — Estados',
      description:
          'Estados normal, error e disabled com contraste derivado de TrTheme.',
      child: ComponentSection(
        title: 'Estados Visuais',
        description:
            'Cada estado ajusta automaticamente tipografia e cores semânticas.',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            TrLabel(
              state: TrLabelState.normal,
              label: const Text('Normal'),
              description: const Text('Texto de apoio padrão.'),
              child: sampleBox(),
            ),
            SizedBox(height: ds.spacing.md),
            TrLabel(
              state: TrLabelState.error,
              label: const Text('Com erro'),
              error: const Text('Campo obrigatório'),
              child: sampleBox(),
            ),
            SizedBox(height: ds.spacing.md),
            TrLabel(
              state: TrLabelState.disabled,
              label: const Text('Desabilitado'),
              description: const Text('Controle indisponível para edição.'),
              child: sampleBox(),
            ),
          ],
        ),
      ),
    );
  }
}
