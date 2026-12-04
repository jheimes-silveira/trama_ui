import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

class InputMascarasPage extends StatelessWidget {
  const InputMascarasPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return SingleChildScrollView(
      padding: EdgeInsets.all(ds.spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(ds),
          SizedBox(height: ds.spacing.xl),
          _buildCpf(ds),
          SizedBox(height: ds.spacing.xl),
          _buildCpfOrCnpj(ds),
          SizedBox(height: ds.spacing.xl),
          _buildTelefone(ds),
          SizedBox(height: ds.spacing.xl),
          _buildEmail(ds),
          SizedBox(height: ds.spacing.xl),
          _buildSenha(ds),
          SizedBox(height: ds.spacing.xl),
          _buildDemonstracao(ds),
          SizedBox(height: ds.spacing.xl),
          _buildFactoriesDisponiveis(ds),
          SizedBox(height: ds.spacing.xl),
          _buildUsoEmCodigo(ds),
        ],
      ),
    );
  }

  Widget _buildHeader(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'TrTextField - Máscaras',
          style: ds.typography.headlineMedium.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: ds.spacing.sm),
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: ds.spacing.md,
            vertical: ds.spacing.xs,
          ),
          decoration: BoxDecoration(
            color: ds.colors.primaryContainer,
            borderRadius: ds.borderRadius.sm,
          ),
          child: Text(
            'Componente',
            style: ds.typography.labelMedium.copyWith(
              color: ds.colors.onPrimaryContainer,
            ),
          ),
        ),
        SizedBox(height: ds.spacing.md),
        Text(
          'Factories de TrTextField com máscaras para dados brasileiros. Use sempre factories para dados com formato fixo.',
          style: ds.typography.bodyLarge.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(TrTheme ds, String title) {
    return Text(
      title,
      style: ds.typography.titleLarge.copyWith(fontWeight: FontWeight.bold),
    );
  }

  Widget _buildCpf(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'CPF'),
        SizedBox(height: ds.spacing.md),
        Text('Máscara: 000.000.000-00', style: ds.typography.bodyMedium),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: TrTextField.cpf(
            controller: TextEditingController(),
            decoration: const InputDecoration(
              labelText: 'CPF *',
              hintText: '000.000.000-00',
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCpfOrCnpj(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'CPF ou CNPJ'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Máscara automática baseada no número de dígitos.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: TrTextField.cpfOrCnpj(
            controller: TextEditingController(),
            decoration: const InputDecoration(
              labelText: 'CPF ou CNPJ *',
              hintText: '000.000.000-00 ou 00.000.000/0000-00',
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTelefone(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Telefone'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Máscara: (00) 00000-0000 ou (00) 0000-0000',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: TrTextField.phone(
            controller: TextEditingController(),
            decoration: const InputDecoration(
              labelText: 'Telefone *',
              hintText: '(00) 00000-0000',
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEmail(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'E-mail'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Validação de formato de e-mail.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: TrTextField.email(
            controller: TextEditingController(),
            decoration: const InputDecoration(
              labelText: 'E-mail *',
              hintText: 'seu@email.com',
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSenha(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Senha'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Campo com toggle de visibilidade.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: TrTextField.password(
            controller: TextEditingController(),
            decoration: const InputDecoration(
              labelText: 'Senha *',
              hintText: 'Mínimo 8 caracteres',
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDemonstracao(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Demonstração de Validação'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Campos preenchidos com valores válidos.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Column(
            children: [
              TrTextField.cpf(
                controller: TextEditingController(text: '123.456.789-00'),
                decoration: const InputDecoration(labelText: 'CPF'),
              ),
              SizedBox(height: ds.spacing.md),
              TrTextField.cpfOrCnpj(
                controller: TextEditingController(text: '12.345.678/0001-90'),
                decoration: const InputDecoration(labelText: 'CNPJ'),
              ),
              SizedBox(height: ds.spacing.md),
              TrTextField.phone(
                controller: TextEditingController(text: '(11) 98765-4321'),
                decoration: const InputDecoration(labelText: 'Telefone'),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFactoriesDisponiveis(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Factories Disponíveis'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Resumo das factories de máscara.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Column(
            children: [
              _MaskInfoRow(
                factory: 'TrTextField.cpf()',
                mask: '000.000.000-00',
                use: 'CPF brasileiro',
                ds: ds,
              ),
              Divider(color: ds.colors.outlineVariant),
              _MaskInfoRow(
                factory: 'TrTextField.cpfOrCnpj()',
                mask: 'Automática',
                use: 'CPF ou CNPJ',
                ds: ds,
              ),
              Divider(color: ds.colors.outlineVariant),
              _MaskInfoRow(
                factory: 'TrTextField.phone()',
                mask: '(00) 00000-0000',
                use: 'Telefone brasileiro',
                ds: ds,
              ),
              Divider(color: ds.colors.outlineVariant),
              _MaskInfoRow(
                factory: 'TrTextField.email()',
                mask: 'Validação',
                use: 'E-mail',
                ds: ds,
              ),
              Divider(color: ds.colors.outlineVariant),
              _MaskInfoRow(
                factory: 'TrTextField.password()',
                mask: 'Toggle',
                use: 'Senha com visibilidade',
                ds: ds,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildUsoEmCodigo(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Uso em Código'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Exemplos de factories com máscara.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(ds.spacing.md),
          decoration: BoxDecoration(
            color: ds.colors.surfaceContainerHighest,
            borderRadius: ds.borderRadius.sm,
          ),
          child: const SelectableText(
            '// CPF\n'
            'TrTextField.cpf(\n'
            '  controller: _cpfController,\n'
            '  decoration: const InputDecoration(\n'
            '    labelText: "CPF *",\n'
            '  ),\n'
            ')\n\n'
            '// Telefone\n'
            'TrTextField.phone(\n'
            '  controller: _phoneController,\n'
            '  decoration: const InputDecoration(\n'
            '    labelText: "Telefone *",\n'
            '  ),\n'
            ')\n\n'
            '// Password com toggle\n'
            'TrTextField.password(\n'
            '  controller: _passwordController,\n'
            ')',
            style: TextStyle(fontFamily: 'monospace'),
          ),
        ),
      ],
    );
  }
}

class _MaskInfoRow extends StatelessWidget {
  final String factory;
  final String mask;
  final String use;
  final TrTheme ds;

  const _MaskInfoRow({
    required this.factory,
    required this.mask,
    required this.use,
    required this.ds,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.xs),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: ds.spacing.sm,
                vertical: ds.spacing.xxs,
              ),
              decoration: BoxDecoration(
                color: ds.colors.primaryContainer,
                borderRadius: ds.borderRadius.xs,
              ),
              child: Text(
                factory,
                style: ds.typography.labelSmall.copyWith(
                  fontFamily: 'monospace',
                  color: ds.colors.onPrimaryContainer,
                ),
              ),
            ),
          ),
          SizedBox(width: ds.spacing.sm),
          Expanded(
            flex: 2,
            child: Text(
              mask,
              style: ds.typography.bodySmall.copyWith(fontFamily: 'monospace'),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              use,
              style: ds.typography.bodySmall.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
