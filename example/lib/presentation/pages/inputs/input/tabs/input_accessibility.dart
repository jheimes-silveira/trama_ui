import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrTextField` (Input).
final class InputAccessibility extends ComponentAccessibilityTab<TrTextField> {
  /// Cria uma [InputAccessibility].
  const InputAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '1.3.1',
      title: 'Informações e Relações',
      description:
          'Integra TrLabel para associar visual e semanticamente rótulo, '
          'descrição auxiliar e mensagem de erro ao campo de texto.',
    ),
    DocumentationWcagRule(
      criterion: '3.3.1',
      title: 'Identificação de Erro',
      description:
          'Quando error é informado, destaca a borda com colors.error e '
          'apresenta a mensagem textual descritiva abaixo do campo.',
    ),
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'Suporta semanticsLabel explícito e expõe rótulos localizados nos '
          'botões internos de limpar e alternar visibilidade de senha.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrTextField>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrTextField>(
      type: DoAndDontType.do_,
      title: 'Informe semanticsLabel quando o campo não tiver label visível',
      description:
          'Em barras compactas onde o rótulo visual é omitido, o '
          'semanticsLabel garante que leitores de tela anunciem o propósito do campo.',
      example: DocumentationExample<TrTextField>(
        title: 'Campo sem rótulo visual com semanticsLabel',
        description: 'Acessível para leitores de tela mesmo sem label.',
        componentBuilder: (_) => const TrTextField(
          hint: '00000-000',
          semanticsLabel: 'CEP de entrega',
        ),
      ),
    ),
    DocumentationDoAndDont<TrTextField>(
      type: DoAndDontType.do_,
      title: 'Escreva mensagens de erro específicas e acionáveis',
      description:
          'Em vez de apenas colorir a borda de vermelho, informe exatamente '
          'como corrigir o valor no parâmetro error.',
      example: DocumentationExample<TrTextField>(
        title: 'Erro descritivo',
        description: 'Explica o formato esperado ao usuário.',
        componentBuilder: (_) => TrTextField.cpf(
          label: const Text('CPF'),
          initialValue: '123.456',
          error: const Text('CPF incompleto. Informe os 11 dígitos.'),
        ),
      ),
    ),
    DocumentationDoAndDont<TrTextField>(
      type: DoAndDontType.dont_,
      title: 'Não sinalize erro apenas alterando a cor da borda',
      description:
          'Usuários com daltonismo ou leitores de tela não percebem um erro '
          'sem texto explicativo em error.',
      code: '''
// Evite sinalizar erro apenas via cor no style:
TrTextField(
  style: TrTextFieldStyle.inherit(ds).copyWith(
    borderColor: ds.colors.error,
  ),
)''',
    ),
    DocumentationDoAndDont<TrTextField>(
      type: DoAndDontType.dont_,
      title: 'Não bloqueie a alternância de visibilidade em senhas longas',
      description:
          'Permitir conferir a senha digitada (showPasswordVisibilityToggle) '
          'reduz erros de digitação, especialmente para usuários com baixa visão.',
      code: '''
// Prefira TrTextField.password() em vez de obscureText isolado
// sem botão de visibilidade.
const TrTextField(
  label: Text('Senha'),
  obscureText: true,
)''',
    ),
  ];
}
