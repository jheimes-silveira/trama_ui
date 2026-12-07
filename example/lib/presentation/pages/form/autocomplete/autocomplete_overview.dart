import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

/// Overview tab for [TrAutocomplete].
class AutocompleteOverviewPage extends StatefulWidget {
  const AutocompleteOverviewPage({super.key});

  @override
  State<AutocompleteOverviewPage> createState() =>
      _AutocompleteOverviewPageState();
}

class _AutocompleteOverviewPageState extends State<AutocompleteOverviewPage> {
  final TrAutocompleteController _controller = TrAutocompleteController();
  String? _selected;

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
        TrAutocomplete(
          controller: _controller,
          label: const Text('Cidade'),
          description: const Text(
            'Digite para filtrar ou use setas + Enter para selecionar.',
          ),
          hint: 'Ex.: Brasília',
          clearable: true,
          options: const <String>[
            'Brasília',
            'Belo Horizonte',
            'Curitiba',
            'Florianópolis',
            'São Paulo',
          ],
          onSelected: (value) => setState(() => _selected = value),
        ),
        if (_selected != null) ...<Widget>[
          SizedBox(height: theme.spacing.sm),
          Text(
            'Selecionado: $_selected',
            style: theme.typography.bodySmall,
          ),
        ],
      ],
    );
  }
}
