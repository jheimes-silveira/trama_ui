import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrCheckbox].
class CheckboxOverviewPage extends StatefulWidget {
  /// Creates a [CheckboxOverviewPage].
  const CheckboxOverviewPage({super.key});

  @override
  State<CheckboxOverviewPage> createState() => _CheckboxOverviewPageState();
}

class _CheckboxOverviewPageState extends State<CheckboxOverviewPage> {
  bool _checked = false;
  bool _enabled = true;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrCheckbox',
      description: 'Caixa de seleção booleana com composição opcional de TrLabel, suporte a FormField e Semantics.',
      componentPath: 'lib/src/components/checkbox/tr_checkbox.dart',
      child: ComponentSection(
        title: 'Playground Interativo',
        description: 'Alterne o estado marcado e habilitado.',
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
              TrCheckbox(
                value: _checked,
                enabled: _enabled,
                label: const Text('Aceito os termos de uso'),
                description: const Text(
                  'Você pode alterar essa preferência depois.',
                ),
                onChanged: (next) => setState(() => _checked = next),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
