import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrPicker`.
final class PickerCode extends ComponentCodeTab<TrPicker> {
  /// Cria uma [PickerCode].
  const PickerCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrPicker(
  wheels: [
    TrPickerWheel.builder(
      itemCount: 12,
      loop: true,
      semanticsLabel: 'Mês',
      builder: (context, index) => Text(months[index]),
    ),
  ],
  onChanged: (indexes) => debugPrint('Índices: \$indexes'),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Seletor de competência (Mês e Ano)',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
TrPicker(
  semanticsLabel: 'Competência contábil',
  wheels: [
    TrPickerWheel.builder(
      itemCount: months.length,
      flex: 2,
      loop: true,
      semanticsLabel: 'Mês',
      builder: (context, index) => Text(months[index]),
    ),
    TrPickerWheel.builder(
      itemCount: years.length,
      flex: 1,
      semanticsLabel: 'Ano',
      builder: (context, index) => Text(years[index]),
    ),
  ],
  onChanged: (indexes) {
    setState(() {
      _selectedMonth = indexes[0];
      _selectedYear = indexes[1];
    });
  },
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Construtor nomeado — TrPicker.items',
      kind: DocumentationSnippetKind.namedConstructor,
      constructorName: 'items',
      code: '''
TrPicker.items(
  items: const ['1x sem juros', '2x sem juros', '3x sem juros', '6x sem juros'],
  semanticsLabel: 'Parcelamento',
  onChanged: (indexes) => debugPrint('Parcela índice: \${indexes.first}'),
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrPicker({required wheels, controller, onChanged, ...})',
      whenToUse:
          'Seletor com uma ou múltiplas rodas configuráveis via TrPickerWheel.',
      requiredParameters: ['wheels'],
      differencesFromDefault: 'Construtor padrão (exige wheels.isNotEmpty).',
    ),
    DocumentationConstructor(
      name: 'items',
      signature: 'TrPicker.items({required items, loop = false, ...})',
      whenToUse: 'Atalho para seletor de roda única com itens de texto.',
      requiredParameters: ['items'],
      differencesFromDefault: 'Cria internamente uma TrPickerWheel.builder a partir de List<String>.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'wheels',
      type: 'List<TrPickerWheel>',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description: 'Lista de colunas de roda (deve conter ao menos 1 item).',
    ),
    DocumentationParameter(
      name: 'controller',
      type: 'TrPickerController?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (interno)',
      description: 'Controlador externo opcional para ler/definir os índices selecionados.',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrPickerStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrPickerStyle.inherit(theme)',
      description: 'Tokens visuais, altura, itemExtent e perspectiva da roda.',
    ),
    DocumentationParameter(
      name: 'onChanged',
      type: 'ValueChanged<List<int>>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Chamado com a lista atualizada de índices quando qualquer roda muda.',
    ),
    DocumentationParameter(
      name: 'enabled',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Controla se o seletor responde a toque, mouse e teclado.',
    ),
    DocumentationParameter(
      name: 'semanticsLabel',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulo semântico acessível para o contêiner do seletor.',
    ),
  ];

  @override
  String get styleName => 'TrPickerStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'backgroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.surface',
      description: 'Cor de fundo atrás das rodas.',
    ),
    DocumentationParameter(
      name: 'selectionOverlayColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.primary (alpha 0.1)',
      description: 'Cor de destaque da faixa central de seleção.',
    ),
    DocumentationParameter(
      name: 'selectionBorderColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.outlineVariant',
      description: 'Cor da borda da faixa central.',
    ),
    DocumentationParameter(
      name: 'itemExtent',
      type: 'double',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '36',
      description: 'Altura de cada item da roda em pixels lógicos.',
    ),
    DocumentationParameter(
      name: 'height',
      type: 'double',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '180',
      description: 'Altura total da viewport do seletor.',
    ),
  ];
}
