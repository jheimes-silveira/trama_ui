import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _radioBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrRadio] no preview interativo.
enum RadioPresentationContext {
  payment(
    label: 'Pagamento',
    caption: 'Seleção exclusiva da forma de pagamento no checkout.',
  ),
  plan(
    label: 'Plano',
    caption: 'Escolha de plano de assinatura.',
  ),
  shipping(
    label: 'Entrega',
    caption: 'Escolha do tipo de frete disponível.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada do rádio sobre superfície neutra.',
  );

  const RadioPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _RadioQuickPreset {
  const _RadioQuickPreset({
    required this.title,
    required this.selected,
    required this.enabled,
    required this.context,
  });

  final String title;
  final bool selected;
  final bool enabled;
  final RadioPresentationContext context;
}

const _quickPresets = <_RadioQuickPreset>[
  _RadioQuickPreset(
    title: 'Selecionado',
    selected: true,
    enabled: true,
    context: RadioPresentationContext.payment,
  ),
  _RadioQuickPreset(
    title: 'Não selecionado',
    selected: false,
    enabled: true,
    context: RadioPresentationContext.plan,
  ),
  _RadioQuickPreset(
    title: 'Desabilitado',
    selected: false,
    enabled: false,
    context: RadioPresentationContext.standalone,
  ),
];

List<AttributeModel> _buildRadioAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'selected',
      type: 'bool',
      description: 'Define se este rádio é o item selecionado do grupo.',
      selectedValue: VariableOption(value: true),
      builders: _radioBuildersAll,
    ),
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Habilita ou desabilita a interação.',
      selectedValue: VariableOption(value: true),
      builders: _radioBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrRadio].
class RadioStorybookPage extends StatefulWidget {
  /// Cria uma [RadioStorybookPage].
  const RadioStorybookPage({super.key});

  @override
  Storybook<RadioStorybookPage> createState() => _RadioStorybookPageState();
}

class _RadioStorybookPageState extends Storybook<RadioStorybookPage>
    with TrStorybookThemeMixin<RadioStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<RadioPresentationContext> _presentationContext =
      ValueNotifier<RadioPresentationContext>(
        RadioPresentationContext.payment,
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
  late final List<AttributeModel> attributes = _buildRadioAttributes();

  @override
  String get title => 'TrRadio';

  @override
  String get description =>
      'Controle de seleção exclusiva tipado com composição de TrLabel e '
      'Semantics. Alterne contextos reais e inspecione estados.';

  @override
  String get nameObjectInDisplay => 'TrRadio';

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

  void _applyQuickPreset(_RadioQuickPreset preset) {
    _setAttribute('selected', preset.selected);
    _setAttribute('enabled', preset.enabled);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica seleção e habilitação em contextos reais.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  Widget _buildStage(TrTheme ds, RadioPresentationContext context) {
    final label = switch (context) {
      RadioPresentationContext.payment => 'Cartão de crédito',
      RadioPresentationContext.plan => 'Plano anual',
      RadioPresentationContext.shipping => 'Frete expresso',
      RadioPresentationContext.standalone => 'Opção',
    };
    final selected = _knob<bool>('selected') ?? true;
    return StorybookSurfaceCard(
      child: TrRadio<String>(
        value: 'option',
        groupValue: selected ? 'option' : 'other',
        enabled: _knob<bool>('enabled') ?? true,
        label: Text(label),
        onChanged: (_) {},
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<RadioPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: RadioPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) => _buildStage(TrTheme.of(context), scenario),
    );
  }
}
