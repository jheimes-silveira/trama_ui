import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrSelectMenuTile`.
final class SelectMenuTileCode
    extends ComponentCodeTab<TrSelectMenuTile<String>> {
  /// Cria uma [SelectMenuTileCode].
  const SelectMenuTileCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrSelectMenuTile<String>(
  prefix: const TrIcon(TrIcons.tune),
  title: const Text('Idioma'),
  initialValue: 'pt-BR',
  onChange: (value) {},
  options: const [
    TrSelectMenuTileOption(value: 'pt-BR', title: Text('Português (BR)')),
    TrSelectMenuTileOption(value: 'en-US', title: Text('English (US)')),
  ],
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Modo controlado com detailsBuilder',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
TrSelectMenuTile<String>(
  prefix: const TrIcon(TrIcons.notifications),
  title: const Text('Fuso horário'),
  value: selectedTimezone,
  onChange: (tz) => setState(() => selectedTimezone = tz),
  detailsBuilder: (context, value) => Text(value ?? 'Automático'),
  options: const [
    TrSelectMenuTileOption(
      value: 'BRT',
      title: Text('Brasília (UTC-3)'),
      subtitle: Text('Horário padrão de Brasília'),
    ),
    TrSelectMenuTileOption(
      value: 'UTC',
      title: Text('UTC (UTC+0)'),
    ),
  ],
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Customização de estilo via TrSelectMenuTileStyle',
      kind: DocumentationSnippetKind.styling,
      code: '''
final ds = TrTheme.of(context);

TrSelectMenuTile<String>(
  title: const Text('Tema'),
  style: TrSelectMenuTileStyle.inherit(ds).copyWith(
    checkIconColor: ds.colors.secondary,
    chevronSize: 18,
  ),
  options: const [
    TrSelectMenuTileOption(value: 'light', title: Text('Claro')),
    TrSelectMenuTileOption(value: 'dark', title: Text('Escuro')),
  ],
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrSelectMenuTile<T>({required title, required options, ...})',
      whenToUse:
          'Tile gatilho com menu popover ancorado para escolha única em linha.',
      requiredParameters: ['title', 'options'],
      differencesFromDefault: 'Construtor padrão.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'title',
      type: 'Widget',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description: 'Rótulo primário renderizado no TrTile gatilho.',
    ),
    DocumentationParameter(
      name: 'options',
      type: 'List<TrSelectMenuTileOption<T>>',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description: 'Opções selecionáveis exibidas no TrPopoverMenu.',
    ),
    DocumentationParameter(
      name: 'subtitle',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Linha secundária opcional no tile gatilho.',
    ),
    DocumentationParameter(
      name: 'prefix',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Ícone ou avatar inicial do tile gatilho.',
    ),
    DocumentationParameter(
      name: 'suffix',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (chevronDown)',
      description: 'Widget final que substitui o ícone chevron padrão.',
    ),
    DocumentationParameter(
      name: 'value',
      type: 'T?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Valor selecionado controlado (precede o estado interno).',
    ),
    DocumentationParameter(
      name: 'initialValue',
      type: 'T?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Valor inicial quando value é null.',
    ),
    DocumentationParameter(
      name: 'onChange',
      type: 'ValueChanged<T>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Callback invocado ao selecionar uma opção.',
    ),
    DocumentationParameter(
      name: 'detailsBuilder',
      type: 'Widget? Function(BuildContext, T?)?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (option.title)',
      description: 'Construtor opcional do widget exibido em TrTile.details.',
    ),
    DocumentationParameter(
      name: 'enabled',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Define se o tile aceita interação.',
    ),
    DocumentationParameter(
      name: 'controller',
      type: 'TrPopoverController?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (interno)',
      description: 'Controlador externo opcional do popover.',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrSelectMenuTileStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrSelectMenuTileStyle.inherit(theme)',
      description: 'Sobrescrita opcional de estilo.',
    ),
    DocumentationParameter(
      name: 'targetAnchor',
      type: 'AlignmentGeometry',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'AlignmentDirectional.bottomEnd',
      description: 'Ponto de ancoragem no tile gatilho.',
    ),
    DocumentationParameter(
      name: 'followerAnchor',
      type: 'AlignmentGeometry',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'AlignmentDirectional.topEnd',
      description: 'Ponto de ancoragem no menu popover.',
    ),
    DocumentationParameter(
      name: 'semanticsLabel',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulo acessível opcional para o tile gatilho.',
    ),
  ];

  @override
  String get styleName => 'TrSelectMenuTileStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'tileStyle',
      type: 'TrTileStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'TrTileStyle.inherit(theme)',
      description: 'Estilo encaminhado ao TrTile gatilho.',
    ),
    DocumentationParameter(
      name: 'popoverMenuStyle',
      type: 'TrPopoverMenuStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'TrPopoverMenuStyle.inherit(theme)',
      description: 'Estilo encaminhado ao TrPopoverMenu.',
    ),
    DocumentationParameter(
      name: 'itemStyle',
      type: 'TrItemStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'TrItemStyle.inherit(theme)',
      description: 'Estilo encaminhado a cada TrItem do menu.',
    ),
    DocumentationParameter(
      name: 'itemGroupStyle',
      type: 'TrItemGroupStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'TrItemGroupStyle.inherit(theme)',
      description: 'Estilo do TrItemGroup interno do menu.',
    ),
    DocumentationParameter(
      name: 'chevronColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.onSurfaceVariant',
      description: 'Cor do chevron padrão quando habilitado.',
    ),
    DocumentationParameter(
      name: 'disabledChevronColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.disabled',
      description: 'Cor do chevron padrão quando desabilitado.',
    ),
    DocumentationParameter(
      name: 'checkIconColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.primary',
      description: 'Cor do ícone check na opção selecionada.',
    ),
    DocumentationParameter(
      name: 'chevronSize',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '16.0',
      description: 'Tamanho do ícone chevron padrão.',
    ),
    DocumentationParameter(
      name: 'checkIconSize',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '16.0',
      description: 'Tamanho do ícone check na opção selecionada.',
    ),
  ];
}
