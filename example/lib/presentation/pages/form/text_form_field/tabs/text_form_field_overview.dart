import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Visão Geral da documentação de `TrTextFormField`.
final class TextFormFieldOverview
    extends ComponentOverviewTab<TrTextFormField> {
  /// Cria uma [TextFormFieldOverview].
  const TextFormFieldOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) =>
      const _TextFormFieldPlayground();

  @override
  List<DocumentationDoAndDont<TrTextFormField>> get usageDoAndDont => [
    DocumentationDoAndDont<TrTextFormField>(
      type: DoAndDontType.do_,
      title: 'Use TrTextFormField dentro de Form com validator e onSaved',
      description:
          'Centraliza validação síncrona, limpeza de estado (reset) e '
          'salvamento coordenado pelo GlobalKey<FormState>.',
      example: DocumentationExample<TrTextFormField>(
        title: 'Campo validado por Form',
        description:
            'Exibe erro automaticamente quando validator retorna texto.',
        componentBuilder: (context) => TrTextFormField(
          label: const Text('E-mail'),
          hint: 'nome@empresa.com.br',
          autovalidateMode: AutovalidateMode.onUserInteraction,
          validator: (v) => (v == null || !v.contains('@'))
              ? 'Informe um e-mail válido'
              : null,
        ),
      ),
    ),
    DocumentationDoAndDont<TrTextFormField>(
      type: DoAndDontType.do_,
      title: 'Prefira AutovalidateMode.onUserInteraction para feedback progressivo',
      description:
          'Evita mostrar erros antes de o usuário começar a digitar e limpa '
          'a mensagem assim que o valor se torna válido.',
      example: DocumentationExample<TrTextFormField>(
        title: 'Validação sob interação',
        description: 'Feedback imediato após edição.',
        componentBuilder: (context) => TrTextFormField(
          label: const Text('Nome do workspace'),
          hint: 'Ex.: Time Produto',
          autovalidateMode: AutovalidateMode.onUserInteraction,
          validator: (v) => (v == null || v.trim().length < 3)
              ? 'Mínimo de 3 caracteres'
              : null,
        ),
      ),
    ),
    DocumentationDoAndDont<TrTextFormField>(
      type: DoAndDontType.do_,
      title: 'Use onSaved para coletar valores apenas quando validate() retornar true',
      description:
          'Separa validação de persistência em formulários com vários campos.',
      code: '''
if (_formKey.currentState!.validate()) {
  _formKey.currentState!.save();
  _submitForm();
}''',
    ),
    DocumentationDoAndDont<TrTextFormField>(
      type: DoAndDontType.dont_,
      title: 'Não forneça controller e initialValue ao mesmo tempo',
      description:
          'TrTextFormField dispara assert quando ambos são passados juntos.',
      code: '''
// Incorreto: dispara assert
TrTextFormField(controller: _ctrl, initialValue: 'abc')''',
    ),
    DocumentationDoAndDont<TrTextFormField>(
      type: DoAndDontType.dont_,
      title:
          'Não use TrTextFormField fora de um Form quando não houver validação',
      description:
          'Para campos avulsos (como busca rápida), TrTextField é mais leve.',
      code: '''
// Fora de Form, prefira TrTextField.''',
    ),
    DocumentationDoAndDont<TrTextFormField>(
      type: DoAndDontType.dont_,
      title: 'Não execute chamadas assíncronas dentro de validator',
      description:
          'O validator do FormField é síncrono; validações remotas devem ser '
          'disparadas no envio do formulário.',
      code: '''
// validator deve retornar String? de forma síncrona.''',
    ),
  ];

  @override
  List<DocumentationExample<TrTextFormField>> get realExamples => [
    DocumentationExample<TrTextFormField>(
      title: 'Cadastro — Nome Completo Obrigatório',
      description: 'Validação de campo obrigatório com botão de limpeza.',
      componentBuilder: (context) => TrTextFormField(
        label: const Text('Nome completo'),
        hint: 'Maria Oliveira',
        clearable: true,
        validator: (v) =>
            (v == null || v.trim().isEmpty) ? 'Informe seu nome' : null,
      ),
    ),
    DocumentationExample<TrTextFormField>(
      title: 'Autenticação — Senha com Requisito Mínimo',
      description: 'Campo de senha com alternador de visibilidade e validação.',
      componentBuilder: (context) => TrTextFormField(
        label: const Text('Nova senha'),
        hint: 'Mínimo de 8 caracteres',
        obscureText: true,
        showPasswordVisibilityToggle: true,
        validator: (v) =>
            (v == null || v.length < 8) ? 'Use ao menos 8 caracteres' : null,
      ),
    ),
    DocumentationExample<TrTextFormField>(
      title: 'Perfil — Biografia Multilinha',
      description: 'Campo expandido com limite máximo de caracteres.',
      componentBuilder: (context) => TrTextFormField(
        label: const Text('Sobre você'),
        hint: 'Descreva sua atuação...',
        minLines: 2,
        maxLines: 4,
        maxLength: 160,
      ),
    ),
  ];
}

class _TextFormFieldPlayground extends StatefulWidget {
  const _TextFormFieldPlayground();

  @override
  State<_TextFormFieldPlayground> createState() =>
      _TextFormFieldPlaygroundState();
}

class _TextFormFieldPlaygroundState extends State<_TextFormFieldPlayground> {
  final _formKey = GlobalKey<FormState>();
  String _status = 'Preencha e clique em Validar';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TrTextFormField(
            label: const Text('E-mail corporativo'),
            hint: 'voce@empresa.com.br',
            clearable: true,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            validator: (v) {
              if (v == null || v.trim().isEmpty) {
                return 'E-mail é obrigatório';
              }
              if (!v.contains('@')) {
                return 'Informe um e-mail válido';
              }
              return null;
            },
          ),
          SizedBox(height: ds.spacing.sm),
          Row(
            children: [
              TrButton(
                label: 'Validar',
                onPressed: () {
                  final ok = _formKey.currentState?.validate() ?? false;
                  setState(
                    () => _status = ok
                        ? 'Formulário válido!'
                        : 'Corrija os erros acima',
                  );
                },
              ),
              SizedBox(width: ds.spacing.sm),
              Text(
                _status,
                style: ds.typography.bodySmall.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
