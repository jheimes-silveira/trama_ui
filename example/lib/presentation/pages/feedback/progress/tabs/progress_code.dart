import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrProgress`.
final class ProgressCode extends ComponentCodeTab<TrProgress> {
  /// Cria uma [ProgressCode].
  const ProgressCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

const TrProgress(
  value: 0.65,
  semanticsLabel: 'Progresso da importação',
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Barra de upload com estilo customizado',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
final ds = TrTheme.of(context);

TrProgress.linear(
  value: uploadProgress,
  style: TrProgressStyle.inherit(ds).copyWith(
    height: 10,
    fillColor: ds.colors.success,
  ),
  semanticsLabel: 'Upload do arquivo fiscal',
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Construtor nomeado — TrProgress.linear',
      kind: DocumentationSnippetKind.namedConstructor,
      constructorName: 'linear',
      code: '''
const TrProgress.linear(
  value: 0.45,
  semanticsLabel: 'Sincronizando registros',
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Construtor nomeado — TrProgress.circular',
      kind: DocumentationSnippetKind.namedConstructor,
      constructorName: 'circular',
      code: '''
const TrProgress.circular(
  size: 32,
  strokeWidth: 3.5,
  semanticsLabel: 'Carregando pedidos',
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrProgress({value, variant, style, size, strokeWidth, semanticsLabel})',
      whenToUse:
          'Quando a variante linear ou circular é escolhida dinamicamente.',
      differencesFromDefault:
          'Construtor padrão; variant inicia em TrProgressVariant.linear.',
    ),
    DocumentationConstructor(
      name: 'linear',
      signature: 'TrProgress.linear({value, style, semanticsLabel})',
      whenToUse:
          'Barras horizontais de progresso determinado ou indeterminado.',
      differencesFromDefault: 'Fixa variant = TrProgressVariant.linear (size e strokeWidth são nulos).',
    ),
    DocumentationConstructor(
      name: 'circular',
      signature: 'TrProgress.circular({value, style, size, strokeWidth, semanticsLabel})',
      whenToUse: 'Indicadores circulares ou spinners compactos.',
      differencesFromDefault: 'Fixa variant = TrProgressVariant.circular.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'value',
      type: 'double?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (indeterminado)',
      description:
          'Fração de progresso (0.0..1.0). Valores fora do intervalo são '
          'limitados via TrProgress.clampValue.',
    ),
    DocumentationParameter(
      name: 'variant',
      type: 'TrProgressVariant',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'TrProgressVariant.linear',
      description: 'Formato de renderização: linear ou circular.',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrProgressStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrProgressStyle.inherit(theme)',
      description: 'Substituição opcional de cores, dimensões e duração.',
    ),
    DocumentationParameter(
      name: 'size',
      type: 'double?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → style.circularSize (24.0)',
      description:
          'Diâmetro em pixels lógicos (> 0.0) quando variant é circular.',
    ),
    DocumentationParameter(
      name: 'strokeWidth',
      type: 'double?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → style.strokeWidth (3.0)',
      description: 'Espessura do traço em pixels lógicos (> 0.0) quando variant é circular.',
    ),
    DocumentationParameter(
      name: 'semanticsLabel',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Descrição semântica anunciada por leitores de tela.',
    ),
  ];

  @override
  String get styleName => 'TrProgressStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'trackColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.surfaceContainerHighest',
      description: 'Cor da trilha de fundo atrás do preenchimento.',
    ),
    DocumentationParameter(
      name: 'fillColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.primary',
      description: 'Cor de preenchimento do indicador em primeiro plano.',
    ),
    DocumentationParameter(
      name: 'borderRadius',
      type: 'BorderRadiusGeometry',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'borderRadius.full',
      description: 'Raio dos cantos aplicado à trilha e à barra linear.',
    ),
    DocumentationParameter(
      name: 'height',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '8.0',
      description: 'Altura da barra linear em pixels lógicos (> 0.0).',
    ),
    DocumentationParameter(
      name: 'circularSize',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '24.0',
      description: 'Diâmetro padrão do indicador circular (> 0.0).',
    ),
    DocumentationParameter(
      name: 'strokeWidth',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '3.0',
      description: 'Espessura padrão do traço circular (> 0.0).',
    ),
    DocumentationParameter(
      name: 'indeterminateDuration',
      type: 'Duration',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'Duration(milliseconds: 1400)',
      description: 'Duração de um ciclo completo da animação indeterminada.',
    ),
  ];

  @override
  List<DocumentationEnumReference> get enums => [
    DocumentationEnumReference(
      name: 'TrProgressVariant',
      values: const [
        DocumentationEnumValue(
          name: 'TrProgressVariant.linear',
          description: 'Indicador de progresso em barra horizontal.',
        ),
        DocumentationEnumValue(
          name: 'TrProgressVariant.circular',
          description: 'Indicador de progresso em anel circular.',
        ),
      ],
    ),
  ];
}
