import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrCheckbox`.
final class CheckboxCode extends ComponentCodeTab<TrCheckbox> {
  /// Cria uma [CheckboxCode].
  const CheckboxCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrCheckbox(
  value: _accepted,
  label: const Text('Aceito os Termos de Uso'),
  onChanged: (value) => setState(() => _accepted = value),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Preferência com descrição e erro condicional',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
TrCheckbox(
  value: _termsAccepted,
  label: const Text('Li e concordo com os Termos de Serviço'),
  description: const Text('Necessário para ativar sua assinatura.'),
  error: _submitted && !_termsAccepted
      ? const Text('Aceite os termos para continuar.')
      : null,
  onChanged: (value) => setState(() => _termsAccepted = value),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Customização de estilo via TrCheckboxStyle',
      kind: DocumentationSnippetKind.styling,
      code: '''
final ds = TrTheme.of(context);

TrCheckbox(
  value: true,
  label: const Text('Estilo customizado'),
  style: TrCheckboxStyle.inherit(ds).copyWith(
    size: 24,
    checkedBackgroundColor: ds.colors.secondary,
    checkedBorderColor: ds.colors.secondary,
  ),
  onChanged: (_) {},
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrCheckbox({required value, onChanged, ...})',
      whenToUse: 'Controle booleano com suporte a TrLabel e validação.',
      requiredParameters: ['value'],
      differencesFromDefault: 'Construtor padrão.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'value',
      type: 'bool',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description: 'Estado atual da caixa de seleção (marcada ou desmarcada).',
    ),
    DocumentationParameter(
      name: 'onChanged',
      type: 'ValueChanged<bool>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Callback chamado com o novo valor ao alternar.',
    ),
    DocumentationParameter(
      name: 'enabled',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Controla se o checkbox aceita interação.',
    ),
    DocumentationParameter(
      name: 'label',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulo exibido ao lado da caixa via TrLabel.',
    ),
    DocumentationParameter(
      name: 'description',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Texto auxiliar exibido abaixo do rótulo.',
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
      type: 'TrCheckboxStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrCheckboxStyle.inherit(theme)',
      description: 'Tokens visuais da caixa, bordas, ícone e TrLabel.',
    ),
    DocumentationParameter(
      name: 'focusNode',
      type: 'FocusNode?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'FocusNode externo opcional.',
    ),
    DocumentationParameter(
      name: 'autofocus',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description: 'Solicita foco automaticamente ao montar.',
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
  String get styleName => 'TrCheckboxStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'checkedBackgroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.primary',
      description: 'Cor de fundo quando marcado e habilitado.',
    ),
    DocumentationParameter(
      name: 'uncheckedBackgroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.surface',
      description: 'Cor de fundo quando desmarcado e habilitado.',
    ),
    DocumentationParameter(
      name: 'borderColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.outline',
      description: 'Cor da borda quando desmarcado.',
    ),
    DocumentationParameter(
      name: 'checkedBorderColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.primary',
      description: 'Cor da borda quando marcado.',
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
      name: 'checkColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.onPrimary',
      description: 'Cor do ícone de check quando habilitado.',
    ),
    DocumentationParameter(
      name: 'size',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '20.0',
      description: 'Largura e altura da caixa em pixels lógicos (> 0.0).',
    ),
    DocumentationParameter(
      name: 'animationDuration',
      type: 'Duration',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'Duration(milliseconds: 140)',
      description: 'Duração da transição entre marcado e desmarcado.',
    ),
  ];
}
