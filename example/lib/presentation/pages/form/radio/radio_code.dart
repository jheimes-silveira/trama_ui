import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrRadio].
class RadioCodePage extends StatelessWidget {
  /// Creates a [RadioCodePage].
  const RadioCodePage({super.key});

  static const String _snippet = '''
TrRadio<String>(
  value: 'pix',
  groupValue: paymentMethod,
  label: const Text('Pix'),
  onChanged: (next) => setState(() => paymentMethod = next),
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrRadio — Código',
      description: 'Exemplo de uso de TrRadio<T>.',
      child: ComponentSection(
        title: 'Uso Básico',
        description: 'Seleção exclusiva em grupo.',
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
