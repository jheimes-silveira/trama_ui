import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrTextField`.
final class TextFieldCode extends ComponentCodeTab<TrTextField> {
  /// Cria uma [TextFieldCode].
  const TextFieldCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrTextField(
  label: const Text('Nome completo'),
  hint: 'Digite seu nome',
  clearable: true,
  onChanged: (value) => setState(() => _name = value),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Construtor nomeado — TrTextField.cpf',
      kind: DocumentationSnippetKind.namedConstructor,
      constructorName: 'cpf',
      code: '''
TrTextField.cpf(
  label: const Text('CPF'),
  onChanged: (value) => setState(() => _cpf = value),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Construtor nomeado — TrTextField.phone',
      kind: DocumentationSnippetKind.namedConstructor,
      constructorName: 'phone',
      code: '''
TrTextField.phone(
  label: const Text('Telefone'),
  onChanged: (value) => setState(() => _phone = value),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Construtor nomeado — TrTextField.email',
      kind: DocumentationSnippetKind.namedConstructor,
      constructorName: 'email',
      code: '''
TrTextField.email(
  label: const Text('E-mail'),
  hint: 'voce@empresa.com',
  onChanged: (value) => setState(() => _email = value),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Construtor nomeado — TrTextField.cpfOrCnpj',
      kind: DocumentationSnippetKind.namedConstructor,
      constructorName: 'cpfOrCnpj',
      code: '''
TrTextField.cpfOrCnpj(
  label: const Text('CPF ou CNPJ'),
  onChanged: (value) => setState(() => _doc = value),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Construtor nomeado — TrTextField.password',
      kind: DocumentationSnippetKind.namedConstructor,
      constructorName: 'password',
      code: '''
TrTextField.password(
  label: const Text('Senha'),
  onChanged: (value) => setState(() => _password = value),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Campo com prefixBuilder e validação',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
TrTextField.email(
  label: const Text('E-mail corporativo'),
  hint: 'nome@empresa.com.br',
  error: _emailError != null ? Text(_emailError!) : null,
  clearable: true,
  prefixBuilder: (context, style) => TrIcon(
    TrIcons.mail,
    color: style.iconColor,
    size: 18,
  ),
  onChanged: _validateEmail,
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrTextField({controller, label, hint, ...})',
      whenToUse:
          'Entrada de texto genérica ou multilinha totalmente configurável.',
      requiredParameters: [],
      differencesFromDefault: 'Construtor padrão.',
    ),
    DocumentationConstructor(
      name: 'cpf',
      signature: 'TrTextField.cpf({controller, label, ...})',
      whenToUse: 'Campos de CPF brasileiro com máscara 000.000.000-00.',
      requiredParameters: [],
      differencesFromDefault:
          'Pré-configura teclado numérico e TrBrazilDocumentMasks.cpf().',
    ),
    DocumentationConstructor(
      name: 'phone',
      signature: 'TrTextField.phone({controller, label, ...})',
      whenToUse: 'Campos de telefone fixo ou celular brasileiro.',
      requiredParameters: [],
      differencesFromDefault:
          'Pré-configura teclado phone e TrBrazilPhoneTextInputFormatter.',
    ),
    DocumentationConstructor(
      name: 'email',
      signature: 'TrTextField.email({controller, label, ...})',
      whenToUse: 'Campos de endereço de e-mail.',
      requiredParameters: [],
      differencesFromDefault:
          'Usa TextInputType.emailAddress com autocorrect: false.',
    ),
    DocumentationConstructor(
      name: 'cpfOrCnpj',
      signature: 'TrTextField.cpfOrCnpj({controller, label, ...})',
      whenToUse: 'Campos que aceitam dinamicamente CPF ou CNPJ.',
      requiredParameters: [],
      differencesFromDefault: 'Aplica máscara dinâmica de CPF/CNPJ brasileiro.',
    ),
    DocumentationConstructor(
      name: 'password',
      signature: 'TrTextField.password({controller, label, ...})',
      whenToUse: 'Campos de senha com alternância de visibilidade.',
      requiredParameters: [],
      differencesFromDefault:
          'Ativa obscureText: true e showPasswordVisibilityToggle: true.',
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
      description: 'Controlador externo de texto. Exclusivo com initialValue.',
    ),
    DocumentationParameter(
      name: 'initialValue',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Texto inicial quando controller é omitido.',
    ),
    DocumentationParameter(
      name: 'label',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulo exibido acima do campo via TrLabel.',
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
      name: 'error',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Mensagem de erro exibida abaixo do campo.',
    ),
    DocumentationParameter(
      name: 'hint',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Placeholder exibido quando o campo está vazio.',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrTextFieldStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrTextFieldStyle.inherit(theme)',
      description: 'Tokens visuais do campo, bordas, cores e rótulo.',
    ),
    DocumentationParameter(
      name: 'onChanged',
      type: 'ValueChanged<String>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Callback disparado a cada alteração do texto.',
    ),
    DocumentationParameter(
      name: 'onSubmitted',
      type: 'ValueChanged<String>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Callback disparado ao confirmar no teclado.',
    ),
    DocumentationParameter(
      name: 'obscureText',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      availableIn: ['TrTextField'],
      description: 'Oculta os caracteres digitados (ex.: senhas).',
    ),
    DocumentationParameter(
      name: 'readOnly',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description: 'Impede edição mantendo o campo selecionável.',
    ),
    DocumentationParameter(
      name: 'enabled',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Define se o campo aceita foco e edição.',
    ),
    DocumentationParameter(
      name: 'clearable',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description: 'Exibe botão de limpar quando há texto digitado.',
    ),
    DocumentationParameter(
      name: 'showPasswordVisibilityToggle',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      availableIn: ['TrTextField'],
      description:
          'Exibe botão para alternar visibilidade quando obscureText é true.',
    ),
    DocumentationParameter(
      name: 'prefixBuilder',
      type: 'TrTextFieldAffixBuilder?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description:
          'Builder para widget de prefixo com acesso ao TrTextFieldStyle.',
    ),
    DocumentationParameter(
      name: 'suffixBuilder',
      type: 'TrTextFieldAffixBuilder?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description:
          'Builder para widget de sufixo com acesso ao TrTextFieldStyle.',
    ),
    DocumentationParameter(
      name: 'semanticsLabel',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      availableIn: ['TrTextField'],
      description: 'Rótulo acessível anunciado por leitores de tela.',
    ),
  ];

  @override
  String get styleName => 'TrTextFieldStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'fillColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.surface',
      description: 'Cor de fundo no estado habilitado.',
    ),
    DocumentationParameter(
      name: 'borderColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.outline',
      description: 'Cor da borda em repouso.',
    ),
    DocumentationParameter(
      name: 'focusedBorderColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.primary',
      description: 'Cor da borda quando o campo está focado.',
    ),
    DocumentationParameter(
      name: 'errorBorderColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.error',
      description: 'Cor da borda em estado de erro.',
    ),
    DocumentationParameter(
      name: 'borderRadius',
      type: 'BorderRadius',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'borderRadius.md',
      description: 'Raio dos cantos da borda.',
    ),
    DocumentationParameter(
      name: 'cursorColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.primary',
      description: 'Cor do cursor de inserção de texto.',
    ),
  ];
}
