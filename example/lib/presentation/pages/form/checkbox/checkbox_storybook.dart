import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _checkboxBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrCheckbox] no preview interativo.
enum CheckboxPresentationContext {
  terms(
    label: 'Termos',
    caption: 'Aceite dos termos de uso em um cadastro.',
  ),
  preferences(
    label: 'Preferências',
    caption: 'Seleção de opções de configuração da conta.',
  ),
  filters(
    label: 'Filtros',
    caption: 'Combinação de filtros em uma listagem.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada do checkbox sobre superfície neutra.',
  );

  const CheckboxPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _CheckboxQuickPreset {
  const _CheckboxQuickPreset({
    required this.title,
    required this.value,
    required this.enabled,
    required this.context,
  });

  final String title;
  final bool value;
  final bool enabled;
  final CheckboxPresentationContext context;
}

const _quickPresets = <_CheckboxQuickPreset>[
  _CheckboxQuickPreset(
    title: 'Aceito',
    value: true,
    enabled: true,
    context: CheckboxPresentationContext.terms,
  ),
  _CheckboxQuickPreset(
    title: 'Não aceito',
    value: false,
    enabled: true,
    context: CheckboxPresentationContext.terms,
  ),
  _CheckboxQuickPreset(
    title: 'Filtro ativo',
    value: true,
    enabled: true,
    context: CheckboxPresentationContext.filters,
  ),
  _CheckboxQuickPreset(
    title: 'Desabilitado',
    value: true,
    enabled: false,
    context: CheckboxPresentationContext.standalone,
  ),
];

List<AttributeModel> _buildCheckboxAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'value',
      type: 'bool',
      description: 'Estado marcado/desmarcado.',
      selectedValue: VariableOption(value: true),
      builders: _checkboxBuildersAll,
    ),
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Habilita ou desabilita o controle.',
      selectedValue: VariableOption(value: true),
      builders: _checkboxBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrCheckbox].
class CheckboxStorybookPage extends StatefulWidget {
  /// Cria uma [CheckboxStorybookPage].
  const CheckboxStorybookPage({super.key});

  @override
  Storybook<CheckboxStorybookPage> createState() =>
      _CheckboxStorybookPageState();
}

class _CheckboxStorybookPageState extends Storybook<CheckboxStorybookPage>
    with TrStorybookThemeMixin<CheckboxStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<CheckboxPresentationContext> _presentationContext =
      ValueNotifier<CheckboxPresentationContext>(
        CheckboxPresentationContext.terms,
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
  late final List<AttributeModel> attributes = _buildCheckboxAttributes();

  @override
  String get title => 'TrCheckbox';

  @override
  String get description =>
      'Caixa de seleção com rótulo, descrição e estados habilitado/desabilitado. '
      'Alterne contextos reais e inspecione knobs.';

  @override
  String get nameObjectInDisplay => 'TrCheckbox';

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

  void _applyQuickPreset(_CheckboxQuickPreset preset) {
    _setAttribute('value', preset.value);
    _setAttribute('enabled', preset.enabled);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica estado marcado e habilitação em contextos reais.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  Widget _buildStage(TrTheme ds, CheckboxPresentationContext context) {
    final label = switch (context) {
      CheckboxPresentationContext.terms => 'Aceito os termos de uso',
      CheckboxPresentationContext.preferences => 'Receber novidades por e-mail',
      CheckboxPresentationContext.filters => 'Somente itens em estoque',
      CheckboxPresentationContext.standalone => 'Opção',
    };
    return StorybookSurfaceCard(
      child: TrCheckbox(
        value: _knob<bool>('value') ?? true,
        enabled: _knob<bool>('enabled') ?? true,
        label: Text(label),
        onChanged: (_) {},
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<CheckboxPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: CheckboxPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) => _buildStage(TrTheme.of(context), scenario),
    );
  }
}
