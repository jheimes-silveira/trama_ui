import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrCheckbox].
class CheckboxCodePage extends StatelessWidget {
  /// Creates a [CheckboxCodePage].
  const CheckboxCodePage({super.key});

  static const String _snippet = '''
TrCheckbox(
  value: accepted,
  label: const Text('Aceito os termos'),
  onChanged: (next) => setState(() => accepted = next),
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrCheckbox — Código',
      description: 'Exemplo de uso e parâmetros.',
      child: ComponentSection(
        title: 'Uso Básico',
        description: 'Controle booleano com rótulo integrado.',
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
