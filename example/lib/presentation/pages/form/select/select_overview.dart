import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

/// Overview tab for [TrSelect].
class SelectOverviewPage extends StatefulWidget {
  const SelectOverviewPage({super.key});

  @override
  State<SelectOverviewPage> createState() => _SelectOverviewPageState();
}

class _SelectOverviewPageState extends State<SelectOverviewPage> {
  final TrSelectController<String> _controller = TrSelectController<String>(
    value: 'Dart',
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    return ListView(
      padding: EdgeInsets.all(theme.spacing.lg),
      children: <Widget>[
        TrSelect<String>(
          controller: _controller,
          label: const Text('Linguagem principal'),
          description: const Text('Selecione uma opção da lista.'),
          clearable: true,
          options: const <TrSelectOption<String>>[
            TrSelectOption<String>(value: 'Dart', label: 'Dart'),
            TrSelectOption<String>(value: 'Kotlin', label: 'Kotlin'),
            TrSelectOption<String>(value: 'Swift', label: 'Swift'),
          ],
        ),
        SizedBox(height: theme.spacing.md),
        const TrSelect<String>(
          initialValue: 'Dart',
          label: Text('Desabilitado'),
          enabled: false,
          options: <TrSelectOption<String>>[
            TrSelectOption<String>(value: 'Dart', label: 'Dart'),
          ],
        ),
      ],
    );
  }
}
