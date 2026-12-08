import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _popoverMenuBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrPopoverMenu] no preview interativo.
enum PopoverMenuPresentationContext {
  actionsMenu(
    label: 'Ações de item',
    caption: 'Menu de ações rápidas ancorado a uma linha de listagem.',
  ),
  sortMenu(
    label: 'Ordenação',
    caption: 'Menu de critérios de ordenação em uma barra de resultados.',
  ),
  accountMenu(
    label: 'Menu de conta',
    caption: 'Menu de conta com grupos separados por um divisor.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada do gatilho sobre uma superfície neutra.',
  );

  const PopoverMenuPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _PopoverMenuQuickPreset {
  const _PopoverMenuQuickPreset({
    required this.title,
    required this.closeOnSelect,
    required this.showIcons,
    required this.showSecondGroup,
    required this.context,
  });

  final String title;
  final bool closeOnSelect;
  final bool showIcons;
  final bool showSecondGroup;
  final PopoverMenuPresentationContext context;
}

const _quickPresets = <_PopoverMenuQuickPreset>[
  _PopoverMenuQuickPreset(
    title: 'Ações',
    closeOnSelect: true,
    showIcons: true,
    showSecondGroup: false,
    context: PopoverMenuPresentationContext.actionsMenu,
  ),
  _PopoverMenuQuickPreset(
    title: 'Ordenação',
    closeOnSelect: true,
    showIcons: false,
    showSecondGroup: false,
    context: PopoverMenuPresentationContext.sortMenu,
  ),
  _PopoverMenuQuickPreset(
    title: 'Com grupos',
    closeOnSelect: false,
    showIcons: true,
    showSecondGroup: true,
    context: PopoverMenuPresentationContext.accountMenu,
  ),
  _PopoverMenuQuickPreset(
    title: 'Sem fechar ao selecionar',
    closeOnSelect: false,
    showIcons: true,
    showSecondGroup: false,
    context: PopoverMenuPresentationContext.actionsMenu,
  ),
];

List<AttributeModel> _buildPopoverMenuAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'closeOnSelect',
      type: 'bool',
      description: 'Fecha o menu automaticamente ao selecionar um item.',
      selectedValue: VariableOption(value: true),
      builders: _popoverMenuBuildersAll,
    ),
    AttributeModel(
      name: 'showIcons',
      type: 'bool',
      description: 'Exibe ícones iniciais nos itens do menu.',
      selectedValue: VariableOption(value: true),
      builders: _popoverMenuBuildersAll,
    ),
    AttributeModel(
      name: 'showSecondGroup',
      type: 'bool',
      description: 'Adiciona um segundo grupo de itens separado por divisor.',
      selectedValue: VariableOption(value: false),
      builders: _popoverMenuBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrPopoverMenu].
class PopoverMenuStorybookPage extends StatefulWidget {
  /// Cria uma [PopoverMenuStorybookPage].
  const PopoverMenuStorybookPage({super.key});

  @override
  Storybook<PopoverMenuStorybookPage> createState() =>
      _PopoverMenuStorybookPageState();
}

class _PopoverMenuStorybookPageState
    extends Storybook<PopoverMenuStorybookPage>
    with TrStorybookThemeMixin<PopoverMenuStorybookPage> {
  ThemeData? _previewTheme;

  final TrPopoverController _controller =
      TrPopoverController(initialShowing: true);

  final ValueNotifier<PopoverMenuPresentationContext> _presentationContext =
      ValueNotifier<PopoverMenuPresentationContext>(
        PopoverMenuPresentationContext.actionsMenu,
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
    _controller.dispose();
    _presentationContext.dispose();
    super.dispose();
  }

  T? _knob<T>(String name) => getWhereAttribut(name) as T?;

  @override
  late final List<AttributeModel> attributes = _buildPopoverMenuAttributes();

  @override
  String get title => 'TrPopoverMenu';

  @override
  String get description =>
      'Menu popover ancorado que compõe TrPopover com TrItemGroup/TrItem, '
      'fechando ao selecionar, tocar fora ou pressionar Escape.';

  @override
  String get nameObjectInDisplay => 'TrPopoverMenu';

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

  void _applyQuickPreset(_PopoverMenuQuickPreset preset) {
    _setAttribute('closeOnSelect', preset.closeOnSelect);
    _setAttribute('showIcons', preset.showIcons);
    _setAttribute('showSecondGroup', preset.showSecondGroup);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica grupos, ícones e comportamento de fechamento.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  List<Widget> _buildMenu(bool showIcons, bool showSecondGroup) {
    Widget icon(TrIconData data) => TrIcon(data);

    final primary = TrItemGroup(
      children: <Widget>[
        TrItem(
          title: const Text('Editar'),
          prefix: showIcons ? icon(TrIcons.pencil) : null,
          onPress: () {},
        ),
        TrItem(
          title: const Text('Duplicar'),
          prefix: showIcons ? icon(TrIcons.copy) : null,
          onPress: () {},
        ),
        TrItem(
          title: const Text('Compartilhar'),
          prefix: showIcons ? icon(TrIcons.share) : null,
          onPress: () {},
        ),
      ],
    );

    if (!showSecondGroup) {
      return <Widget>[primary];
    }

    return <Widget>[
      primary,
      TrItemGroup(
        children: <Widget>[
          TrItem(
            title: const Text('Arquivar'),
            prefix: showIcons ? icon(TrIcons.inventory) : null,
            onPress: () {},
          ),
          TrItem(
            title: const Text('Excluir'),
            prefix: showIcons ? icon(TrIcons.remove) : null,
            onPress: () {},
          ),
        ],
      ),
    ];
  }

  Widget _buildStage(TrTheme ds, PopoverMenuPresentationContext context) {
    final closeOnSelect = _knob<bool>('closeOnSelect') ?? true;
    final showIcons = _knob<bool>('showIcons') ?? true;
    final showSecondGroup = _knob<bool>('showSecondGroup') ?? false;

    return StorybookSurfaceCard(
      child: Center(
        child: TrPopoverMenu(
          controller: _controller,
          closeOnSelect: closeOnSelect,
          semanticsLabel: 'Menu de ações',
          menu: _buildMenu(showIcons, showSecondGroup),
          builder: (targetContext, controller, _) => TrButton(
            label: 'Abrir menu',
            variant: TrButtonVariant.outline,
            suffix: const TrIcon(TrIcons.chevronDown),
            onPressed: controller.toggle,
          ),
        ),
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<PopoverMenuPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: PopoverMenuPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) =>
          _buildStage(TrTheme.of(context), scenario),
    );
  }
}
