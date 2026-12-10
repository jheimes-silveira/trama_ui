import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrSwitch].
class SwitchOverviewPage extends StatefulWidget {
  /// Creates a [SwitchOverviewPage].
  const SwitchOverviewPage({super.key});

  @override
  State<SwitchOverviewPage> createState() => _SwitchOverviewPageState();
}

class _SwitchOverviewPageState extends State<SwitchOverviewPage> {
  bool _enabled = true;
  bool _value = false;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrSwitch',
      description: 'Interruptor booleano animado com composição opcional de TrLabel, suporte a FormField e Semantics.',
      componentPath: 'lib/src/components/switch/tr_switch.dart',
      child: ComponentSection(
        title: 'Playground Interativo',
        description: 'Alterne o interruptor e teste o modo desabilitado.',
        child: TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Habilitado'),
                value: _enabled,
                onChanged: (value) => setState(() => _enabled = value),
              ),
              SizedBox(height: ds.spacing.sm),
              TrSwitch(
                value: _value,
                enabled: _enabled,
                label: const Text('Notificações por e-mail'),
                description: const Text(
                  'Receba alertas de segurança imediatamente.',
                ),
                onChanged: (next) => setState(() => _value = next),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
