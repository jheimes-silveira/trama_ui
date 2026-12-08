import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _pickerBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrPicker] no preview interativo.
enum PickerPresentationContext {
  month(
    label: 'Mês',
    caption: 'Seleção de mês em um relatório ou filtro temporal.',
  ),
  yearMonth(
    label: 'Ano / Mês',
    caption: 'Escolha combinada de ano e mês em um seletor de competência.',
  ),
  day(
    label: 'Dia',
    caption: 'Seleção de dia com rolagem contínua em um agendamento.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada do seletor sobre superfície neutra.',
  );

  const PickerPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _PickerQuickPreset {
  const _PickerQuickPreset({
    required this.title,
    required this.loop,
    required this.enabled,
    required this.context,
  });

  final String title;
  final bool loop;
  final bool enabled;
  final PickerPresentationContext context;
}

const _months = <String>[
  'Janeiro',
  'Fevereiro',
  'Março',
  'Abril',
  'Maio',
  'Junho',
];

const _quickPresets = <_PickerQuickPreset>[
  _PickerQuickPreset(
    title: 'Mês',
    loop: false,
    enabled: true,
    context: PickerPresentationContext.month,
  ),
  _PickerQuickPreset(
    title: 'Ano / Mês',
    loop: false,
    enabled: true,
    context: PickerPresentationContext.yearMonth,
  ),
  _PickerQuickPreset(
    title: 'Dia com loop',
    loop: true,
    enabled: true,
    context: PickerPresentationContext.day,
  ),
  _PickerQuickPreset(
    title: 'Desabilitado',
    loop: false,
    enabled: false,
    context: PickerPresentationContext.standalone,
  ),
];

List<AttributeModel> _buildPickerAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'loop',
      type: 'bool',
      description: 'Repete os itens continuamente na roda.',
      selectedValue: VariableOption(value: false),
      builders: _pickerBuildersAll,
    ),
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Habilita ou desabilita a interação.',
      selectedValue: VariableOption(value: true),
      builders: _pickerBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrPicker].
class PickerStorybookPage extends StatefulWidget {
  /// Cria uma [PickerStorybookPage].
  const PickerStorybookPage({super.key});

  @override
  Storybook<PickerStorybookPage> createState() => _PickerStorybookPageState();
}

class _PickerStorybookPageState extends Storybook<PickerStorybookPage>
    with TrStorybookThemeMixin<PickerStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<PickerPresentationContext> _presentationContext =
      ValueNotifier<PickerPresentationContext>(PickerPresentationContext.month);

  @override
  void initState() {
    super.initState();
    multipleThemeSettings = MultipleThemeSettings(
      selectableThemes: <ThemeSettings>[
        ThemeSettings(
          title: 'Trama UI (claro / escuro)',
          light: TrTheme.light(),
          dark: TrTheme.dark(),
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
  late final List<AttributeModel> attributes = _buildPickerAttributes();

  @override
  String get title => 'TrPicker';

  @override
  String get description =>
      'Seletor por rodas com uma ou várias colunas e suporte a loop contínuo. '
      'Alterne contextos reais e inspecione estados.';

  @override
  String get nameObjectInDisplay => 'TrPicker';

  @override
  OnBuildExtraAttributesConfigCustom? get extraAttributesConfigCustom =>
      _buildExtraConfig;

  @override
  void onUpdateTheme(MultipleThemeSettings multipleThemeSettings) {
    setState(() {
      _previewTheme = multipleThemeSettings.selectedThemes.currentTheme();
    });
  }

  void _setAttribute(String name, dynamic value) {
    final attr = attributes.firstWhere((item) => item.name == name);
    attr.selectedValue = VariableOption(value: value);
  }

  void _applyQuickPreset(_PickerQuickPreset preset) {
    _setAttribute('loop', preset.loop);
    _setAttribute('enabled', preset.enabled);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica combinações de colunas, loop e contexto.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  Widget _buildStage(TrTheme ds, PickerPresentationContext context) {
    final loop = _knob<bool>('loop') ?? false;
    final enabled = _knob<bool>('enabled') ?? true;

    final wheels = switch (context) {
      PickerPresentationContext.month => <TrPickerWheel>[
        TrPickerWheel(
          loop: loop,
          semanticsLabel: 'Mês',
          children: <Widget>[for (final m in _months) Text(m)],
        ),
      ],
      PickerPresentationContext.yearMonth => <TrPickerWheel>[
        TrPickerWheel.builder(
          loop: loop,
          itemCount: 8,
          semanticsLabel: 'Ano',
          builder: (context, index) => Text('${2024 + index}'),
        ),
        TrPickerWheel(
          semanticsLabel: 'Mês',
          children: <Widget>[for (final m in _months) Text(m)],
        ),
      ],
      PickerPresentationContext.day => <TrPickerWheel>[
        TrPickerWheel(
          loop: loop,
          semanticsLabel: 'Dia',
          children: <Widget>[for (var i = 1; i <= 31; i++) Text('$i')],
        ),
      ],
      PickerPresentationContext.standalone => <TrPickerWheel>[
        TrPickerWheel(
          loop: loop,
          semanticsLabel: 'Mês',
          children: <Widget>[for (final m in _months) Text(m)],
        ),
      ],
    };

    return StorybookSurfaceCard(
      child: TrPicker(
        wheels: wheels,
        enabled: enabled,
        onChanged: (_) {},
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<PickerPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: PickerPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) => _buildStage(TrTheme.of(context), scenario),
    );
  }
}
