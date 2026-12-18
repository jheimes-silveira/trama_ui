import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrTextField` (Input).
final class InputCode extends ComponentCodeTab<TrTextField> {
  /// Cria uma [InputCode].
  const InputCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrTextField(
  label: const Text('Nome completo'),
  hint: 'Ex.: Ana Beatriz Costa',
  clearable: true,
  onChanged: (value) {},
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Construtor nomeado — TrTextField.cpf',
      kind: DocumentationSnippetKind.namedConstructor,
      constructorName: 'cpf',
      code: '''
TrTextField.cpf(
  label: const Text('CPF do titular'),
  clearable: true,
  onChanged: (cpf) {},
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Construtor nomeado — TrTextField.phone',
      kind: DocumentationSnippetKind.namedConstructor,
      constructorName: 'phone',
      code: '''
TrTextField.phone(
  label: const Text('Telefone celular'),
  clearable: true,
  onChanged: (phone) {},
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Construtor nomeado — TrTextField.email',
      kind: DocumentationSnippetKind.namedConstructor,
      constructorName: 'email',
      code: '''
TrTextField.email(
  label: const Text('E-mail corporativo'),
  hint: 'nome@empresa.com.br',
  onChanged: (email) {},
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Construtor nomeado — TrTextField.cpfOrCnpj',
      kind: DocumentationSnippetKind.namedConstructor,
      constructorName: 'cpfOrCnpj',
      code: '''
TrTextField.cpfOrCnpj(
  label: const Text('CPF ou CNPJ'),
  description: const Text('Informe apenas números.'),
  onChanged: (doc) {},
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Construtor nomeado — TrTextField.password',
      kind: DocumentationSnippetKind.namedConstructor,
      constructorName: 'password',
      code: '''
TrTextField.password(
  label: const Text('Senha de acesso'),
  hint: 'Mínimo de 8 caracteres',
  onSubmitted: (password) {},
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Telefone com prefixo de ícone',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
TrTextField.phone(
  label: const Text('WhatsApp para contato'),
  description: const Text('Usado para avisos de entrega.'),
  clearable: true,
  prefixBuilder: (context, style) => Padding(
    padding: const EdgeInsets.only(left: 12, right: 6),
    child: TrIcon(TrIcons.phone, size: 16, color: style.iconColor),
  ),
  onChanged: (value) {},
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Customização de estilo via TrTextFieldStyle',
      kind: DocumentationSnippetKind.styling,
      code: '''
final ds = TrTheme.of(context);

TrTextField(
  label: const Text('Observações'),
  minLines: 3,
  maxLines: 4,
  style: TrTextFieldStyle.inherit(ds).copyWith(
    borderRadius: ds.borderRadius.lg,
    focusedBorderColor: ds.colors.secondary,
  ),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Acessibilidade — semanticsLabel explícito',
      kind: DocumentationSnippetKind.accessibility,
      code: '''
const TrTextField(
  hint: '00000-000',
  semanticsLabel: 'CEP de entrega',
  keyboardType: TextInputType.number,
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrTextField({...})',
      whenToUse: 'Campo de texto configurável para qualquer entrada de texto.',
      differencesFromDefault: 'Construtor padrão.',
    ),
    DocumentationConstructor(
      name: 'cpf',
      signature: 'TrTextField.cpf({...})',
      whenToUse: 'Entrada de CPF brasileiro com máscara 000.000.000-00.',
      differencesFromDefault:
          'Define keyboardType: number, autocorrect: false, hint padrão '
          "'000.000.000-00' e TrBrazilDocumentMasks.cpf().",
    ),
    DocumentationConstructor(
      name: 'phone',
      signature: 'TrTextField.phone({...})',
      whenToUse: 'Entrada de telefone brasileiro com DDD.',
      differencesFromDefault:
          'Define keyboardType: phone, autocorrect: false, hint padrão '
          "'(00) 00000-0000' e TrBrazilPhoneTextInputFormatter().",
    ),
    DocumentationConstructor(
      name: 'email',
      signature: 'TrTextField.email({...})',
      whenToUse: 'Entrada de endereços de e-mail.',
      differencesFromDefault:
          'Define keyboardType: emailAddress, autocorrect: false e '
          'enableSuggestions: false.',
    ),
    DocumentationConstructor(
      name: 'cpfOrCnpj',
      signature: 'TrTextField.cpfOrCnpj({...})',
      whenToUse: 'Campo único que aceita CPF ou CNPJ com máscara dinâmica.',
      differencesFromDefault:
          'Define keyboardType: number, hint padrão \'CPF ou CNPJ\' e '
          'TrBrazilCpfCnpjTextInputFormatter().',
    ),
    DocumentationConstructor(
      name: 'password',
      signature: 'TrTextField.password({...})',
      whenToUse: 'Entrada de senha com botão de exibir/ocultar.',
      differencesFromDefault:
          'Define obscureText: true, showPasswordVisibilityToggle: true, '
          'keyboardType: visiblePassword e textInputAction: done.',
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
      availableIn: ['padrão', 'cpf', 'phone', 'email', 'cpfOrCnpj', 'password'],
      description:
          'Controlador externo. Não pode ser usado junto com initialValue. '
          'Quando fornecido, o chamador é responsável pelo dispose.',
    ),
    DocumentationParameter(
      name: 'initialValue',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      availableIn: ['padrão', 'cpf', 'phone', 'email', 'cpfOrCnpj', 'password'],
      description:
          'Texto inicial quando controller é omitido (assert impede ambos).',
    ),
    DocumentationParameter(
      name: 'label',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      availableIn: ['padrão', 'cpf', 'phone', 'email', 'cpfOrCnpj', 'password'],
      description: 'Rótulo exibido acima do campo via TrLabel.',
    ),
    DocumentationParameter(
      name: 'description',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      availableIn: ['padrão', 'cpf', 'phone', 'email', 'cpfOrCnpj', 'password'],
      description: 'Texto auxiliar exibido abaixo do campo via TrLabel.',
    ),
    DocumentationParameter(
      name: 'error',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      availableIn: ['padrão', 'cpf', 'phone', 'email', 'cpfOrCnpj', 'password'],
      description: 'Mensagem de erro exibida abaixo do campo; ativa o estado visual de erro.',
    ),
    DocumentationParameter(
      name: 'hint',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (varia por factory)',
      availableIn: ['padrão', 'cpf', 'phone', 'email', 'cpfOrCnpj', 'password'],
      description: 'Texto placeholder exibido quando o campo está vazio.',
    ),
    DocumentationParameter(
      name: 'decoration',
      type: 'InputDecoration?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      availableIn: ['padrão', 'cpf', 'phone', 'email', 'cpfOrCnpj', 'password'],
      description:
          'Sobrescrita opcional de InputDecoration para casos avançados.',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrTextFieldStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrTextFieldStyle.inherit(theme)',
      availableIn: ['padrão', 'cpf', 'phone', 'email', 'cpfOrCnpj', 'password'],
      description:
          'Tokens visuais do campo (cores, bordas, padding e tipografia).',
    ),
    DocumentationParameter(
      name: 'textStyle',
      type: 'TextStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → style.textStyle',
      availableIn: ['padrão', 'cpf', 'phone', 'email', 'cpfOrCnpj', 'password'],
      description: 'Sobrescrita direta do estilo do texto digitado.',
    ),
    DocumentationParameter(
      name: 'focusNode',
      type: 'FocusNode?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (interno)',
      availableIn: ['padrão', 'cpf', 'phone', 'email', 'cpfOrCnpj', 'password'],
      description: 'FocusNode externo opcional; quando fornecido, o chamador deve chamar dispose.',
    ),
    DocumentationParameter(
      name: 'textInputAction',
      type: 'TextInputAction?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (next/done nas factories)',
      availableIn: ['padrão', 'cpf', 'phone', 'email', 'cpfOrCnpj', 'password'],
      description: 'Ação do botão principal do teclado virtual.',
    ),
    DocumentationParameter(
      name: 'onChanged',
      type: 'ValueChanged<String>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      availableIn: ['padrão', 'cpf', 'phone', 'email', 'cpfOrCnpj', 'password'],
      description: 'Callback disparado a cada alteração no texto.',
    ),
    DocumentationParameter(
      name: 'onSubmitted',
      type: 'ValueChanged<String>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      availableIn: ['padrão', 'cpf', 'phone', 'email', 'cpfOrCnpj', 'password'],
      description: 'Callback disparado ao confirmar a entrada no teclado.',
    ),
    DocumentationParameter(
      name: 'onEditingComplete',
      type: 'VoidCallback?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      availableIn: ['padrão', 'cpf', 'phone', 'email', 'cpfOrCnpj', 'password'],
      description: 'Callback disparado ao encerrar a edição.',
    ),
    DocumentationParameter(
      name: 'onTap',
      type: 'VoidCallback?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      availableIn: ['padrão'],
      description: 'Callback disparado quando o campo recebe toque.',
    ),
    DocumentationParameter(
      name: 'keyboardType',
      type: 'TextInputType?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      availableIn: ['padrão'],
      description: 'Tipo de teclado virtual exibido ao focar o campo.',
    ),
    DocumentationParameter(
      name: 'obscureText',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false (true em password)',
      availableIn: ['padrão', 'password'],
      description: 'Oculta os caracteres digitados para dados sensíveis.',
    ),
    DocumentationParameter(
      name: 'autocorrect',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      availableIn: ['padrão'],
      description: 'Habilita correção ortográfica automática do teclado.',
    ),
    DocumentationParameter(
      name: 'enableSuggestions',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      availableIn: ['padrão'],
      description: 'Habilita barra de sugestões do teclado.',
    ),
    DocumentationParameter(
      name: 'textAlign',
      type: 'TextAlign',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'TextAlign.start',
      availableIn: ['padrão'],
      description: 'Alinhamento horizontal do texto dentro do campo.',
    ),
    DocumentationParameter(
      name: 'autofocus',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      availableIn: ['padrão', 'cpf', 'phone', 'email', 'cpfOrCnpj', 'password'],
      description: 'Solicita foco automaticamente ao montar o widget.',
    ),
    DocumentationParameter(
      name: 'readOnly',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      availableIn: ['padrão', 'cpf', 'phone', 'email', 'cpfOrCnpj', 'password'],
      description: 'Impede edição mantendo seleção e cópia do texto.',
    ),
    DocumentationParameter(
      name: 'maxLines',
      type: 'int?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: '1',
      availableIn: ['padrão'],
      description:
          'Número máximo de linhas visíveis (null para expansão livre).',
    ),
    DocumentationParameter(
      name: 'minLines',
      type: 'int?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      availableIn: ['padrão'],
      description: 'Número mínimo de linhas ocupadas pelo campo.',
    ),
    DocumentationParameter(
      name: 'maxLength',
      type: 'int?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      availableIn: ['padrão'],
      description: 'Limite máximo de caracteres permitidos.',
    ),
    DocumentationParameter(
      name: 'inputFormatters',
      type: 'List<TextInputFormatter>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      availableIn: ['padrão'],
      description: 'Lista de formatadores e máscaras aplicados à digitação.',
    ),
    DocumentationParameter(
      name: 'enabled',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      availableIn: ['padrão', 'cpf', 'phone', 'email', 'cpfOrCnpj', 'password'],
      description: 'Habilita ou desabilita interação e foco do campo.',
    ),
    DocumentationParameter(
      name: 'clearable',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      availableIn: ['padrão', 'cpf', 'phone', 'email', 'cpfOrCnpj', 'password'],
      description:
          'Exibe botão de limpar quando há texto e o campo é editável.',
    ),
    DocumentationParameter(
      name: 'showPasswordVisibilityToggle',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false (true em password)',
      availableIn: ['padrão'],
      description: 'Exibe botão para alternar obscureText no sufixo.',
    ),
    DocumentationParameter(
      name: 'prefixBuilder',
      type: 'TrTextFieldAffixBuilder?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      availableIn: ['padrão', 'cpf', 'phone', 'email', 'cpfOrCnpj', 'password'],
      description:
          'Builder para widget de prefixo com acesso ao TrTextFieldStyle.',
    ),
    DocumentationParameter(
      name: 'suffixBuilder',
      type: 'TrTextFieldAffixBuilder?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      availableIn: ['padrão', 'cpf', 'phone', 'email', 'cpfOrCnpj', 'password'],
      description:
          'Builder para widget de sufixo com acesso ao TrTextFieldStyle.',
    ),
    DocumentationParameter(
      name: 'semanticsLabel',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      availableIn: ['padrão'],
      description: 'Rótulo semântico alternativo para leitores de tela.',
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
      name: 'disabledFillColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.surfaceVariant (alpha 0.5)',
      description: 'Cor de fundo no estado desabilitado.',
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
      description: 'Cor da borda quando há erro de validação.',
    ),
    DocumentationParameter(
      name: 'disabledBorderColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.outlineVariant',
      description: 'Cor da borda no estado desabilitado.',
    ),
    DocumentationParameter(
      name: 'borderRadius',
      type: 'BorderRadius',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'borderRadius.md',
      description: 'Raio de arredondamento da borda.',
    ),
    DocumentationParameter(
      name: 'borderWidth',
      type: 'double',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'theme.borderWidth',
      description: 'Espessura da borda em repouso.',
    ),
    DocumentationParameter(
      name: 'focusedBorderWidth',
      type: 'double',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'theme.borderWidth * 1.5 (ou 1.5)',
      description: 'Espessura da borda quando focado.',
    ),
    DocumentationParameter(
      name: 'contentPadding',
      type: 'EdgeInsetsGeometry',
      isRequired: true,
      acceptsNull: false,
      defaultValue:
          'EdgeInsets.symmetric(horizontal: spacing.sm, vertical: spacing.sm)',
      description: 'Espaçamento interno ao redor do texto.',
    ),
    DocumentationParameter(
      name: 'textStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'typography.bodyMedium (colors.onSurface)',
      description: 'Estilo do texto digitado.',
    ),
    DocumentationParameter(
      name: 'hintTextStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'typography.bodyMedium (colors.onSurfaceVariant)',
      description: 'Estilo do placeholder/hint.',
    ),
    DocumentationParameter(
      name: 'disabledTextStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'typography.bodyMedium (colors.onSurfaceVariant alpha 0.6)',
      description: 'Estilo do texto quando desabilitado.',
    ),
    DocumentationParameter(
      name: 'cursorColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.primary',
      description: 'Cor do cursor de inserção.',
    ),
    DocumentationParameter(
      name: 'iconColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.onSurfaceVariant',
      description: 'Cor padrão dos ícones de prefixo, sufixo e ações.',
    ),
    DocumentationParameter(
      name: 'disabledIconColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.onSurfaceVariant (alpha 0.4)',
      description: 'Cor dos ícones quando desabilitado.',
    ),
    DocumentationParameter(
      name: 'labelStyle',
      type: 'TrLabelStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'TrLabelStyle.inherit(theme)',
      description: 'Estilo aplicado ao wrapper TrLabel integrado.',
    ),
  ];
}
