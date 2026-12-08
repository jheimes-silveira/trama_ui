import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _buttonBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrButton] no preview interativo.
enum ButtonPresentationContext {
  checkout(
    label: 'Checkout',
    caption: 'Ação primária de finalizar a compra em um carrinho.',
  ),
  form(
    label: 'Formulário',
    caption: 'Botão de salvar dentro de um formulário de edição.',
  ),
  toolbar(
    label: 'Barra de ações',
    caption: 'Ações secundárias em uma barra de ferramentas.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada do botão sobre superfície neutra.',
  );

  const ButtonPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

TrButtonVariant _variantFor(ButtonPresentationContext context) {
  return switch (context) {
    ButtonPresentationContext.checkout => TrButtonVariant.primary,
    ButtonPresentationContext.form => TrButtonVariant.secondary,
    ButtonPresentationContext.toolbar => TrButtonVariant.outline,
    ButtonPresentationContext.standalone => TrButtonVariant.ghost,
  };
}

class _ButtonQuickPreset {
  const _ButtonQuickPreset({
    required this.title,
    required this.isLoading,
    required this.enabled,
    required this.context,
  });

  final String title;
  final bool isLoading;
  final bool enabled;
  final ButtonPresentationContext context;
}

const _quickPresets = <_ButtonQuickPreset>[
  _ButtonQuickPreset(
    title: 'Finalizar compra',
    isLoading: false,
    enabled: true,
    context: ButtonPresentationContext.checkout,
  ),
  _ButtonQuickPreset(
    title: 'Salvando...',
    isLoading: true,
    enabled: true,
    context: ButtonPresentationContext.form,
  ),
  _ButtonQuickPreset(
    title: 'Barra de ações',
    isLoading: false,
    enabled: true,
    context: ButtonPresentationContext.toolbar,
  ),
  _ButtonQuickPreset(
    title: 'Desabilitado',
    isLoading: false,
    enabled: false,
    context: ButtonPresentationContext.standalone,
  ),
];

List<AttributeModel> _buildButtonAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'isLoading',
      type: 'bool',
      description: 'Exibe indicador de progresso e bloqueia onPressed.',
      selectedValue: VariableOption(value: false),
      builders: _buttonBuildersAll,
    ),
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Quando falso, renderiza com onPressed nulo (desabilitado).',
      selectedValue: VariableOption(value: true),
      builders: _buttonBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrButton].
class ButtonStorybookPage extends StatefulWidget {
  /// Cria uma [ButtonStorybookPage].
  const ButtonStorybookPage({super.key});

  @override
  Storybook<ButtonStorybookPage> createState() => _ButtonStorybookPageState();
}

class _ButtonStorybookPageState extends Storybook<ButtonStorybookPage>
    with TrStorybookThemeMixin<ButtonStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<ButtonPresentationContext> _presentationContext =
      ValueNotifier<ButtonPresentationContext>(
        ButtonPresentationContext.checkout,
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
  late final List<AttributeModel> attributes = _buildButtonAttributes();

  @override
  String get title => 'TrButton';

  @override
  String get description =>
      'Botão com variantes semânticas, modo ícone e estado de carregamento. '
      'Alterne contextos reais e inspecione estados.';

  @override
  String get nameObjectInDisplay => 'TrButton';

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

  void _applyQuickPreset(_ButtonQuickPreset preset) {
    _setAttribute('isLoading', preset.isLoading);
    _setAttribute('enabled', preset.enabled);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica estados de carregamento, habilitação e contexto.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  Widget _buildStage(TrTheme ds, ButtonPresentationContext context) {
    final enabled = _knob<bool>('enabled') ?? true;
    return StorybookSurfaceCard(
      child: TrButton(
        label: 'Confirmar',
        variant: _variantFor(context),
        isLoading: _knob<bool>('isLoading') ?? false,
        onPressed: enabled ? () {} : null,
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<ButtonPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: ButtonPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) => _buildStage(TrTheme.of(context), scenario),
    );
  }
}
