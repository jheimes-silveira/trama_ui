import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrRadio`.
final class RadioCode extends ComponentCodeTab<TrRadio<String>> {
  /// Cria uma [RadioCode].
  const RadioCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrRadio<String>(
  value: 'pix',
  groupValue: _paymentMethod,
  label: const Text('PIX'),
  onChanged: (value) => setState(() => _paymentMethod = value),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Grupo de formas de entrega',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    TrRadio<String>(
      value: 'standard',
      groupValue: _shipping,
      label: const Text('Entrega padrão'),
      description: const Text('5 a 7 dias úteis • Grátis'),
      onChanged: (value) => setState(() => _shipping = value),
    ),
    const SizedBox(height: 12),
    TrRadio<String>(
      value: 'express',
      groupValue: _shipping,
      label: const Text('Entrega expressa'),
      description: const Text('Até 2 dias úteis • R\\\$ 18,90'),
      onChanged: (value) => setState(() => _shipping = value),
    ),
  ],
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Customização de estilo via TrRadioStyle',
      kind: DocumentationSnippetKind.styling,
      code: '''
final ds = TrTheme.of(context);

TrRadio<String>(
  value: 'pro',
  groupValue: _plan,
  label: const Text('Plano Pro'),
  style: TrRadioStyle.inherit(ds).copyWith(
    selectedBorderColor: ds.colors.secondary,
    dotColor: ds.colors.secondary,
    size: 22,
    dotSize: 11,
  ),
  onChanged: (value) => setState(() => _plan = value),
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrRadio({required value, required groupValue, ...})',
      whenToUse:
          'Seleção mutuamente exclusiva de um valor tipado T em um grupo.',
      requiredParameters: ['value', 'groupValue'],
      differencesFromDefault: 'Construtor padrão.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'value',
      type: 'T',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description: 'Valor representado por esta opção de rádio.',
    ),
    DocumentationParameter(
      name: 'groupValue',
      type: 'T?',
      isRequired: true,
      acceptsNull: true,
      defaultValue: '—',
      description: 'Valor atualmente selecionado no grupo.',
    ),
    DocumentationParameter(
      name: 'onChanged',
      type: 'ValueChanged<T>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Callback chamado com value quando a opção é selecionada.',
    ),
    DocumentationParameter(
      name: 'enabled',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Define se o botão de rádio aceita interação.',
    ),
    DocumentationParameter(
      name: 'label',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulo exibido ao lado do círculo de rádio via TrLabel.',
    ),
    DocumentationParameter(
      name: 'description',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Texto auxiliar exibido abaixo de label.',
    ),
    DocumentationParameter(
      name: 'error',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Mensagem de erro exibida abaixo de description.',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrRadioStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrRadioStyle.inherit(theme)',
      description: 'Tokens visuais do círculo, ponto interno, rótulo e foco.',
    ),
    DocumentationParameter(
      name: 'focusNode',
      type: 'FocusNode?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'FocusNode externo opcional para controle de foco.',
    ),
    DocumentationParameter(
      name: 'autofocus',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description: 'Solicita foco automaticamente ao ser montado.',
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

  @override
  String get styleName => 'TrRadioStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'backgroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.surface',
      description: 'Cor de fundo do círculo quando habilitado.',
    ),
    DocumentationParameter(
      name: 'disabledBackgroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.surfaceContainerHighest',
      description: 'Cor de fundo do círculo quando desabilitado.',
    ),
    DocumentationParameter(
      name: 'selectedBorderColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.primary',
      description: 'Cor da borda quando selecionado.',
    ),
    DocumentationParameter(
      name: 'unselectedBorderColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.outline',
      description: 'Cor da borda quando não selecionado.',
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
      name: 'disabledBorderColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.outlineVariant',
      description: 'Cor da borda quando desabilitado.',
    ),
    DocumentationParameter(
      name: 'dotColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.primary',
      description: 'Cor do ponto interno quando selecionado e habilitado.',
    ),
    DocumentationParameter(
      name: 'disabledDotColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.disabled',
      description: 'Cor do ponto interno quando selecionado e desabilitado.',
    ),
    DocumentationParameter(
      name: 'labelStyle',
      type: 'TrLabelStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'TrLabelStyle.inherit(theme)',
      description: 'Estilo encaminhado ao TrLabel interno.',
    ),
    DocumentationParameter(
      name: 'tappableStyle',
      type: 'TrTappableStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'TrTappableStyle.inherit(theme)',
      description: 'Estilo de foco e cursor encaminhado ao TrTappable.',
    ),
    DocumentationParameter(
      name: 'size',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '20.0',
      description: 'Diâmetro externo do círculo em pixels lógicos.',
    ),
    DocumentationParameter(
      name: 'dotSize',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '10.0',
      description: 'Diâmetro do ponto interno selecionado.',
    ),
    DocumentationParameter(
      name: 'borderWidth',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '1.5',
      description: 'Espessura da borda externa do círculo.',
    ),
    DocumentationParameter(
      name: 'animationDuration',
      type: 'Duration',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '140ms',
      description: 'Duração da transição de seleção.',
    ),
  ];
}
