import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrTextField] (incluindo máscaras brasileiras).
class TextFieldVariantsPage extends StatefulWidget {
  /// Creates a [TextFieldVariantsPage].
  const TextFieldVariantsPage({super.key});

  @override
  State<TextFieldVariantsPage> createState() => _TextFieldVariantsPageState();
}

class _TextFieldVariantsPageState extends State<TextFieldVariantsPage> {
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
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrTextField — Variantes',
      description:
          'Construtores nomeados com máscaras brasileiras e estados especiais.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Máscaras Brasileiras',
            description: 'Construtores que aplicam máscaras prontas.',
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
            description: 'Construtores disponíveis em TrTextField.',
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
                  description: 'Máscara dinâmica de CPF/CNPJ.',
                ),
                VariantItem(
                  name: 'TrTextField.phone()',
                  description: 'Máscara de telefone.',
                ),
                VariantItem(
                  name: 'TrTextField.email()',
                  description: 'E-mail.',
                ),
                VariantItem(
                  name: 'TrTextField.password()',
                  description: 'Senha com alternância de visibilidade.',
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
                  title: 'Não use máscara para valores livres',
                  description: 'Campos genéricos devem usar o construtor padrão sem formatação.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
