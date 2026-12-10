import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrSwitch].
class SwitchCodePage extends StatelessWidget {
  /// Creates a [SwitchCodePage].
  const SwitchCodePage({super.key});

  static const String _snippet = '''
TrSwitch(
  value: notificationsEnabled,
  label: const Text('Notificações'),
  onChanged: (next) => setState(() => notificationsEnabled = next),
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrSwitch — Código',
      description: 'Exemplo de uso de TrSwitch.',
      child: ComponentSection(
        title: 'Uso Básico',
        description: 'Interruptor com rótulo integrado.',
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
