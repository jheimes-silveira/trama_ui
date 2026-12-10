import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

/// Documentação de código do componente Input (TrTextField)
///
/// Esta página apresenta exemplos práticos de código para utilizar
/// o componente TrTextField em diferentes cenários.
///
/// ## URLs de Referência
/// - Visão Geral: ds/components/input?tab=visao-geral
/// - Código: ds/components/input?tab=codigos
/// - Acessibilidade: ds/components/input?tab=acessibilidade
/// - Storybook: ds/components/input?tab=storybook
class InputCodigoPage extends StatelessWidget {
  const InputCodigoPage({super.key});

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
          _buildBasicUsage(ds),
          SizedBox(height: ds.spacing.xl),
          _buildInputVariants(ds),
          SizedBox(height: ds.spacing.xl),
          _buildWithDecoration(ds),
          SizedBox(height: ds.spacing.xl),
          _buildFormIntegration(ds),
          SizedBox(height: ds.spacing.xl),
          _buildAdvancedExamples(ds),
        ],
      ),
    );
  }

  Widget _buildHeader(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Exemplos de Código',
          style: ds.typography.headlineMedium.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: ds.spacing.sm),
        Text(
          'Esta seção apresenta exemplos práticos de código para implementar '
          'e personalizar o componente TrTextField em diferentes cenários de uso.',
          style: ds.typography.bodyLarge.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildBasicUsage(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Uso Básico'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Exemplo simples de uso do TrTextField com um controller.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        _buildCodeBlock(ds, '''
// Controlador para gerenciar o valor do campo
final _nameController = TextEditingController();

// Uso básico do componente
TrTextField(
  controller: _nameController,
  decoration: const InputDecoration(
    labelText: 'Nome completo',
    hintText: 'Digite seu nome',
  ),
  onChanged: (value) {
    print('Valor alterado: \$value');
  },
);

// Não esqueça de descartar o controller quando não for mais necessário
@override
void dispose() {
  _nameController.dispose();
  super.dispose();
}
'''),
        SizedBox(height: ds.spacing.md),
        _buildLiveExample(
          ds,
          'Exemplo ao vivo',
          TrCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Nome completo', style: ds.typography.labelMedium),
                SizedBox(height: ds.spacing.xs),
                TrTextField(
                  controller: TextEditingController(),
                  decoration: const InputDecoration(
                    hintText: 'Digite seu nome',
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInputVariants(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Variantes de Input'),
        SizedBox(height: ds.spacing.md),
        Text(
          'O TrTextField oferece fábricas pré-configuradas para diferentes tipos de dados.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),

        // CPF
        _buildVariantSection(
          ds,
          'CPF',
          '''
final _cpfController = TextEditingController();

TrTextField.cpf(
  controller: _cpfController,
  decoration: const InputDecoration(
    labelText: 'CPF',
    hintText: '000.000.000-00',
  ),
);
''',
          TrCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('CPF', style: ds.typography.labelMedium),
                SizedBox(height: ds.spacing.xs),
                TrTextField.cpf(
                  controller: TextEditingController(),
                  decoration: const InputDecoration(hintText: '000.000.000-00'),
                ),
              ],
            ),
          ),
        ),

        // Telefone
        _buildVariantSection(
          ds,
          'Telefone',
          '''
final _phoneController = TextEditingController();

TrTextField.phone(
  controller: _phoneController,
  decoration: const InputDecoration(
    labelText: 'Telefone',
    hintText: '(00) 00000-0000',
  ),
);
''',
          TrCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Telefone', style: ds.typography.labelMedium),
                SizedBox(height: ds.spacing.xs),
                TrTextField.phone(
                  controller: TextEditingController(),
                  decoration: const InputDecoration(
                    hintText: '(00) 00000-0000',
                  ),
                ),
              ],
            ),
          ),
        ),

        // E-mail
        _buildVariantSection(
          ds,
          'E-mail',
          '''
final _emailController = TextEditingController();

TrTextField.email(
  controller: _emailController,
  decoration: const InputDecoration(
    labelText: 'E-mail',
    hintText: 'seu@email.com',
  ),
);
''',
          TrCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('E-mail', style: ds.typography.labelMedium),
                SizedBox(height: ds.spacing.xs),
                TrTextField.email(
                  controller: TextEditingController(),
                  decoration: const InputDecoration(hintText: 'seu@email.com'),
                ),
              ],
            ),
          ),
        ),

        // CPF ou CNPJ
        _buildVariantSection(
          ds,
          'CPF ou CNPJ',
          '''
final _documentController = TextEditingController();

TrTextField.cpfOrCnpj(
  controller: _documentController,
  decoration: const InputDecoration(
    labelText: 'CPF ou CNPJ',
  ),
);
''',
          TrCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('CPF ou CNPJ', style: ds.typography.labelMedium),
                SizedBox(height: ds.spacing.xs),
                TrTextField.cpfOrCnpj(controller: TextEditingController()),
              ],
            ),
          ),
        ),

        // Senha
        _buildVariantSection(
          ds,
          'Senha',
          '''
final _passwordController = TextEditingController();

TrTextField.password(
  controller: _passwordController,
  decoration: const InputDecoration(
    labelText: 'Senha',
    hintText: 'Mínimo 8 caracteres',
  ),
);
''',
          TrCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Senha', style: ds.typography.labelMedium),
                SizedBox(height: ds.spacing.xs),
                TrTextField.password(controller: TextEditingController()),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildVariantSection(
    TrTheme ds,
    String title,
    String code,
    Widget example,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: ds.typography.titleSmall.copyWith(fontWeight: FontWeight.bold),
        ),
        SizedBox(height: ds.spacing.sm),
        _buildCodeBlock(ds, code),
        SizedBox(height: ds.spacing.sm),
        _buildLiveExample(ds, 'Exemplo ao vivo', example),
        SizedBox(height: ds.spacing.lg),
      ],
    );
  }

  Widget _buildWithDecoration(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Decoração e Ícones'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Adicione ícones, textos de ajuda e outras decorações ao campo.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        _buildCodeBlock(ds, '''
// Campo com ícone à esquerda (prefixo)
TrTextField(
  controller: _searchController,
  decoration: InputDecoration(
    hintText: 'Pesquisar...',
    prefixIcon: TrIcon(TrIcons.search, size: 20),
  ),
);

// Campo com ícone à direita (sufixo)
TrTextField(
  controller: _emailController,
  decoration: InputDecoration(
    labelText: 'E-mail',
    suffixIcon: TrIcon(TrIcons.email, size: 20),
  ),
);

// Campo com texto de ajuda
TrTextField(
  controller: _cepController,
  decoration: const InputDecoration(
    labelText: 'CEP',
    hintText: '00000-000',
    helperText: 'Digite apenas números',
  ),
);

// Campo com contador de caracteres
TrTextField(
  controller: _bioController,
  maxLines: 3,
  maxLength: 200,
  decoration: const InputDecoration(
    labelText: 'Biografia',
    counterText: '0/200',
  ),
);
'''),
        SizedBox(height: ds.spacing.md),
        _buildLiveExample(
          ds,
          'Exemplo ao vivo',
          TrCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Pesquisar', style: ds.typography.labelMedium),
                SizedBox(height: ds.spacing.xs),
                TrTextField(
                  controller: TextEditingController(),
                  decoration: InputDecoration(
                    hintText: 'Pesquisar...',
                    prefixIcon: TrIcon(
                      TrIcons.search,
                      size: 20,
                      color: ds.colors.onSurfaceVariant,
                    ),
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                Text('Com texto de ajuda', style: ds.typography.labelMedium),
                SizedBox(height: ds.spacing.xs),
                TrTextField(
                  controller: TextEditingController(),
                  decoration: const InputDecoration(
                    labelText: 'CEP',
                    hintText: '00000-000',
                    helperText: 'Digite apenas números',
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFormIntegration(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Integração com Formulários'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Exemplos de como usar TrTextField em formulários com validação.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        _buildCodeBlock(ds, '''
// Exemplo com validação
class _MyFormState extends State<MyForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TrTextField(
            controller: _nameController,
            decoration: const InputDecoration(
              labelText: 'Nome',
 ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Por favor, insira seu nome';
              }
              return null;
            },
          ),
          TrTextField.email(
            controller: _emailController,
            decoration: const InputDecoration(
              labelText: 'E-mail',
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Por favor, insira seu e-mail';
              }
              if (!value.contains('@')) {
                return 'E-mail inválido';
              }
              return null;
            },
          ),
          TrButton(
            label: 'Enviar',
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                // Processar formulário
              }
            },
          ),
        ],
      ),
    );
  }
}
'''),
      ],
    );
  }

  Widget _buildAdvancedExamples(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Exemplos Avançados'),
        SizedBox(height: ds.spacing.md),

        // Estados
        _buildAdvancedSection(
          ds,
          'Estados do Campo',
          '''
