import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _contextMenuBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrContextMenu] no preview interativo.
enum ContextMenuPresentationContext {
  fileCard(
    label: 'Cartão de arquivo',
    caption: 'Menu acionado por clique secundário sobre um cartão de arquivo.',
  ),
  listRow(
    label: 'Linha de lista',
    caption: 'Ações rápidas acionadas por long-press em uma linha de listagem.',
  ),
  tableRow(
    label: 'Linha de tabela',
    caption: 'Menu de contexto sobre uma linha de tabela de dados.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada do alvo sobre uma superfície neutra.',
  );

  const ContextMenuPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _ContextMenuQuickPreset {
  const _ContextMenuQuickPreset({
    required this.title,
    required this.showIcons,
    required this.enableSecondaryTap,
    required this.enableLongPress,
    required this.closeOnSelect,
    required this.context,
  });

  final String title;
  final bool showIcons;
  final bool enableSecondaryTap;
  final bool enableLongPress;
  final bool closeOnSelect;
  final ContextMenuPresentationContext context;
}

const _quickPresets = <_ContextMenuQuickPreset>[
  _ContextMenuQuickPreset(
    title: 'Clique secundário',
    showIcons: true,
    enableSecondaryTap: true,
    enableLongPress: false,
    closeOnSelect: true,
    context: ContextMenuPresentationContext.fileCard,
  ),
  _ContextMenuQuickPreset(
    title: 'Long-press',
    showIcons: true,
    enableSecondaryTap: false,
    enableLongPress: true,
    closeOnSelect: true,
    context: ContextMenuPresentationContext.listRow,
  ),
  _ContextMenuQuickPreset(
    title: 'Ambos os gatilhos',
    showIcons: true,
    enableSecondaryTap: true,
    enableLongPress: true,
    closeOnSelect: true,
    context: ContextMenuPresentationContext.tableRow,
  ),
  _ContextMenuQuickPreset(
    title: 'Sem fechar ao selecionar',
    showIcons: false,
    enableSecondaryTap: true,
    enableLongPress: true,
    closeOnSelect: false,
    context: ContextMenuPresentationContext.fileCard,
  ),
];

List<AttributeModel> _buildContextMenuAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'showIcons',
      type: 'bool',
      description: 'Exibe ícones iniciais nos itens do menu.',
      selectedValue: VariableOption(value: true),
      builders: _contextMenuBuildersAll,
    ),
    AttributeModel(
      name: 'enableSecondaryTap',
      type: 'bool',
      description: 'Abre o menu com o clique secundário do mouse.',
      selectedValue: VariableOption(value: true),
      builders: _contextMenuBuildersAll,
    ),
    AttributeModel(
      name: 'enableLongPress',
      type: 'bool',
      description: 'Abre o menu por pressão longa em dispositivos touch.',
      selectedValue: VariableOption(value: true),
      builders: _contextMenuBuildersAll,
    ),
    AttributeModel(
      name: 'closeOnSelect',
      type: 'bool',
      description: 'Fecha o menu automaticamente ao selecionar um item.',
      selectedValue: VariableOption(value: true),
      builders: _contextMenuBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrContextMenu].
class ContextMenuStorybookPage extends StatefulWidget {
  /// Cria uma [ContextMenuStorybookPage].
  const ContextMenuStorybookPage({super.key});

  @override
  Storybook<ContextMenuStorybookPage> createState() =>
      _ContextMenuStorybookPageState();
}

class _ContextMenuStorybookPageState extends Storybook<ContextMenuStorybookPage>
    with TrStorybookThemeMixin<ContextMenuStorybookPage> {
  ThemeData? _previewTheme;

  final TrPopoverController _controller = TrPopoverController(
    initialShowing: true,
  );

  final ValueNotifier<ContextMenuPresentationContext> _presentationContext =
      ValueNotifier<ContextMenuPresentationContext>(
        ContextMenuPresentationContext.fileCard,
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
    _controller.dispose();
    _presentationContext.dispose();
    super.dispose();
  }

  T? _knob<T>(String name) => getWhereAttribut(name) as T?;

  @override
  late final List<AttributeModel> attributes = _buildContextMenuAttributes();

  @override
  String get title => 'TrContextMenu';

  @override
  String get description =>
      'Menu de contexto por clique secundário (desktop/web) ou toque longo, '
      'construído sobre TrPortal com dismissOnTapOutside e dismissOnEscape.';

  @override
  String get nameObjectInDisplay => 'TrContextMenu';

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

  void _applyQuickPreset(_ContextMenuQuickPreset preset) {
    _setAttribute('showIcons', preset.showIcons);
    _setAttribute('enableSecondaryTap', preset.enableSecondaryTap);
    _setAttribute('enableLongPress', preset.enableLongPress);
    _setAttribute('closeOnSelect', preset.closeOnSelect);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description:
          'Aplica gatilhos de mouse/toque e comportamento de fechamento.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  List<Widget> _buildMenu(bool showIcons) {
    Widget icon(TrIconData data) => TrIcon(data);

    return <Widget>[
      TrItemGroup(
        children: <Widget>[
          TrItem(
            title: const Text('Inspecionar'),
            prefix: showIcons ? icon(TrIcons.visibility) : null,
            onPress: () {},
          ),
          TrItem(
            title: const Text('Exportar'),
            prefix: showIcons ? icon(TrIcons.download) : null,
            onPress: () {},
          ),
          TrItem(
            title: const Text('Compartilhar'),
            prefix: showIcons ? icon(TrIcons.share) : null,
            onPress: () {},
          ),
        ],
      ),
    ];
  }

  Widget _buildTarget(TrTheme ds, ContextMenuPresentationContext context) {
    final label = switch (context) {
      ContextMenuPresentationContext.fileCard => 'Contrato_2026.pdf',
      ContextMenuPresentationContext.listRow => 'Relatório mensal de vendas',
      ContextMenuPresentationContext.tableRow => 'Pedido #4821',
      ContextMenuPresentationContext.standalone => 'Clique com o botão direito',
    };

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: ds.colors.surfaceContainerHighest,
        borderRadius: ds.borderRadius.sm,
      ),
      child: Row(
        children: <Widget>[
          TrIcon(TrIcons.file, color: ds.colors.onSurfaceVariant),
          SizedBox(width: ds.spacing.sm),
          Expanded(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: ds.typography.bodyMedium.copyWith(
                color: ds.colors.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStage(TrTheme ds, ContextMenuPresentationContext context) {
    final showIcons = _knob<bool>('showIcons') ?? true;
    final enableSecondaryTap = _knob<bool>('enableSecondaryTap') ?? true;
    final enableLongPress = _knob<bool>('enableLongPress') ?? true;
    final closeOnSelect = _knob<bool>('closeOnSelect') ?? true;

    return StorybookSurfaceCard(
      child: TrContextMenu(
        controller: _controller,
        enableSecondaryTap: enableSecondaryTap,
        enableLongPress: enableLongPress,
        closeOnSelect: closeOnSelect,
        semanticsLabel: 'Menu de contexto',
        menu: _buildMenu(showIcons),
        child: _buildTarget(ds, context),
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<ContextMenuPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: ContextMenuPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) =>
          _buildStage(TrTheme.of(context), scenario),
    );
  }
}
