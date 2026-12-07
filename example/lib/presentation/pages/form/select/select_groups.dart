import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

/// Search and grouped sections tab for [TrSelect].
class SelectGroupsPage extends StatefulWidget {
  const SelectGroupsPage({super.key});

  @override
  State<SelectGroupsPage> createState() => _SelectGroupsPageState();
}

class _SelectGroupsPageState extends State<SelectGroupsPage> {
  final TrSelectController<String> _controller = TrSelectController<String>();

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
        TrSelect<String>.search(
          controller: _controller,
          label: const Text('Tecnologia'),
          description: const Text('Filtre por nome ou navegue pelas seções.'),
          placeholder: 'Selecione uma tecnologia',
          sections: const <TrSelectSection<String>>[
            TrSelectSection<String>(
              label: 'Linguagens',
              options: <TrSelectOption<String>>[
                TrSelectOption<String>(value: 'Dart', label: 'Dart'),
                TrSelectOption<String>(value: 'Kotlin', label: 'Kotlin'),
              ],
            ),
            TrSelectSection<String>(
              label: 'Frameworks',
              options: <TrSelectOption<String>>[
                TrSelectOption<String>(value: 'Flutter', label: 'Flutter'),
                TrSelectOption<String>(value: 'Compose', label: 'Compose'),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
