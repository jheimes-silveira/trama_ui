import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrTextField`.
final class TextFieldAccessibility
    extends ComponentAccessibilityTab<TrTextField> {
  /// Cria uma [TextFieldAccessibility].
  const TextFieldAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '3.3.2',
      title: 'Rótulos ou Instruções',
      description:
          'Integra TrLabel para associar label, description e error ao campo '
          'de entrada de forma consistente.',
    ),
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'Suporta semanticsLabel e expõe controles acessíveis para limpar '
          'texto e alternar visibilidade de senha via TrLocalizations.',
    ),
    DocumentationWcagRule(
      criterion: '2.4.7',
      title: 'Foco Visível',
      description:
          'Aplica focusedBorderColor e focusedBorderWidth mais espesso ao '
          'receber foco por teclado.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrTextField>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrTextField>(
      type: DoAndDontType.do_,
      title: 'Forneça label visível ou semanticsLabel em todos os campos',
      description:
          'Garante que leitores de tela identifiquem o propósito do campo '
          'mesmo após preenchido.',
      example: DocumentationExample<TrTextField>(
        title: 'Campo com rótulo e instrução',
        description: 'Label persistente e description auxiliar.',
        componentBuilder: (context) => TrTextField.email(
          label: const Text('E-mail de recuperação'),
          description: const Text('Usado apenas para redefinir sua senha'),
        ),
      ),
    ),
    DocumentationDoAndDont<TrTextField>(
      type: DoAndDontType.do_,
      title: 'Escreva mensagens de erro específicas e acionáveis',
      description:
          'Informe exatamente o que corrigir (ex.: "Informe 11 dígitos") em '
          'vez de mensagens genéricas como "Inválido".',
      code: '''
TrTextField.cpf(
  label: const Text('CPF'),
  error: const Text('Informe os 11 dígitos do CPF sem letras'),
)''',
    ),
    DocumentationDoAndDont<TrTextField>(
      type: DoAndDontType.dont_,
      title: 'Não desative o alternador de visibilidade em senhas longas',
      description:
          'Permitir conferir a senha digitada reduz erros para usuários com '
          'dificuldades motoras ou cognitivas.',
      code: '''
// Prefira TrTextField.password() que já habilita o botão de visibilidade.''',
    ),
    DocumentationDoAndDont<TrTextField>(
      type: DoAndDontType.dont_,
      title: 'Não use cores de baixo contraste em hintTextStyle ou errorBorderColor',
      description:
          'Preserve os tokens semânticos de TrTheme para manter legibilidade.',
      code: '''
// Use TrTextFieldStyle.inherit(theme) como base.''',
    ),
  ];
}
