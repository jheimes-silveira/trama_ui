import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

/// Search, groups, and min/max tab for [TrMultiSelect].
class MultiSelectGroupsPage extends StatefulWidget {
  const MultiSelectGroupsPage({super.key});

  @override
  State<MultiSelectGroupsPage> createState() => _MultiSelectGroupsPageState();
}

class _MultiSelectGroupsPageState extends State<MultiSelectGroupsPage> {
  final TrMultiSelectController<String> _controller =
      TrMultiSelectController<String>(max: 3);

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
        TrMultiSelect<String>.search(
          controller: _controller,
          label: const Text('Stack (máx. 3)'),
          placeholder: 'Selecione até 3 tecnologias',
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
