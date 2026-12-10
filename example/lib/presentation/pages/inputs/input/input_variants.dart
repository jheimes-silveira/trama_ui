import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for the input (`TrTextField`) documentation.
class InputVariantsPage extends StatefulWidget {
  /// Creates an [InputVariantsPage].
  const InputVariantsPage({super.key});

  @override
  State<InputVariantsPage> createState() => _InputVariantsPageState();
}

class _InputVariantsPageState extends State<InputVariantsPage> {
  final _nameController = TextEditingController();
  final _cpfController = TextEditingController();
  final _cpfCnpjController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _cpfController.dispose();
    _cpfCnpjController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'Input — Variantes',
      description:
          'Campos genéricos e construtores nomeados com máscaras brasileiras.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Campo Genérico e Estados',
            description: 'Texto simples, somente leitura e desabilitado.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  TrTextField(
                    controller: _nameController,
                    label: const Text('Nome completo'),
                    hint: 'Ex.: Ana Souza',
                    clearable: true,
                  ),
                  SizedBox(height: ds.spacing.md),
                  TrTextField(
                    label: const Text('Código'),
                    initialValue: 'Valor somente leitura',
                    readOnly: true,
                  ),
                  SizedBox(height: ds.spacing.md),
                  const TrTextField(
                    label: Text('Desabilitado'),
                    initialValue: 'Não editável',
                    enabled: false,
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Máscaras Brasileiras',
            description:
                'Construtores prontos para CPF, CNPJ, telefone e senha.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  TrTextField.cpf(
                    controller: _cpfController,
                    label: const Text('CPF'),
                  ),
                  SizedBox(height: ds.spacing.md),
                  TrTextField.cpfOrCnpj(
                    controller: _cpfCnpjController,
                    label: const Text('CPF ou CNPJ'),
                  ),
                  SizedBox(height: ds.spacing.md),
                  TrTextField.phone(
                    controller: _phoneController,
                    label: const Text('Telefone'),
                  ),
                  SizedBox(height: ds.spacing.md),
                  TrTextField.email(
                    controller: _emailController,
                    label: const Text('E-mail'),
                    hint: 'nome@empresa.com.br',
                  ),
                  SizedBox(height: ds.spacing.md),
                  TrTextField.password(
                    controller: _passwordController,
                    label: const Text('Senha'),
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Variantes',
            description: 'Construtores disponíveis.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'TrTextField()',
                  description: 'Campo genérico.',
                ),
                VariantItem(
                  name: 'TrTextField.cpf()',
                  description: 'Máscara de CPF.',
                ),
                VariantItem(
                  name: 'TrTextField.cpfOrCnpj()',
                  description: 'Máscara dinâmica CPF/CNPJ.',
                ),
                VariantItem(
                  name: 'TrTextField.phone()',
                  description: 'Telefone.',
                ),
                VariantItem(
                  name: 'TrTextField.email()',
                  description: 'E-mail.',
                ),
                VariantItem(
                  name: 'TrTextField.password()',
                  description: 'Senha com visibilidade alternável.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Onde usar e onde não usar',
            description: 'Diretrizes para campos de entrada.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Prefira construtores com máscara',
                  description: 'CPF, CNPJ, telefone e e-mail já trazem formatação e teclado adequados.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não compare com campos validados',
                  description:
                      'Para validação em formulários, use TrTextFormField.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
