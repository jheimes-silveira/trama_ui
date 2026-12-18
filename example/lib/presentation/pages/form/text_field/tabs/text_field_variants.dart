import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Variantes da documentação de `TrTextField`.
final class TextFieldVariants extends ComponentVariantsTab<TrTextField> {
  /// Cria uma [TextFieldVariants].
  const TextFieldVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrTextField>> get variants => [
    DocumentationVariant<TrTextField>(
      name: 'Padrão com Limpeza (clearable)',
      description: 'Entrada de texto livre com botão de limpar integrado.',
      example: DocumentationExample<TrTextField>(
        title: 'Texto padrão',
        description: 'clearable: true.',
        componentBuilder: (context) => const TrTextField(
          label: Text('Razão social'),
          hint: 'Digite o nome da empresa',
          clearable: true,
        ),
      ),
    ),
    DocumentationVariant<TrTextField>(
      name: 'Máscara CPF (TrTextField.cpf)',
      description: 'Aplica formatação brasileira 000.000.000-00.',
      example: DocumentationExample<TrTextField>(
        title: 'CPF',
        description: 'Teclado numérico com máscara automática.',
        componentBuilder: (context) =>
            TrTextField.cpf(label: const Text('CPF')),
      ),
    ),
    DocumentationVariant<TrTextField>(
      name: 'Telefone (TrTextField.phone)',
      description: 'Formatação automática para fixo ou celular brasileiro.',
      example: DocumentationExample<TrTextField>(
        title: 'Telefone',
        description: 'Máscara (00) 00000-0000.',
        componentBuilder: (context) =>
            TrTextField.phone(label: const Text('WhatsApp')),
      ),
    ),
    DocumentationVariant<TrTextField>(
      name: 'Senha (TrTextField.password)',
      description: 'Oculta caracteres com botão para revelar/ocultar.',
      example: DocumentationExample<TrTextField>(
        title: 'Senha',
        description: 'obscureText: true e alternador de visibilidade.',
        componentBuilder: (context) =>
            TrTextField.password(label: const Text('Senha de acesso')),
      ),
    ),
    DocumentationVariant<TrTextField>(
      name: 'Multilinha (maxLines)',
      description: 'Área de texto expandida para observações ou descrições.',
      example: DocumentationExample<TrTextField>(
        title: 'Observações',
        description: 'minLines: 3, maxLines: 5.',
        componentBuilder: (context) => const TrTextField(
          label: Text('Observações internas'),
          hint: 'Adicione detalhes relevantes...',
          minLines: 3,
          maxLines: 5,
        ),
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Repouso',
      description: 'Fundo fillColor com borda borderColor.',
    ),
    StateItem(
      name: 'Focado',
      description:
          'Borda destacada em focusedBorderColor com focusedBorderWidth.',
    ),
    StateItem(
      name: 'Erro',
      description:
          'Borda em errorBorderColor e mensagem exibida abaixo do campo.',
    ),
    StateItem(
      name: 'Desabilitado / Somente leitura',
      description: 'Bloqueia edição com disabledFillColor e disabledTextStyle.',
    ),
  ];
}
