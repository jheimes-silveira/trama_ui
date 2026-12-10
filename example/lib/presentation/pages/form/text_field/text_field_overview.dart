import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

/// Overview tab for [TrTextField].
class TextFieldOverviewPage extends StatefulWidget {
  const TextFieldOverviewPage({super.key});

  @override
  State<TextFieldOverviewPage> createState() => _TextFieldOverviewPageState();
}

class _TextFieldOverviewPageState extends State<TextFieldOverviewPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _readOnlyController = TextEditingController(
    text: 'Valor somente leitura',
  );

  @override
  void dispose() {
    _nameController.dispose();
    _readOnlyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    return ListView(
      padding: EdgeInsets.all(theme.spacing.lg),
      children: <Widget>[
        TrTextField(
          controller: _nameController,
          label: const Text('Nome completo'),
          description: const Text('Informe como deseja ser chamado.'),
          hint: 'Ex.: Ana Souza',
          clearable: true,
        ),
        SizedBox(height: theme.spacing.md),
        TrTextField(
          controller: _readOnlyController,
          label: const Text('Código'),
          readOnly: true,
        ),
        SizedBox(height: theme.spacing.md),
        const TrTextField(
          initialValue: 'Campo desabilitado',
          label: Text('Desabilitado'),
          enabled: false,
        ),
      ],
    );
  }
}
