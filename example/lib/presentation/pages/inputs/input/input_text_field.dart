import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';

class InputTextFieldPage extends StatelessWidget {
  const InputTextFieldPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final controller = TextEditingController();

    return SingleChildScrollView(
      padding: EdgeInsets.all(ds.spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(ds),
          SizedBox(height: ds.spacing.xl),
          _buildBasicUsage(ds, controller),
          SizedBox(height: ds.spacing.xl),
          _buildStates(ds),
          SizedBox(height: ds.spacing.xl),
          _buildVariants(ds),
          SizedBox(height: ds.spacing.xl),
          _buildMultiline(ds),
          SizedBox(height: ds.spacing.xl),
          _buildFactories(ds),
          SizedBox(height: ds.spacing.xl),
          _buildProps(ds),
          SizedBox(height: ds.spacing.xl),
          _buildStateList(ds),
          SizedBox(height: ds.spacing.xl),
          _buildDoAndDonts(ds),
          SizedBox(height: ds.spacing.xl),
          _buildCodeExample(ds),
        ],
      ),
    );
  }

  Widget _buildHeader(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'TextField',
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
          'Campo de texto com factories para tipos comuns. Prefira sempre TextField sobre TextField cru do Flutter.',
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

  Widget _buildBasicUsage(TrTheme ds, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Uso Básico'),
        SizedBox(height: ds.spacing.md),
        Text(
          'TextField padrão com controller.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: TrTextField(
            controller: controller,
            decoration: const InputDecoration(
              labelText: 'Nome completo *',
              hintText: 'Digite seu nome',
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStates(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Estados'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Normal, focus, error e disabled.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Column(
            children: [
              TrTextField(
                controller: TextEditingController(),
                decoration: const InputDecoration(
                  labelText: 'Normal',
                  hintText: 'Campo normal',
                ),
              ),
              SizedBox(height: ds.spacing.md),
              TrTextField(
                controller: TextEditingController(),
                decoration: const InputDecoration(
                  labelText: 'Com erro',
                  hintText: 'Campo inválido',
                  errorText: 'Este campo é obrigatório',
                ),
              ),
              SizedBox(height: ds.spacing.md),
              TrTextField(
                controller: TextEditingController(text: 'Valor desabilitado'),
                decoration: const InputDecoration(labelText: 'Disabled'),
                enabled: false,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildVariants(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Variantes de InputDecoration'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Diferentes configurações de decoration.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Column(
            children: [
              TrTextField(
                controller: TextEditingController(),
                decoration: InputDecoration(
                  labelText: 'Com ícone prefix',
                  prefixIcon: TrIcon(TrIcons.account, size: 20),
                ),
              ),
              SizedBox(height: ds.spacing.md),
              TrTextField(
                controller: TextEditingController(),
                decoration: InputDecoration(
                  labelText: 'Com ícone suffix',
                  suffixIcon: TrIcon(TrIcons.visibilityOff, size: 20),
                ),
              ),
              SizedBox(height: ds.spacing.md),
              TrTextField(
                controller: TextEditingController(),
                decoration: const InputDecoration(
                  labelText: 'Com helper text',
                  helperText: 'Digite seu nome completo',
                ),
              ),
              SizedBox(height: ds.spacing.md),
              TrTextField(
                controller: TextEditingController(),
                decoration: const InputDecoration(
                  labelText: 'Com counter',
                  counterText: '0/100',
                ),
                maxLength: 100,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMultiline(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Multilinha'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Campo de texto com múltiplas linhas.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: TrTextField(
            controller: TextEditingController(),
            decoration: const InputDecoration(
              labelText: 'Descrição',
              hintText: 'Digite uma descrição...',
            ),
            maxLines: 4,
          ),
        ),
      ],
    );
  }

  Widget _buildFactories(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Factories'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Factories disponíveis para tipos comuns.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: TrTextField.cpf(
                      controller: TextEditingController(),
                      decoration: const InputDecoration(labelText: 'CPF'),
                    ),
                  ),
                  SizedBox(width: ds.spacing.md),
                  Expanded(
                    child: TrTextField.cpfOrCnpj(
                      controller: TextEditingController(),
                      decoration: const InputDecoration(labelText: 'CNPJ'),
                    ),
                  ),
                ],
              ),
              SizedBox(height: ds.spacing.md),
              Row(
                children: [
                  Expanded(
                    child: TrTextField.phone(
                      controller: TextEditingController(),
                      decoration: const InputDecoration(labelText: 'Telefone'),
                    ),
                  ),
                  SizedBox(width: ds.spacing.md),
                  Expanded(
                    child: TrTextField.email(
                      controller: TextEditingController(),
                      decoration: const InputDecoration(labelText: 'E-mail'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildProps(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Propriedades'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Principais propriedades do TextField.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        const PropDefinition(
          name: 'controller',
          type: 'TextEditingController',
          required: true,
          description: 'Controller para gerenciar o texto.',
        ),
        const PropDefinition(
          name: 'decoration',
          type: 'InputDecoration',
          required: true,
          description: 'Configuração visual do campo.',
        ),
        const PropDefinition(
          name: 'enabled',
          type: 'bool',
          defaultValue: 'true',
          description: 'Controla se o campo está ativo.',
        ),
        const PropDefinition(
          name: 'maxLength',
          type: 'int',
          description: 'Limite máximo de caracteres.',
        ),
        const PropDefinition(
          name: 'maxLines',
          type: 'int',
          defaultValue: '1',
          description: 'Número máximo de linhas.',
        ),
        const PropDefinition(
          name: 'keyboardType',
          type: 'TextInputType',
          description: 'Tipo de teclado a exibir.',
        ),
        const PropDefinition(
          name: 'validator',
          type: 'String? Function(String?)',
          description: 'Função de validação do campo.',
        ),
      ],
    );
  }

  Widget _buildStateList(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Estados'),
        SizedBox(height: ds.spacing.md),
        Text('Estados visuais do componente.', style: ds.typography.bodyMedium),
        SizedBox(height: ds.spacing.md),
        const StateList(
          states: [
            StateItem(
              name: 'default',
              description: 'Estado normal do campo, pronto para entrada.',
            ),
            StateItem(
              name: 'focused',
              description: 'Campo em foco, borda destacada em primary.',
            ),
            StateItem(
              name: 'error',
              description: 'Campo com erro, borda e texto em error color.',
            ),
            StateItem(
              name: 'disabled',
              description: 'Campo desabilitado, opacidade reduzida.',
            ),
            StateItem(
              name: 'readOnly',
              description: 'Campo apenas leitura, não editável.',
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDoAndDonts(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, "Do's and Don'ts"),
        SizedBox(height: ds.spacing.md),
        Text(
          'Boas práticas e práticas a evitar.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        DoAndDontList(
          items: [
            DoAndDontItem(
              type: DoAndDontType.do_,
              title: 'Use máscaras com factories',
              description:
                  'Para dados formatados como CPF, CNPJ, telefone, use as factories do TextField (TrTextField.cpf(), .phone(), etc.) para garantir consistência.',
              code: '''// Correto - usando factory
TrTextField.cpf(
  controller: _cpfController,
  decoration: const InputDecoration(labelText: 'CPF'),
)

// Incorreto - usando máscara manual
TextField(
  controller: _cpfController,
  inputFormatters: [MaskTextInputFormatter(...)],
)''',
            ),
            DoAndDontItem(
              type: DoAndDontType.do_,
              title: 'Valide campos obrigatórios',
              description:
                  'Marque campos obrigatórios com * no labelText e use validação inline com validator.',
              code: '''// Correto
TrTextField(
  controller: _nameController,
  decoration: const InputDecoration(
    labelText: 'Nome completo *',
  ),
  validator: (value) {
    if (value == null || value.isEmpty) {
      return 'Este campo é obrigatório';
    }
    return null;
  },
)''',
            ),
            DoAndDontItem(
              type: DoAndDontType.dont_,
              title: 'Não use TextField cru do Flutter',
              description:
                  'Sempre prefira TrTextField sobre TextField para manter consistência visual com o Design System.',
              code: '''// Incorreto - TextField cru
TextField(
  decoration: InputDecoration(
    labelText: 'Nome',
  ),
)

// Correto - TrTextField
TrTextField(
  decoration: const InputDecoration(
    labelText: 'Nome',
  ),
)''',
            ),
            DoAndDontItem(
              type: DoAndDontType.dont_,
              title: 'Não omita labels descritivos',
              description:
                  'Sempre forneça labelText e hintText claros para orientar o usuário.',
              code: '''// Incorreto - sem label
TrTextField(
  controller: _controller,
  decoration: const InputDecoration(),
)

// Correto - com label e hint
TrTextField(
  controller: _controller,
  decoration: const InputDecoration(
    labelText: 'Endereço de e-mail',
    hintText: 'seu@email.com',
  ),
)''',
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCodeExample(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Código de Exemplo'),
        SizedBox(height: ds.spacing.md),
        Text('Exemplos completos de uso.', style: ds.typography.bodyMedium),
        SizedBox(height: ds.spacing.md),
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(ds.spacing.md),
          decoration: BoxDecoration(
            color: ds.colors.surfaceContainerHighest,
            borderRadius: ds.borderRadius.sm,
          ),
          child: const SelectableText(
            '// Básico\n'
            'TrTextField(\n'
            '  controller: _nameController,\n'
            '  decoration: const InputDecoration(\n'
            '    labelText: "Nome completo *",\n'
            '  ),\n'
            ')\n\n'
            '// Com CPF\n'
            'TrTextField.cpf(\n'
            '  controller: _cpfController,\n'
            '  decoration: const InputDecoration(\n'
            '    labelText: "CPF",\n'
            '  ),\n'
            ')\n\n'
            '// Com telefone\n'
            'TrTextField.phone(\n'
            '  controller: _phoneController,\n'
            '  decoration: const InputDecoration(\n'
            '    labelText: "Telefone",\n'
            '  ),\n'
            ')',
            style: TextStyle(fontFamily: 'monospace'),
          ),
        ),
      ],
    );
  }
}
