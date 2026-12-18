import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrOtpField`.
final class OtpFieldCode extends ComponentCodeTab<TrOtpField> {
  /// Cria uma [OtpFieldCode].
  const OtpFieldCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrOtpField(
  length: 6,
  label: const Text('Código de verificação'),
  onCompleted: (code) => debugPrint('Código completo: \$code'),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Validação 2FA com erro condicional',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
TrOtpField(
  length: 6,
  autofocus: true,
  label: const Text('Autenticação em dois fatores'),
  description: const Text('Digite o código enviado por SMS.'),
  error: _hasError ? const Text('Código inválido ou expirado.') : null,
  onChanged: (_) {
    if (_hasError) setState(() => _hasError = false);
  },
  onCompleted: _verifyOtpCode,
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Customização de estilo via TrOtpFieldStyle',
      kind: DocumentationSnippetKind.styling,
      code: '''
final ds = TrTheme.of(context);

TrOtpField(
  length: 4,
  style: TrOtpFieldStyle.inherit(ds).copyWith(
    boxWidth: 52,
    boxHeight: 56,
    spacing: ds.spacing.md,
  ),
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrOtpField({length = 6, onChanged, onCompleted, ...})',
      whenToUse: 'Entrada segmentada de códigos OTP ou PINs curtos.',
      requiredParameters: [],
      differencesFromDefault: 'Construtor padrão.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'length',
      type: 'int',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '6',
      description: 'Quantidade de espaços de dígitos (> 0).',
    ),
    DocumentationParameter(
      name: 'initialValue',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Código inicial distribuído entre os espaços.',
    ),
    DocumentationParameter(
      name: 'onChanged',
      type: 'ValueChanged<String>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Chamado sempre que o código concatenado muda.',
    ),
    DocumentationParameter(
      name: 'onCompleted',
      type: 'ValueChanged<String>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Chamado uma vez quando todos os espaços são preenchidos.',
    ),
    DocumentationParameter(
      name: 'enabled',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Controla se os espaços aceitam digitação.',
    ),
    DocumentationParameter(
      name: 'obscureText',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description: 'Oculta os caracteres digitados.',
    ),
    DocumentationParameter(
      name: 'numericOnly',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Restringe entrada e colagem apenas a dígitos numéricos.',
    ),
    DocumentationParameter(
      name: 'inputFormatters',
      type: 'List<TextInputFormatter>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Formatadores adicionais aplicados a cada espaço.',
    ),
    DocumentationParameter(
      name: 'keyboardType',
      type: 'TextInputType?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (number se numericOnly, senão text)',
      description: 'Sobrescrita opcional do tipo de teclado.',
    ),
    DocumentationParameter(
      name: 'autofocus',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description: 'Foca o primeiro espaço automaticamente ao montar.',
    ),
    DocumentationParameter(
      name: 'label',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulo exibido acima dos espaços via TrLabel.',
    ),
    DocumentationParameter(
      name: 'description',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Texto auxiliar exibido abaixo dos espaços.',
    ),
    DocumentationParameter(
      name: 'error',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Mensagem de erro exibida abaixo da descrição.',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrOtpFieldStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrOtpFieldStyle.inherit(theme)',
      description: 'Tokens visuais dos espaços, bordas e dimensões.',
    ),
    DocumentationParameter(
      name: 'semanticsLabel',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulo semântico acessível para leitores de tela.',
    ),
  ];

  @override
  String get styleName => 'TrOtpFieldStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'backgroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.surface',
      description: 'Cor de fundo de cada espaço habilitado.',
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
      description: 'Cor da borda do espaço atualmente focado.',
    ),
    DocumentationParameter(
      name: 'errorBorderColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.error',
      description: 'Cor da borda quando error != null.',
    ),
    DocumentationParameter(
      name: 'boxWidth',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '44.0',
      description: 'Largura de cada espaço em pixels lógicos (> 0.0).',
    ),
    DocumentationParameter(
      name: 'boxHeight',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '48.0',
      description: 'Altura de cada espaço em pixels lógicos (> 0.0).',
    ),
    DocumentationParameter(
      name: 'spacing',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '8.0 (spacing.sm)',
      description: 'Espaço horizontal entre os campos.',
    ),
  ];
}
