import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _switchBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrSwitch] no preview interativo.
enum SwitchPresentationContext {
  notifications(
    label: 'Notificações',
    caption: 'Ativar notificações por e-mail nas preferências.',
  ),
  darkMode(
    label: 'Tema escuro',
    caption: 'Alternância de tema em configurações de aparência.',
  ),
  featureFlag(
    label: 'Recurso',
    caption: 'Ligar/desligar um recurso experimental.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada do interruptor sobre superfície neutra.',
  );

  const SwitchPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _SwitchQuickPreset {
  const _SwitchQuickPreset({
    required this.title,
    required this.value,
    required this.enabled,
    required this.context,
  });

  final String title;
  final bool value;
  final bool enabled;
  final SwitchPresentationContext context;
}

const _quickPresets = <_SwitchQuickPreset>[
  _SwitchQuickPreset(
    title: 'Ligado',
    value: true,
    enabled: true,
    context: SwitchPresentationContext.notifications,
  ),
  _SwitchQuickPreset(
    title: 'Desligado',
    value: false,
    enabled: true,
    context: SwitchPresentationContext.darkMode,
  ),
  _SwitchQuickPreset(
    title: 'Desabilitado',
    value: false,
    enabled: false,
    context: SwitchPresentationContext.standalone,
  ),
];

List<AttributeModel> _buildSwitchAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'value',
      type: 'bool',
      description: 'Estado ligado/desligado.',
      selectedValue: VariableOption(value: true),
      builders: _switchBuildersAll,
    ),
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Habilita ou desabilita o controle.',
      selectedValue: VariableOption(value: true),
      builders: _switchBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrSwitch].
class SwitchStorybookPage extends StatefulWidget {
  /// Cria uma [SwitchStorybookPage].
  const SwitchStorybookPage({super.key});

  @override
  Storybook<SwitchStorybookPage> createState() => _SwitchStorybookPageState();
}

class _SwitchStorybookPageState extends Storybook<SwitchStorybookPage>
    with TrStorybookThemeMixin<SwitchStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<SwitchPresentationContext> _presentationContext =
      ValueNotifier<SwitchPresentationContext>(
        SwitchPresentationContext.notifications,
      );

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
  late final List<AttributeModel> attributes = _buildSwitchAttributes();

  @override
  String get title => 'TrSwitch';

  @override
  String get description =>
      'Interruptor booleano animado com composição de TrLabel e Semantics. '
      'Alterne contextos reais e inspecione estados.';

  @override
  String get nameObjectInDisplay => 'TrSwitch';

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

  void _applyQuickPreset(_SwitchQuickPreset preset) {
    _setAttribute('value', preset.value);
    _setAttribute('enabled', preset.enabled);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica estados ligado/desligado e habilitação.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  Widget _buildStage(TrTheme ds, SwitchPresentationContext context) {
    final label = switch (context) {
      SwitchPresentationContext.notifications => 'Notificações por e-mail',
      SwitchPresentationContext.darkMode => 'Usar tema escuro',
      SwitchPresentationContext.featureFlag => 'Habilitar novo editor',
      SwitchPresentationContext.standalone => 'Ativar',
    };
    return StorybookSurfaceCard(
      child: TrSwitch(
        value: _knob<bool>('value') ?? true,
        enabled: _knob<bool>('enabled') ?? true,
        label: Text(label),
        onChanged: (_) {},
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<SwitchPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: SwitchPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) => _buildStage(TrTheme.of(context), scenario),
    );
  }
}
