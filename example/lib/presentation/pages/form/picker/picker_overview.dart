import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

/// Overview tab for [TrPicker].
class PickerOverviewPage extends StatefulWidget {
  const PickerOverviewPage({super.key});

  @override
  State<PickerOverviewPage> createState() => _PickerOverviewPageState();
}

class _PickerOverviewPageState extends State<PickerOverviewPage> {
  static const _months = <String>[
    'Janeiro',
    'Fevereiro',
    'Março',
    'Abril',
    'Maio',
    'Junho',
  ];

  final _controller = TrPickerController();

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
        TrPicker.items(
          controller: _controller,
          items: _months,
          onChanged: (_) => setState(() {}),
        ),
        SizedBox(height: theme.spacing.md),
        Text(
          'Selecionado: ${_months[_controller.selectedIndex]}',
          style: theme.typography.bodyMedium,
        ),
      ],
    );
  }
}