// Campo desabilitado
TrTextField(
  controller: _disabledController,
  decoration: const InputDecoration(
    labelText: 'Campo bloqueado',
  ),
  enabled: false,
);

// Campo somente leitura
TrTextField(
  controller: _readOnlyController,
  decoration: const InputDecoration(
    labelText: 'Informação do sistema',
  ),
  readOnly: true,
);

// Campo com autofocus
TrTextField(
  controller: _firstFieldController,
  decoration: const InputDecoration(
    labelText: 'Primeiro campo',
  ),
  autofocus: true,
);

// Campo com texto multilinha
TrTextField(
  controller: _descriptionController,
  decoration: const InputDecoration(
    labelText: 'Descrição',
    hintText: 'Descreva em detalhes...',
  ),
  maxLines: 5,
);
''',
          TrCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Campo desabilitado', style: ds.typography.labelMedium),
                SizedBox(height: ds.spacing.xs),
                TrTextField(
                  controller: TextEditingController(text: 'Valor bloqueado'),
                  decoration: const InputDecoration(),
                  enabled: false,
                ),
                SizedBox(height: ds.spacing.md),
                Text('Campo multilinha', style: ds.typography.labelMedium),
                SizedBox(height: ds.spacing.xs),
                TrTextField(
                  controller: TextEditingController(),
                  decoration: const InputDecoration(
                    hintText: 'Descreva em detalhes...',
                  ),
                  maxLines: 3,
                ),
              ],
            ),
          ),
        ),

        // Actions
        _buildAdvancedSection(
          ds,
          'Com Ações',
          '''
