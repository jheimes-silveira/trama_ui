import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrTextFormField`.
final class TextFormFieldAccessibility
    extends ComponentAccessibilityTab<TrTextFormField> {
  /// Cria uma [TextFormFieldAccessibility].
  const TextFormFieldAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '3.3.1',
      title: 'Identificação de Erro',
      description:
          'Renderiza field.errorText em colors.error abaixo do campo quando '
          'a validação do FormField falha.',
    ),
    DocumentationWcagRule(
      criterion: '3.3.3',
      title: 'Sugestão de Erro',
      description:
          'Permite mensagens descritivas no validator que orientam como '
          'corrigir o valor informado.',
    ),
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'Encaminha semanticsLabel e rótulos de TrLabel ao TrTextField '
          'subjacente.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrTextFormField>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrTextFormField>(
      type: DoAndDontType.do_,
      title: 'Retorne mensagens claras e específicas no validator',
      description:
          'Explique o formato esperado para que usuários de leitor de tela '
          'corrijam o erro na primeira tentativa.',
      example: DocumentationExample<TrTextFormField>(
        title: 'Erro descritivo',
        description: 'Mensagem específica sobre o requisito.',
        componentBuilder: (context) => TrTextFormField(
          label: const Text('Código postal (CEP)'),
          autovalidateMode: AutovalidateMode.always,
          validator: (v) => (v == null || v.length < 8)
              ? 'Informe os 8 dígitos do CEP'
              : null,
        ),
      ),
    ),
    DocumentationDoAndDont<TrTextFormField>(
      type: DoAndDontType.do_,
      title: 'Informe description para regras de preenchimento antes do erro',
      description: 'Prevenir erros é mais acessível do que apenas reportá-los após o envio.',
      code: '''
TrTextFormField(
  label: const Text('Senha'),
  description: const Text('Use pelo menos 8 caracteres e 1 número'),
  obscureText: true,
  showPasswordVisibilityToggle: true,
)''',
    ),
    DocumentationDoAndDont<TrTextFormField>(
      type: DoAndDontType.dont_,
      title: 'Não use apenas mudança de cor sem texto no validator',
      description: 'Sempre retorne uma mensagem textual não vazia quando o campo for inválido.',
      code: '''
// Evite retornar '' (string vazia) no validator.''',
    ),
    DocumentationDoAndDont<TrTextFormField>(
      type: DoAndDontType.dont_,
      title: 'Não omita label em campos obrigatórios de formulário',
      description:
          'Sem label, o usuário perde referência de qual campo gerou o erro.',
      code: '''
// Sempre informe label: const Text('Campo')''',
    ),
  ];
}
