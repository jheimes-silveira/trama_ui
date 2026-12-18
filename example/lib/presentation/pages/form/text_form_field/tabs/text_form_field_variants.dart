import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Variantes da documentação de `TrTextFormField`.
final class TextFormFieldVariants
    extends ComponentVariantsTab<TrTextFormField> {
  /// Cria uma [TextFormFieldVariants].
  const TextFormFieldVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrTextFormField>> get variants => [
    DocumentationVariant<TrTextFormField>(
      name: 'Validação Ativa (autovalidateMode: always)',
      description: 'Demonstra o estado de erro renderizado pelo FormField.',
      example: DocumentationExample<TrTextFormField>(
        title: 'Erro via validator',
        description: 'Exibe mensagem vermelha automaticamente.',
        componentBuilder: (context) => TrTextFormField(
          label: const Text('CNPJ'),
          hint: '00.000.000/0000-00',
          autovalidateMode: AutovalidateMode.always,
          validator: (v) =>
              (v == null || v.isEmpty) ? 'CNPJ é obrigatório' : null,
        ),
      ),
    ),
    DocumentationVariant<TrTextFormField>(
      name: 'Senha com Alternador',
      description: 'Oculta texto com botão para alternar visibilidade.',
      example: DocumentationExample<TrTextFormField>(
        title: 'Campo de senha',
        description: 'obscureText + showPasswordVisibilityToggle.',
        componentBuilder: (context) => TrTextFormField(
          label: const Text('Senha'),
          obscureText: true,
          showPasswordVisibilityToggle: true,
        ),
      ),
    ),
    DocumentationVariant<TrTextFormField>(
      name: 'Somente Leitura / Desabilitado',
      description: 'Bloqueia edição mantendo o valor visível no formulário.',
      example: DocumentationExample<TrTextFormField>(
        title: 'Campo desabilitado',
        description: 'enabled: false.',
        componentBuilder: (context) => TrTextFormField(
          label: const Text('ID da conta'),
          initialValue: 'ACC-90421',
          enabled: false,
        ),
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Válido / Repouso',
      description: 'Herda todos os estados visuais de TrTextField.',
    ),
    StateItem(
      name: 'Erro de FormField',
      description: 'Quando validator retorna mensagem, exibe texto em colors.error e borda de erro.',
    ),
    StateItem(
      name: 'Resetado',
      description: 'Ao chamar FormState.reset(), restaura o texto do controller para initialValue.',
    ),
  ];
}
