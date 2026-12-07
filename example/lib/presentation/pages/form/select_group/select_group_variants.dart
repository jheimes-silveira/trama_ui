import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

/// Variants tab (checkbox + Form validation) for [TrSelectGroup].
class SelectGroupVariantsPage extends StatefulWidget {
  const SelectGroupVariantsPage({super.key});

  @override
  State<SelectGroupVariantsPage> createState() =>
      _SelectGroupVariantsPageState();
}

class _SelectGroupVariantsPageState extends State<SelectGroupVariantsPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TrSelectGroupController<String> _channelsController =
      TrSelectGroupController<String>.checkbox();

  @override
  void dispose() {
    _channelsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    return Form(
      key: _formKey,
      child: ListView(
        padding: EdgeInsets.all(theme.spacing.lg),
        children: <Widget>[
          TrSelectGroup<String>.checkbox(
            controller: _channelsController,
            label: const Text('Canais de notificação'),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Selecione ao menos uma opção';
              }
              return null;
            },
            items: const <TrSelectGroupItem<String>>[
              TrSelectGroupItem<String>(value: 'Email', label: Text('Email')),
              TrSelectGroupItem<String>(value: 'Push', label: Text('Push')),
              TrSelectGroupItem<String>(value: 'SMS', label: Text('SMS')),
            ],
          ),
          SizedBox(height: theme.spacing.md),
          Align(
            alignment: Alignment.centerLeft,
            child: TrButton(
              label: 'Validar',
              onPressed: () => _formKey.currentState?.validate(),
            ),
          ),
        ],
      ),
    );
  }
}
