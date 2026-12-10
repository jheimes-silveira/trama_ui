import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _selectTileGroupBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrSelectTileGroup] no preview.
enum SelectTileGroupPresentationContext {
  shippingOptions(
    label: 'Frete',
    caption: 'Escolha única entre modalidades de entrega em um checkout.',
  ),
  notificationChannels(
    label: 'Notificações',
    caption:
        'Seleção múltipla de canais de aviso por onde o usuário é notificado.',
  ),
  planPicker(
    label: 'Planos',
    caption: 'Seleção de plano com descrição e validação do formulário.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada do grupo sobre uma superfície neutra.',
  );

  const SelectTileGroupPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _SelectTileGroupQuickPreset {
  const _SelectTileGroupQuickPreset({
    required this.title,
    required this.multiSelect,
    required this.enabled,
    required this.showDividers,
    required this.showLabel,
    required this.showDescription,
    required this.showError,
    required this.context,
  });

  final String title;
  final bool multiSelect;
  final bool enabled;
  final bool showDividers;
  final bool showLabel;
  final bool showDescription;
  final bool showError;
  final SelectTileGroupPresentationContext context;
}

const _quickPresets = <_SelectTileGroupQuickPreset>[
  _SelectTileGroupQuickPreset(
    title: 'Escolha única',
    multiSelect: false,
    enabled: true,
    showDividers: true,
    showLabel: false,
    showDescription: false,
    showError: false,
    context: SelectTileGroupPresentationContext.shippingOptions,
  ),
  _SelectTileGroupQuickPreset(
    title: 'Múltipla escolha',
    multiSelect: true,
    enabled: true,
    showDividers: true,
    showLabel: true,
    showDescription: false,
    showError: false,
    context: SelectTileGroupPresentationContext.notificationChannels,
  ),
  _SelectTileGroupQuickPreset(
    title: 'Com erro',
    multiSelect: false,
    enabled: true,
    showDividers: true,
    showLabel: true,
    showDescription: false,
    showError: true,
    context: SelectTileGroupPresentationContext.planPicker,
  ),
  _SelectTileGroupQuickPreset(
    title: 'Desabilitado',
    multiSelect: false,
    enabled: false,
    showDividers: true,
    showLabel: false,
    showDescription: true,
    showError: false,
    context: SelectTileGroupPresentationContext.shippingOptions,
  ),
  _SelectTileGroupQuickPreset(
    title: 'Sem divisores',
    multiSelect: false,
    enabled: true,
    showDividers: false,
    showLabel: false,
    showDescription: false,
    showError: false,
    context: SelectTileGroupPresentationContext.standalone,
  ),
];

List<AttributeModel> _buildSelectTileGroupAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'multiSelect',
      type: 'bool',
      description: 'Permite selecionar mais de um tile simultaneamente.',
      selectedValue: VariableOption(value: false),
      builders: _selectTileGroupBuildersAll,
    ),
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Se o grupo aceita interação.',
      selectedValue: VariableOption(value: true),
      builders: _selectTileGroupBuildersAll,
    ),
    AttributeModel(
      name: 'showDividers',
      type: 'bool',
      description: 'Insere TrDividers entre tiles adjacentes.',
      selectedValue: VariableOption(value: true),
      builders: _selectTileGroupBuildersAll,
    ),
    AttributeModel(
      name: 'showLabel',
      type: 'bool',
      description: 'Exibe o rótulo da seção acima do grupo.',
      selectedValue: VariableOption(value: false),
      builders: _selectTileGroupBuildersAll,
    ),
    AttributeModel(
      name: 'showDescription',
      type: 'bool',
      description: 'Exibe o texto auxiliar abaixo do grupo.',
      selectedValue: VariableOption(value: false),
      builders: _selectTileGroupBuildersAll,
    ),
    AttributeModel(
      name: 'showError',
      type: 'bool',
      description: 'Exibe a mensagem de erro abaixo do grupo.',
      selectedValue: VariableOption(value: false),
      builders: _selectTileGroupBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrSelectTileGroup].
class SelectTileGroupStorybookPage extends StatefulWidget {
  /// Cria uma [SelectTileGroupStorybookPage].
  const SelectTileGroupStorybookPage({super.key});

  @override
  Storybook<SelectTileGroupStorybookPage> createState() =>
      _SelectTileGroupStorybookPageState();
}

