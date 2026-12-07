import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

/// Overview tab for [TrTextFormField].
class TextFormFieldOverviewPage extends StatefulWidget {
  const TextFormFieldOverviewPage({super.key});

  @override
  State<TextFormFieldOverviewPage> createState() =>
      _TextFormFieldOverviewPageState();
}

class _TextFormFieldOverviewPageState extends State<TextFormFieldOverviewPage> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    return Form(
      key: _formKey,
      child: ListView(
        padding: EdgeInsets.all(theme.spacing.lg),
        children: <Widget>[
          TrTextFormField(
            label: const Text('Nome obrigatório'),
            hint: 'Digite seu nome',
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Campo obrigatório';
              }
              return null;
            },
          ),
          SizedBox(height: theme.spacing.md),
          ElevatedButton(
            onPressed: () => _formKey.currentState?.validate(),
            child: const Text('Validar'),
          ),
        ],
      ),
    );
  }
}
