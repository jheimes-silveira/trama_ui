import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrSlider].
class SliderCodePage extends StatelessWidget {
  /// Creates a [SliderCodePage].
  const SliderCodePage({super.key});

  static const String _snippet = '''
final controller = TrSliderController(
  value: 20,
  min: 0,
  max: 100,
  step: 5,
);

TrSlider(
  controller: controller,
  marks: const [0, 25, 50, 75, 100],
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrSlider — Código',
      description: 'Exemplo de uso com TrSliderController.',
      child: ComponentSection(
        title: 'Uso Básico',
        description: 'Controle com clamp estrito em [min..max].',
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(ds.spacing.md),
          decoration: BoxDecoration(
            color: ds.colors.surfaceContainerHighest,
            borderRadius: ds.borderRadius.sm,
          ),
          child: SelectableText(
            _snippet,
            style: ds.typography.bodySmall.copyWith(fontFamily: 'monospace'),
          ),
        ),
      ),
    );
  }
}
