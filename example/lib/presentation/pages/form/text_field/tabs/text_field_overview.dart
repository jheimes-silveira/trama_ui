import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Visão Geral da documentação de `TrTextField`.
final class TextFieldOverview extends ComponentOverviewTab<TrTextField> {
  /// Cria uma [TextFieldOverview].
  const TextFieldOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _TextFieldPlayground();

  @override
  List<DocumentationDoAndDont<TrTextField>> get usageDoAndDont => [
    DocumentationDoAndDont<TrTextField>(
      type: DoAndDontType.do_,
      title:
          'Use os construtores de domínio para CPF, telefone, e-mail e senha',
      description:
          'Configuram automaticamente teclado, máscaras brasileiras e '
          'alternância de visibilidade de senha.',
      example: DocumentationExample<TrTextField>(
        title: 'Campo de CPF pronto',
        description: 'Máscara 000.000.000-00 e teclado numérico.',
        componentBuilder: (context) =>
            TrTextField.cpf(label: const Text('CPF'), clearable: true),
      ),
    ),
    DocumentationDoAndDont<TrTextField>(
      type: DoAndDontType.do_,
      title: 'Combine label com hint de exemplo do formato esperado',
      description:
          'O rótulo permanece visível após a digitação enquanto o hint mostra '
          'um exemplo realista.',
      example: DocumentationExample<TrTextField>(
        title: 'E-mail corporativo',
        description: 'Rótulo fixo + placeholder de exemplo.',
        componentBuilder: (context) => TrTextField.email(
          label: const Text('E-mail corporativo'),
          hint: 'nome@empresa.com.br',
        ),
      ),
    ),
    DocumentationDoAndDont<TrTextField>(
      type: DoAndDontType.do_,
      title: 'Use clearable em campos de busca ou filtro rápido',
      description: 'Exibe botão de limpeza apenas quando há texto digitado.',
      code: '''
TrTextField(
  label: const Text('Código do pedido'),
  hint: 'Ex.: PED-4821',
  clearable: true,
  onChanged: (value) => _filterOrders(value),
)''',
    ),
    DocumentationDoAndDont<TrTextField>(
      type: DoAndDontType.dont_,
      title: 'Não forneça controller e initialValue simultaneamente',
      description:
          'TrTextField dispara assert quando ambos são informados juntos.',
      code: '''
// Incorreto: dispara assert
TrTextField(controller: _ctrl, initialValue: 'texto')''',
    ),
    DocumentationDoAndDont<TrTextField>(
      type: DoAndDontType.dont_,
      title: 'Não use apenas hint sem label em formulários extensos',
      description:
          'Assim que o usuário digita, o hint desaparece e o campo perde '
          'identificação visual.',
      code: '''
// Sempre informe label: const Text('Nome completo')''',
    ),
    DocumentationDoAndDont<TrTextField>(
      type: DoAndDontType.dont_,
      title:
          'Não use TrTextField diretamente quando precisar de Form.validate()',
      description:
          'Para integração nativa com Form, validator e onSaved, utilize '
          'TrTextFormField.',
      code: '''
// Dentro de Form, prefira TrTextFormField com validator.''',
    ),
  ];

  @override
  List<DocumentationExample<TrTextField>> get realExamples => [
    DocumentationExample<TrTextField>(
      title: 'Login — E-mail Corporativo',
      description: 'Teclado de e-mail com autocorreção desativada.',
      componentBuilder: (context) => TrTextField.email(
        label: const Text('E-mail'),
        hint: 'ana.silva@trama.dev',
        clearable: true,
      ),
    ),
    DocumentationExample<TrTextField>(
      title: 'Autenticação — Senha com Alternador de Visibilidade',
      description: 'TrTextField.password com texto oculto e botão de olho.',
      componentBuilder: (context) => TrTextField.password(
        label: const Text('Senha'),
        hint: 'Mínimo de 8 caracteres',
      ),
    ),
    DocumentationExample<TrTextField>(
      title: 'Cadastro — CPF com Validação de Erro',
      description: 'Exibe borda de erro e mensagem orientando a correção.',
      componentBuilder: (context) => TrTextField.cpf(
        label: const Text('CPF do titular'),
        initialValue: '123.456.789-00',
        error: const Text('CPF inválido. Verifique os dígitos informados.'),
      ),
    ),
  ];
}

class _TextFieldPlayground extends StatefulWidget {
  const _TextFieldPlayground();

  @override
  State<_TextFieldPlayground> createState() => _TextFieldPlaygroundState();
}

class _TextFieldPlaygroundState extends State<_TextFieldPlayground> {
  String _value = '';

  @override
  Widget build(BuildContext context) {
    return TrTextField(
      label: const Text('Nome do projeto'),
      hint: 'Ex.: Portal do Cliente',
      description: Text('Caracteres digitados: ${_value.length}'),
      clearable: true,
      onChanged: (v) => setState(() => _value = v),
    );
  }
}
