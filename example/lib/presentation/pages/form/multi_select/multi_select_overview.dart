import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

/// Overview tab for [TrMultiSelect].
class MultiSelectOverviewPage extends StatefulWidget {
  const MultiSelectOverviewPage({super.key});

  @override
  State<MultiSelectOverviewPage> createState() =>
      _MultiSelectOverviewPageState();
}

class _MultiSelectOverviewPageState extends State<MultiSelectOverviewPage> {
  final TrMultiSelectController<String> _controller =
      TrMultiSelectController<String>(value: const <String>{'Dart', 'Flutter'});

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
        TrMultiSelect<String>(
          controller: _controller,
          label: const Text('Habilidades'),
          description: const Text('Clique no X de um chip para removê-lo.'),
          clearable: true,
          options: const <TrSelectOption<String>>[
            TrSelectOption<String>(value: 'Dart', label: 'Dart'),
            TrSelectOption<String>(value: 'Flutter', label: 'Flutter'),
            TrSelectOption<String>(value: 'Kotlin', label: 'Kotlin'),
            TrSelectOption<String>(value: 'Compose', label: 'Compose'),
          ],
        ),
      ],
    );
  }
}