// Campo com ação de limpar
TrTextField(
  controller: _searchController,
  decoration: InputDecoration(
    hintText: 'Pesquisar...',
    prefixIcon: TrIcon(TrIcons.search, size: 20),
    suffixIcon: _searchController.text.isNotEmpty
        ? TrIconButton(
            icon: TrIcons.close,
            onPressed: () {
              _searchController.clear();
            },
          )
        : null,
  ),
  onChanged: (value) {
    // Atualizar UI para mostrar/esconder botão de limpar
  },
);
''',
          TrCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Campo com ícone de ação',
                  style: ds.typography.labelMedium,
                ),
                SizedBox(height: ds.spacing.xs),
                TrTextField(
                  controller: TextEditingController(),
                  decoration: InputDecoration(
                    hintText: 'Pesquisar...',
                    prefixIcon: TrIcon(
                      TrIcons.search,
                      size: 20,
                      color: ds.colors.onSurfaceVariant,
                    ),
                    suffixIcon: TrIconButton(
                      icon: TrIcons.close,
                      onPressed: () {},
                      tooltip: 'Limpar',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAdvancedSection(
    TrTheme ds,
    String title,
    String code,
    Widget example,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: ds.typography.titleSmall.copyWith(fontWeight: FontWeight.bold),
        ),
        SizedBox(height: ds.spacing.sm),
        _buildCodeBlock(ds, code),
        SizedBox(height: ds.spacing.sm),
        _buildLiveExample(ds, 'Exemplo ao vivo', example),
        SizedBox(height: ds.spacing.lg),
      ],
    );
  }

  Widget _buildCodeBlock(TrTheme ds, String code) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: ds.colors.surfaceContainerHighest,
        borderRadius: ds.borderRadius.sm,
        border: Border.all(color: ds.colors.outlineVariant),
      ),
      child: SelectableText(
        code.trim(),
        style: ds.typography.bodySmall.copyWith(
          fontFamily: 'monospace',
          color: ds.colors.onSurface,
        ),
      ),
    );
  }

  Widget _buildLiveExample(TrTheme ds, String label, Widget example) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: ds.colors.surfaceVariant,
        borderRadius: ds.borderRadius.sm,
        border: Border.all(color: ds.colors.primary.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              TrIcon(TrIcons.play, size: 16, color: ds.colors.primary),
              SizedBox(width: ds.spacing.xs),
              Text(
                label,
                style: ds.typography.labelSmall.copyWith(
                  color: ds.colors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: ds.spacing.md),
          example,
        ],
      ),
    );
  }

  Widget _buildSectionTitle(TrTheme ds, String title) {
    return Text(
      title,
      style: ds.typography.titleLarge.copyWith(fontWeight: FontWeight.bold),
    );
  }
}
