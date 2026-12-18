import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrSlider`.
final class SliderCode extends ComponentCodeTab<TrSlider> {
  /// Cria uma [SliderCode].
  const SliderCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrSlider(
  value: _volume,
  min: 0,
  max: 100,
  label: Text('Volume: \${_volume.round()}%'),
  onChanged: (value) => setState(() => _volume = value),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Filtro discreto com marcas e onChangeEnd',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
TrSlider(
  value: _radiusKm,
  min: 5,
  max: 50,
  step: 5,
  marks: const [5, 15, 30, 50],
  label: Text('Raio de busca: \${_radiusKm.round()} km'),
  onChanged: (v) => setState(() => _radiusKm = v),
  onChangeEnd: (v) => _searchNearby(v),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Customização de estilo via TrSliderStyle',
      kind: DocumentationSnippetKind.styling,
      code: '''
final ds = TrTheme.of(context);

TrSlider(
  value: _progress,
  style: TrSliderStyle.inherit(ds).copyWith(
    activeTrackColor: ds.colors.secondary,
    thumbBorderColor: ds.colors.secondary,
    trackHeight: 8,
    thumbSize: 22,
  ),
  onChanged: (v) => setState(() => _progress = v),
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrSlider({controller, value, min, max, step, ...})',
      whenToUse:
          'Seleção de valor numérico contínuo ou discreto em um intervalo.',
      requiredParameters: [],
      differencesFromDefault: 'Construtor padrão.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'controller',
      type: 'TrSliderController?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (interno)',
      description: 'Controlador externo opcional para leitura e atualização programática.',
    ),
    DocumentationParameter(
      name: 'value',
      type: 'double?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (usa min)',
      description: 'Valor controlado quando controller não é fornecido.',
    ),
    DocumentationParameter(
      name: 'min',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '0.0',
      description: 'Limite inferior do intervalo quando controller é omitido.',
    ),
    DocumentationParameter(
      name: 'max',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '1.0',
      description: 'Limite superior (deve ser estritamente maior que min).',
    ),
    DocumentationParameter(
      name: 'step',
      type: 'double?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (contínuo)',
      description: 'Incremento discreto positivo opcional.',
    ),
    DocumentationParameter(
      name: 'marks',
      type: 'List<double>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Posições em [min..max] renderizadas como pontos na trilha.',
    ),
    DocumentationParameter(
      name: 'onChanged',
      type: 'ValueChanged<double>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description:
          'Callback disparado durante a interação sempre que o valor muda.',
    ),
    DocumentationParameter(
      name: 'onChangeEnd',
      type: 'ValueChanged<double>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Callback disparado ao encerrar o arraste do polegar.',
    ),
    DocumentationParameter(
      name: 'enabled',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Habilita ou bloqueia interação por ponteiro e teclado.',
    ),
    DocumentationParameter(
      name: 'label',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulo exibido acima da trilha via TrLabel.',
    ),
    DocumentationParameter(
      name: 'description',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Texto auxiliar exibido abaixo da trilha.',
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
      type: 'TrSliderStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrSliderStyle.inherit(theme)',
      description: 'Tokens visuais da trilha, polegar, marcas e foco.',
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
  String get styleName => 'TrSliderStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'activeTrackColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.primary',
      description: 'Cor da porção preenchida da trilha.',
    ),
    DocumentationParameter(
      name: 'inactiveTrackColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.surfaceContainerHighest',
      description: 'Cor de fundo da trilha inativa.',
    ),
    DocumentationParameter(
      name: 'disabledActiveTrackColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.disabled (50%)',
      description: 'Cor da trilha ativa quando desabilitado.',
    ),
    DocumentationParameter(
      name: 'disabledInactiveTrackColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.surfaceContainerHighest',
      description: 'Cor da trilha inativa quando desabilitado.',
    ),
    DocumentationParameter(
      name: 'thumbColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.surface',
      description: 'Cor de preenchimento do polegar.',
    ),
    DocumentationParameter(
      name: 'thumbBorderColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.primary',
      description: 'Cor da borda do polegar.',
    ),
    DocumentationParameter(
      name: 'disabledThumbColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.disabled',
      description: 'Cor do polegar quando desabilitado.',
    ),
    DocumentationParameter(
      name: 'markColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.outline',
      description: 'Cor das marcas na parte inativa da trilha.',
    ),
    DocumentationParameter(
      name: 'activeMarkColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.onPrimary (80%)',
      description: 'Cor das marcas na parte ativa da trilha.',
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
      name: 'focusedOutlineStyle',
      type: 'TrFocusedOutlineStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'TrFocusedOutlineStyle.inherit(theme)',
      description: 'Estilo do contorno de foco ao redor do polegar.',
    ),
    DocumentationParameter(
      name: 'trackHeight',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '6.0',
      description: 'Altura da trilha em pixels lógicos.',
    ),
    DocumentationParameter(
      name: 'thumbSize',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '20.0',
      description: 'Diâmetro do polegar arrastável.',
    ),
    DocumentationParameter(
      name: 'thumbBorderWidth',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '2.0',
      description: 'Espessura da borda do polegar.',
    ),
    DocumentationParameter(
      name: 'markSize',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '4.0',
      description: 'Diâmetro das marcas de passo na trilha.',
    ),
  ];
}
