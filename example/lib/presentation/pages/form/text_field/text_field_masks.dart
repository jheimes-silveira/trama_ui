import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

/// Brazilian masks tab for [TrTextField].
class TextFieldMasksPage extends StatefulWidget {
  const TextFieldMasksPage({super.key});

  @override
  State<TextFieldMasksPage> createState() => _TextFieldMasksPageState();
}

class _TextFieldMasksPageState extends State<TextFieldMasksPage> {
  final _cpfController = TextEditingController();
  final _cpfCnpjController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _cpfController.dispose();
    _cpfCnpjController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    return ListView(
      padding: EdgeInsets.all(theme.spacing.lg),
      children: <Widget>[
        TrTextField.cpf(
          controller: _cpfController,
          label: const Text('CPF'),
        ),
        SizedBox(height: theme.spacing.md),
        TrTextField.cpfOrCnpj(
          controller: _cpfCnpjController,
          label: const Text('CPF ou CNPJ'),
        ),
        SizedBox(height: theme.spacing.md),
        TrTextField.phone(
          controller: _phoneController,
          label: const Text('Telefone'),
        ),
        SizedBox(height: theme.spacing.md),
        TrTextField.email(
          controller: _emailController,
          label: const Text('E-mail'),
          hint: 'nome@empresa.com.br',
        ),
        SizedBox(height: theme.spacing.md),
        TrTextField.password(
          controller: _passwordController,
          label: const Text('Senha'),
        ),
      ],
    );
  }
}