class _SelectTileGroupStorybookPageState
    extends Storybook<SelectTileGroupStorybookPage>
    with TrStorybookThemeMixin<SelectTileGroupStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<SelectTileGroupPresentationContext> _presentationContext =
      ValueNotifier<SelectTileGroupPresentationContext>(
        SelectTileGroupPresentationContext.shippingOptions,
      );

  @override
  void initState() {
    super.initState();
    multipleThemeSettings = MultipleThemeSettings(
      selectableThemes: <ThemeSettings>[
        ThemeSettings(
          title: 'Trama UI (claro / escuro)',
          light: trStorybookFmTheme(TrTheme.light()),
          dark: trStorybookFmTheme(TrTheme.dark()),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _presentationContext.dispose();
    super.dispose();
  }

  T? _knob<T>(String name) => getWhereAttribut(name) as T?;

  @override
  late final List<AttributeModel> attributes =
      _buildSelectTileGroupAttributes();

  @override
  String get title => 'TrSelectTileGroup';

  @override
  String get description =>
      'Lista agrupada de tiles selecionáveis com seleção única ou múltipla, '
      'controlador externo e validação via FormField.';

  @override
  String get nameObjectInDisplay => 'TrSelectTileGroup';

  @override
  OnBuildExtraAttributesConfigCustom? get extraAttributesConfigCustom =>
      _buildExtraConfig;

  @override
  void onUpdateTheme(MultipleThemeSettings multipleThemeSettings) {
    setState(() {
      _previewTheme = null;
    });
  }

  void _setAttribute(String name, dynamic value) {
    final attr = attributes.firstWhere((item) => item.name == name);
    if (value == null) {
      attr.selectedValue = VariableOption(value: null);
    } else if (value is Enum) {
      attr.selectedValue = VariableOption(
        value: value,
        textInDisplay: '$value',
        textInSelectedOptions: value.name,
      );
    } else {
      attr.selectedValue = VariableOption(value: value);
    }
  }

  void _applyQuickPreset(_SelectTileGroupQuickPreset preset) {
    _setAttribute('multiSelect', preset.multiSelect);
    _setAttribute('enabled', preset.enabled);
    _setAttribute('showDividers', preset.showDividers);
    _setAttribute('showLabel', preset.showLabel);
    _setAttribute('showDescription', preset.showDescription);
    _setAttribute('showError', preset.showError);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica seleção única/múltipla, rótulos, divisores e erro de validação.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  Widget _buildActiveGroup() {
    final multiSelect = _knob<bool>('multiSelect') ?? false;
    final enabled = _knob<bool>('enabled') ?? true;
    final showDividers = _knob<bool>('showDividers') ?? true;
    final showLabel = _knob<bool>('showLabel') ?? false;
    final showDescription = _knob<bool>('showDescription') ?? false;
    final showError = _knob<bool>('showError') ?? false;

    final tiles = <TrSelectTile<String>>[
      const TrSelectTile<String>(
        value: 'standard',
        title: Text('Entrega padrão'),
        subtitle: Text('5 a 7 dias úteis'),
        prefix: TrIcon(TrIcons.parcel),
      ),
      const TrSelectTile<String>(
        value: 'express',
        title: Text('Entrega expressa'),
        subtitle: Text('1 a 2 dias úteis'),
        prefix: TrIcon(TrIcons.lightning),
      ),
      const TrSelectTile<String>(
        value: 'pickup',
        title: Text('Retirar na loja'),
        subtitle: Text('Disponível hoje'),
        prefix: TrIcon(TrIcons.storefront),
      ),
    ];

    return TrSelectTileGroup<String>(
      multiSelect: multiSelect,
      enabled: enabled,
      showDividers: showDividers,
      initialValue: multiSelect
          ? const <String>{'standard'}
          : const <String>{'standard'},
      label: showLabel ? const Text('Forma de entrega') : null,
      description: showDescription
          ? const Text('Escolha aplicada ao endereço selecionado.')
          : null,
      error: showError ? const Text('Selecione uma forma de entrega.') : null,
      semanticsLabel: 'Formas de entrega',
      children: tiles,
    );
  }

  Widget _buildStage(TrTheme ds, SelectTileGroupPresentationContext context) {
    return StorybookSurfaceCard(child: _buildActiveGroup());
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<SelectTileGroupPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: SelectTileGroupPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) =>
          _buildStage(TrTheme.of(context), scenario),
    );
  }
}
