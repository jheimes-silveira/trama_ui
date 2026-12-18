import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Variantes da documentação de `TrTextField` (Input).
final class InputVariants extends ComponentVariantsTab<TrTextField> {
  /// Cria uma [InputVariants].
  const InputVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrTextField>> get variants => [
    DocumentationVariant<TrTextField>(
      name: 'Padrão (TrTextField)',
      description:
          'Campo de texto genérico com rótulo, placeholder, descrição auxiliar '
          'e suporte opcional a botão de limpeza.',
      example: DocumentationExample<TrTextField>(
        title: 'Nome completo',
        description: 'Entrada padrão para cadastro de usuário.',
        componentBuilder: (_) => const TrTextField(
          label: Text('Nome completo'),
          hint: 'Ex.: Ana Beatriz Costa',
          clearable: true,
        ),
      ),
    ),
    DocumentationVariant<TrTextField>(
      name: 'CPF (TrTextField.cpf)',
      description:
          'Aplica teclado numérico e máscara brasileira 000.000.000-00 '
          'automaticamente.',
      example: DocumentationExample<TrTextField>(
        title: 'CPF do comprador',
        description: 'Máscara de CPF no checkout.',
        componentBuilder: (_) =>
            TrTextField.cpf(label: const Text('CPF'), clearable: true),
      ),
    ),
    DocumentationVariant<TrTextField>(
      name: 'Telefone (TrTextField.phone)',
      description:
          'Teclado telefônico e máscara brasileira (00) 00000-0000 para '
          'celulares e fixos.',
      example: DocumentationExample<TrTextField>(
        title: 'Celular para contato',
        description: 'Máscara de telefone brasileiro.',
        componentBuilder: (_) =>
            TrTextField.phone(label: const Text('Telefone'), clearable: true),
      ),
    ),
    DocumentationVariant<TrTextField>(
      name: 'E-mail (TrTextField.email)',
      description:
          'Configura TextInputType.emailAddress sem autocorreção para evitar '
          'erros de digitação em domínios.',
      example: DocumentationExample<TrTextField>(
        title: 'E-mail de acesso',
        description: 'Entrada otimizada para endereços de e-mail.',
        componentBuilder: (_) => TrTextField.email(
          label: const Text('E-mail'),
          hint: 'usuario@empresa.com.br',
        ),
      ),
    ),
    DocumentationVariant<TrTextField>(
      name: 'CPF ou CNPJ (TrTextField.cpfOrCnpj)',
      description:
          'Alterna dinamicamente a máscara entre CPF (11 dígitos) e CNPJ '
          '(14 dígitos) durante a digitação.',
      example: DocumentationExample<TrTextField>(
        title: 'Documento fiscal',
        description: 'Aceita pessoa física ou jurídica no mesmo campo.',
        componentBuilder: (_) =>
            TrTextField.cpfOrCnpj(label: const Text('CPF ou CNPJ')),
      ),
    ),
    DocumentationVariant<TrTextField>(
      name: 'Senha (TrTextField.password)',
      description:
          'Oculta o conteúdo por padrão e exibe botão integrado para alternar '
          'a visibilidade da senha.',
      example: DocumentationExample<TrTextField>(
        title: 'Senha da conta',
        description: 'Alternância nativa de visibilidade.',
        componentBuilder: (_) => TrTextField.password(
          label: const Text('Senha'),
          hint: 'Digite sua senha',
        ),
      ),
    ),
    DocumentationVariant<TrTextField>(
      name: 'Multilinha e Estilo Customizado',
      description:
          'Suporte a múltiplas linhas (minLines/maxLines) e personalização via '
          'TrTextFieldStyle.inherit(theme).copyWith(...).',
      example: DocumentationExample<TrTextField>(
        title: 'Observações do pedido',
        description: 'Área de texto com 3 linhas e borda customizada.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrTextField(
            label: const Text('Observações de entrega'),
            hint: 'Ex.: Deixar na portaria após as 18h',
            minLines: 3,
            maxLines: 4,
            style: TrTextFieldStyle.inherit(ds)
                .copyWith(borderRadius: ds.borderRadius.lg),
          );
        },
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Focado',
      description:
          'Borda destaca com focusedBorderColor (colors.primary) e '
          'focusedBorderWidth.',
    ),
    StateItem(
      name: 'Erro',
      description:
          'Quando error não é nulo, a borda assume errorBorderColor '
          '(colors.error) e exibe a mensagem abaixo via TrLabel.',
    ),
    StateItem(
      name: 'Somente leitura (readOnly)',
      description:
          'Permite focar e selecionar texto, mas bloqueia alterações e oculta '
          'o botão de limpar.',
    ),
    StateItem(
      name: 'Desabilitado (enabled: false)',
      description:
          'Aplica disabledFillColor, disabledBorderColor e disabledTextStyle, '
          'impedindo foco e edição.',
    ),
  ];
}
