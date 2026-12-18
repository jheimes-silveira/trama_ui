import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrTextFormField`.
final class TextFormFieldCode extends ComponentCodeTab<TrTextFormField> {
  /// Cria uma [TextFormFieldCode].
  const TextFormFieldCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrTextFormField(
  label: const Text('Nome'),
  hint: 'Digite seu nome',
  validator: (v) => (v == null || v.isEmpty) ? 'Obrigatório' : null,
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Formulário com validação e onSaved',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
Form(
  key: _formKey,
  child: Column(
    children: [
      TrTextFormField(
        label: const Text('E-mail'),
        keyboardType: TextInputType.emailAddress,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        validator: (v) =>
            (v == null || !v.contains('@')) ? 'E-mail inválido' : null,
        onSaved: (v) => _email = v ?? '',
      ),
      const SizedBox(height: 16),
      TrButton(
        label: const Text('Enviar'),
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            _formKey.currentState!.save();
          }
        },
      ),
    ],
  ),
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrTextFormField({controller, validator, onSaved, ...})',
      whenToUse: 'Campo de texto integrado a Form com validação e salvamento.',
      requiredParameters: [],
      differencesFromDefault: 'Construtor padrão.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'controller',
      type: 'TextEditingController?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (interno)',
      description: 'Controlador externo sincronizado com o FormFieldState.',
    ),
    DocumentationParameter(
      name: 'initialValue',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Valor inicial quando controller é omitido.',
    ),
    DocumentationParameter(
      name: 'label',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulo exibido acima do campo.',
    ),
    DocumentationParameter(
      name: 'description',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Texto auxiliar exibido abaixo do campo.',
    ),
    DocumentationParameter(
      name: 'hint',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Placeholder exibido quando vazio.',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrTextFieldStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrTextFieldStyle.inherit(theme)',
      description: 'Tokens visuais encaminhados ao TrTextField interno.',
    ),
    DocumentationParameter(
      name: 'validator',
      type: 'FormFieldValidator<String>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description:
          'Função síncrona de validação que retorna texto de erro ou null.',
    ),
    DocumentationParameter(
      name: 'onSaved',
      type: 'FormFieldSetter<String>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Callback chamado por FormState.save().',
    ),
    DocumentationParameter(
      name: 'autovalidateMode',
      type: 'AutovalidateMode?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Define quando o validator é executado automaticamente.',
    ),
    DocumentationParameter(
      name: 'enabled',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Habilita ou bloqueia edição do campo.',
    ),
    DocumentationParameter(
      name: 'clearable',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description: 'Exibe botão de limpar quando há conteúdo.',
    ),
    DocumentationParameter(
      name: 'obscureText',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description: 'Oculta caracteres digitados.',
    ),
    DocumentationParameter(
      name: 'showPasswordVisibilityToggle',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description: 'Exibe botão para alternar visibilidade de senha.',
    ),
    DocumentationParameter(
      name: 'semanticsLabel',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulo acessível anunciado por leitores de tela.',
    ),
  ];
}
