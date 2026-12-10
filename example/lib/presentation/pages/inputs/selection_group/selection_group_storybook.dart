import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _selectionGroupBuildersAll = <String>[''];

/// Contextos reais de apresentação do grupo de seleção no preview interativo.
enum SelectionGroupPresentationContext {
  status(
    label: 'Status',
    caption: 'Filtro de status com seleção exclusiva (modo rádio).',
  ),
  period(
    label: 'Período',
    caption: 'Filtro de período com opções mutuamente exclusivas.',
  ),
  channels(
    label: 'Canais',
    caption: 'Seleção múltipla de canais de notificação (modo checkbox).',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada do grupo sobre superfície neutra.',
  );

  const SelectionGroupPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _SelectionGroupQuickPreset {
  const _SelectionGroupQuickPreset({
    required this.title,
    required this.enabled,
    required this.context,
  });

  final String title;
  final bool enabled;
  final SelectionGroupPresentationContext context;
}

const _quickPresets = <_SelectionGroupQuickPreset>[
  _SelectionGroupQuickPreset(
    title: 'Status',
    enabled: true,
    context: SelectionGroupPresentationContext.status,
  ),
  _SelectionGroupQuickPreset(
    title: 'Período',
    enabled: true,
    context: SelectionGroupPresentationContext.period,
  ),
  _SelectionGroupQuickPreset(
    title: 'Canais',
    enabled: true,
    context: SelectionGroupPresentationContext.channels,
  ),
  _SelectionGroupQuickPreset(
    title: 'Desabilitado',
    enabled: false,
    context: SelectionGroupPresentationContext.standalone,
  ),
];

List<AttributeModel> _buildSelectionGroupAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Habilita ou desabilita a interação do grupo.',
      selectedValue: VariableOption(value: true),
      builders: _selectionGroupBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o grupo de seleção ([TrSelectGroup]).
class SelectionGroupStorybookPage extends StatefulWidget {
  /// Cria uma [SelectionGroupStorybookPage].
  const SelectionGroupStorybookPage({super.key});

  @override
  Storybook<SelectionGroupStorybookPage> createState() =>
      _SelectionGroupStorybookPageState();
}

class _SelectionGroupStorybookPageState
    extends Storybook<SelectionGroupStorybookPage>
    with TrStorybookThemeMixin<SelectionGroupStorybookPage> {
  ThemeData? _previewTheme;

  final TrSelectGroupController<String> _radio =
      TrSelectGroupController<String>.radio(value: 'all');
  final TrSelectGroupController<String> _checkbox =
      TrSelectGroupController<String>.checkbox();

  final ValueNotifier<SelectionGroupPresentationContext> _presentationContext =
      ValueNotifier<SelectionGroupPresentationContext>(
        SelectionGroupPresentationContext.status,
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
    _radio.dispose();
    _checkbox.dispose();
    _presentationContext.dispose();
    super.dispose();
  }

  T? _knob<T>(String name) => getWhereAttribut(name) as T?;

  @override
  late final List<AttributeModel> attributes = _buildSelectionGroupAttributes();

  @override
  String get title => 'TrSelectGroup';

  @override
  String get description =>
      'Grupo de seleção com modos rádio e checkbox, integrado à validação de '
      'Form. Alterne contextos reais e inspecione o estado habilitado.';

  @override
  String get nameObjectInDisplay => 'TrSelectGroup';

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
    attr.selectedValue = VariableOption(value: value);
  }

  void _applyQuickPreset(_SelectionGroupQuickPreset preset) {
    _setAttribute('enabled', preset.enabled);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica modo de seleção e contexto real.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  Widget _buildStage(TrTheme ds, SelectionGroupPresentationContext context) {
    final enabled = _knob<bool>('enabled') ?? true;

    if (context == SelectionGroupPresentationContext.channels) {
      return StorybookSurfaceCard(
        child: TrSelectGroup<String>.checkbox(
          controller: _checkbox,
          enabled: enabled,
          label: const Text('Canais de notificação'),
          items: const <TrSelectGroupItem<String>>[
            TrSelectGroupItem<String>(value: 'Email', label: Text('E-mail')),
            TrSelectGroupItem<String>(value: 'Push', label: Text('Push')),
            TrSelectGroupItem<String>(value: 'SMS', label: Text('SMS')),
          ],
        ),
      );
    }

    final items = context == SelectionGroupPresentationContext.period
        ? const <TrSelectGroupItem<String>>[
            TrSelectGroupItem<String>(value: 'today', label: Text('Hoje')),
            TrSelectGroupItem<String>(value: 'week', label: Text('Semana')),
            TrSelectGroupItem<String>(value: 'month', label: Text('Mês')),
          ]
        : const <TrSelectGroupItem<String>>[
            TrSelectGroupItem<String>(value: 'all', label: Text('Todos')),
            TrSelectGroupItem<String>(value: 'active', label: Text('Ativos')),
            TrSelectGroupItem<String>(
              value: 'inactive',
              label: Text('Inativos'),
            ),
          ];
    final label = context == SelectionGroupPresentationContext.period
        ? 'Período'
        : 'Status';

    return StorybookSurfaceCard(
      child: TrSelectGroup<String>.radio(
        controller: _radio,
        enabled: enabled,
        label: Text(label),
        items: items,
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<SelectionGroupPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: SelectionGroupPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) =>
          _buildStage(TrTheme.of(context), scenario),
    );
  }
}
