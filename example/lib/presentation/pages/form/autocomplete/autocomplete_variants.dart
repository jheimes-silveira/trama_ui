import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

/// Variants tab for [TrAutocomplete].
class AutocompleteVariantsPage extends StatelessWidget {
  const AutocompleteVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    return ListView(
      padding: EdgeInsets.all(theme.spacing.lg),
      children: <Widget>[
        TrAutocomplete(
          label: const Text('Abrir ao focar'),
          hint: 'Clique para ver todas as opções',
          openOnFocus: true,
          options: const <String>['Dart', 'Flutter', 'Kotlin', 'Swift'],
          filter: (query, options) => options
              .where((o) => o.toLowerCase().startsWith(query.toLowerCase()))
              .toList(growable: false),
        ),
        SizedBox(height: theme.spacing.md),
        const TrAutocomplete(
          label: Text('Desabilitado'),
          hint: 'Indisponível',
          enabled: false,
          options: <String>['Opção 1'],
        ),
      ],
    );
  }
}
