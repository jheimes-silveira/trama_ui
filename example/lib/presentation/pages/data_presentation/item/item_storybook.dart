import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';

const _itemBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrItem] no preview interativo.
enum ItemPresentationContext {
  settingsList(
    label: 'Configurações',
    caption:
        'Linha de navegação em uma lista de preferências da conta.',
  ),
  inbox(
    label: 'Caixa de entrada',
    caption:
        'Item de lista com metadados à direita e ação de abrir detalhes.',
  ),
  menu(
    label: 'Menu',
    caption:
        'Entrada de menu com ícone inicial, rótulo e chevron de navegação.',
  ),
  standalone(
    label: 'Isolado',
    caption:
        'Visualização focada do item sobre superfície neutra para inspeção.',
  );

  const ItemPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _ItemQuickPreset {
  const _ItemQuickPreset({
    required this.title,
    required this.itemTitle,
    required this.itemSubtitle,
    required this.itemDetails,
    required this.showPrefix,
    required this.showSuffix,
    required this.selected,
    required this.enabled,
    required this.semanticsLabel,
    required this.context,
  });

  final String title;
  final String itemTitle;
  final String? itemSubtitle;
  final String? itemDetails;
  final bool showPrefix;
  final bool showSuffix;
  final bool selected;
  final bool enabled;
  final String? semanticsLabel;
  final ItemPresentationContext context;
}

const _quickPresets = <_ItemQuickPreset>[
  _ItemQuickPreset(
    title: 'Padrão',
    itemTitle: 'Notificações do sistema',
    itemSubtitle: 'Alertas de pedidos e faturamento',
    itemDetails: null,
    showPrefix: true,
    showSuffix: true,
    selected: false,
    enabled: true,
    semanticsLabel: null,
    context: ItemPresentationContext.settingsList,
  ),
  _ItemQuickPreset(
    title: 'Selecionado',
    itemTitle: 'Resumo semanal',
    itemSubtitle: 'Enviado toda segunda-feira',
    itemDetails: null,
    showPrefix: true,
    showSuffix: true,
    selected: true,
    enabled: true,
    semanticsLabel: null,
    context: ItemPresentationContext.settingsList,
  ),
  _ItemQuickPreset(
    title: 'Desabilitado',
    itemTitle: 'Modo avançado',
    itemSubtitle: 'Disponível apenas no plano Enterprise',
    itemDetails: null,
    showPrefix: true,
    showSuffix: false,
    selected: false,
    enabled: false,
    semanticsLabel: null,
    context: ItemPresentationContext.settingsList,
  ),
  _ItemQuickPreset(
    title: 'Com metadados',
    itemTitle: 'Fatura de agosto',
    itemSubtitle: 'Paga em 12/08',
    itemDetails: 'R\$ 240,00',
    showPrefix: false,
    showSuffix: true,
    selected: false,
    enabled: true,
    semanticsLabel: 'Fatura de agosto, R\$ 240,00',
    context: ItemPresentationContext.inbox,
  ),
  _ItemQuickPreset(
    title: 'Entrada de menu',
    itemTitle: 'Segurança',
    itemSubtitle: null,
    itemDetails: null,
    showPrefix: true,
    showSuffix: true,
    selected: false,
    enabled: true,
    semanticsLabel: null,
    context: ItemPresentationContext.menu,
  ),
];

List<AttributeModel> _buildItemAttributes() {
  return <AttributeModel>[
    AttributeModel.string(
      name: 'title',
      description: 'Rótulo principal do item.',
      selectedValue: 'Notificações do sistema',
      builders: _itemBuildersAll,
    ),
    AttributeModel.string(
      name: 'subtitle',
      description: 'Linha secundária opcional abaixo do título.',
      selectedValue: 'Alertas de pedidos e faturamento',
      canBeNull: true,
      builders: _itemBuildersAll,
    ),
    AttributeModel.string(
      name: 'details',
      description: 'Metadados opcionais exibidos antes do sufixo.',
      selectedValue: null,
      canBeNull: true,
      builders: _itemBuildersAll,
    ),
    AttributeModel(
      name: 'showPrefix',
      type: 'bool',
      description: 'Exibe ícone/avatar inicial (prefix).',
      selectedValue: VariableOption(value: true),
      builders: _itemBuildersAll,
    ),
    AttributeModel(
      name: 'showSuffix',
      type: 'bool',
      description: 'Exibe ícone/controle final (suffix).',
      selectedValue: VariableOption(value: true),
      builders: _itemBuildersAll,
    ),
    AttributeModel(
      name: 'selected',
      type: 'bool',
      description: 'Marca o item como selecionado.',
      selectedValue: VariableOption(value: false),
      builders: _itemBuildersAll,
    ),
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Habilita ou desabilita a interação do item.',
      selectedValue: VariableOption(value: true),
      builders: _itemBuildersAll,
    ),
    AttributeModel.string(
      name: 'semanticsLabel',
      description: 'Rótulo acessível explícito (vazio/nulo = derivado).',
      selectedValue: null,
      canBeNull: true,
      builders: _itemBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrItem].
class ItemStorybookPage extends StatefulWidget {
  /// Cria uma [ItemStorybookPage].
  const ItemStorybookPage({super.key});

  @override
  Storybook<ItemStorybookPage> createState() => _ItemStorybookPageState();
}

class _ItemStorybookPageState extends Storybook<ItemStorybookPage>
    with TrStorybookThemeMixin<ItemStorybookPage> {
  ThemeData? _previewTheme;
  int _tapCount = 0;

  final ValueNotifier<ItemPresentationContext> _presentationContext =
      ValueNotifier<ItemPresentationContext>(
        ItemPresentationContext.settingsList,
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
  late final List<AttributeModel> attributes = _buildItemAttributes();

  @override
  String get title => 'TrItem';

  @override
  String get description =>
      'Linha estruturada para listas e menus com prefix, title, subtitle, details '
      'e suffix, respondendo a estados hover, pressed, selected e disabled.';

  @override
  String get nameObjectInDisplay => 'TrItem';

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
    } else {
      attr.selectedValue = VariableOption(value: value);
    }
  }

  void _applyQuickPreset(_ItemQuickPreset preset) {
    _setAttribute('title', preset.itemTitle);
    _setAttribute('subtitle', preset.itemSubtitle);
    _setAttribute('details', preset.itemDetails);
    _setAttribute('showPrefix', preset.showPrefix);
    _setAttribute('showSuffix', preset.showSuffix);
    _setAttribute('selected', preset.selected);
    _setAttribute('enabled', preset.enabled);
    _setAttribute('semanticsLabel', preset.semanticsLabel);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    final ds = TrTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          'Cenários prontos',
          style: ds.typography.titleSmall.copyWith(
            color: ds.colors.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: ds.spacing.xxs),
        Text(
          'Aplica combinações reais de conteúdo, estado e metadados.',
          style: ds.typography.bodySmall.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
        SizedBox(height: ds.spacing.xs),
        Wrap(
          spacing: ds.spacing.xs,
          runSpacing: ds.spacing.xs,
          children: <Widget>[
            for (final preset in _quickPresets)
              _StoryOptionChip(
                label: preset.title,
                onTap: () => _applyQuickPreset(preset),
              ),
          ],
        ),
      ],
    );
  }

  TrItem _buildActiveItem(TrTheme ds) {
    final rawTitle = _knob<String>('title');
    final rawSubtitle = _knob<String>('subtitle');
    final rawDetails = _knob<String>('details');
    final rawSemantics = _knob<String>('semanticsLabel');

    final title = (rawTitle != null && rawTitle.isNotEmpty) ? rawTitle : '—';
    final subtitle = (rawSubtitle != null && rawSubtitle.isNotEmpty)
        ? rawSubtitle
        : null;
    final details = (rawDetails != null && rawDetails.isNotEmpty)
        ? rawDetails
        : null;
    final semanticsLabel = (rawSemantics != null && rawSemantics.isNotEmpty)
        ? rawSemantics
        : null;

    final showPrefix = _knob<bool>('showPrefix') ?? false;
    final showSuffix = _knob<bool>('showSuffix') ?? false;
    final selected = _knob<bool>('selected') ?? false;
    final enabled = _knob<bool>('enabled') ?? true;

    return TrItem(
      enabled: enabled,
      selected: selected,
      prefix: showPrefix ? TrIcon(TrIcons.notifications) : null,
      title: Text(title),
      subtitle: subtitle != null ? Text(subtitle) : null,
      details: details != null ? Text(details) : null,
      suffix: showSuffix ? TrIcon(TrIcons.chevronRight) : null,
      semanticsLabel: semanticsLabel,
      onPress: enabled ? () => setState(() => _tapCount++) : null,
    );
  }

  Widget _buildFrame({
    required TrTheme ds,
    required ItemPresentationContext context,
    required TrItem item,
  }) {
    if (context == ItemPresentationContext.standalone) {
      return _buildSurfaceCard(ds, child: item);
    }

    final String header = switch (context) {
      ItemPresentationContext.settingsList => 'Preferências da conta',
      ItemPresentationContext.inbox => 'Faturas recentes',
      ItemPresentationContext.menu => 'Navegação',
      ItemPresentationContext.standalone => 'Inspeção',
    };

    return _buildSurfaceCard(
      ds,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(
            header,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: ds.typography.titleSmall.copyWith(
              color: ds.colors.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: ds.spacing.xs),
          item,
        ],
      ),
    );
  }

  Widget _buildSurfaceCard(TrTheme ds, {required Widget child}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(ds.spacing.sm),
      decoration: BoxDecoration(
        color: ds.colors.surface,
        borderRadius: ds.borderRadius.md,
        border: Border.all(color: ds.colors.outlineVariant),
      ),
      child: child,
    );
  }

  Widget _buildContextSelector(
    TrTheme ds,
    ItemPresentationContext activeContext,
  ) {
    return Wrap(
      spacing: ds.spacing.xs,
      runSpacing: ds.spacing.xs,
      children: <Widget>[
        for (final scenario in ItemPresentationContext.values)
          GestureDetector(
            onTap: () => _presentationContext.value = scenario,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              padding: EdgeInsets.symmetric(
                horizontal: ds.spacing.sm,
                vertical: ds.spacing.xxs + 2,
              ),
              decoration: BoxDecoration(
                color: activeContext == scenario
                    ? ds.colors.primaryContainer
                    : ds.colors.surface,
                borderRadius: ds.borderRadius.sm,
                border: Border.all(
                  color: activeContext == scenario
                      ? ds.colors.primary
                      : ds.colors.outlineVariant,
                ),
              ),
              child: Text(
                scenario.label,
                style: ds.typography.labelSmall.copyWith(
                  color: activeContext == scenario
                      ? ds.colors.onPrimaryContainer
                      : ds.colors.onSurfaceVariant,
                  fontWeight: activeContext == scenario
                      ? FontWeight.w600
                      : FontWeight.w500,
                ),
              ),
            ),
          ),
      ],
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    final effectiveTheme = _previewTheme ?? Theme.of(context);

    return Theme(
      data: effectiveTheme,
      child: Builder(
        builder: (previewContext) {
          final ds = TrTheme.of(previewContext);

          return Scaffold(
            backgroundColor: ds.colors.background,
            body: ValueListenableBuilder<ItemPresentationContext>(
              valueListenable: _presentationContext,
              builder: (context, scenario, _) {
                final item = _buildActiveItem(ds);

                return Center(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(ds.spacing.md),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 460),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          _buildContextSelector(ds, scenario),
                          SizedBox(height: ds.spacing.sm),
                          _buildFrame(ds: ds, context: scenario, item: item),
                          if (_knob<bool>('enabled') ?? true) ...<Widget>[
                            SizedBox(height: ds.spacing.sm),
                            Text(
                              'Interações registradas: $_tapCount',
                              textAlign: TextAlign.center,
                              style: ds.typography.labelSmall.copyWith(
                                color: ds.colors.onSurfaceVariant,
                              ),
                            ),
                          ],
                          SizedBox(height: ds.spacing.xs),
                          Text(
                            scenario.caption,
                            style: ds.typography.bodySmall.copyWith(
                              color: ds.colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  @override
  String updatePreviewCode(
    List<AttributeModel> attributes, {
    int level = 1,
    String? newNameClass,
    required String selectedConstructor,
  }) {
    super.updatePreviewCode(
      attributes,
      level: level,
      newNameClass: newNameClass,
      selectedConstructor: selectedConstructor,
    );
    final title = _knob<String>('title') ?? '';
    final subtitle = _knob<String>('subtitle');
    final details = _knob<String>('details');
    final showPrefix = _knob<bool>('showPrefix') ?? false;
    final showSuffix = _knob<bool>('showSuffix') ?? false;
    final selected = _knob<bool>('selected') ?? false;
    final enabled = _knob<bool>('enabled') ?? true;

    final lines = <String>[
      'TrItem(',
      if (showPrefix) '  prefix: const Icon(Icons.notifications),',
      "  title: const Text('$title'),",
      if (subtitle != null && subtitle.isNotEmpty)
        "  subtitle: const Text('$subtitle'),",
      if (details != null && details.isNotEmpty)
        "  details: const Text('$details'),",
      if (showSuffix) '  suffix: const Icon(Icons.chevron_right),',
      if (selected) '  selected: true,',
      if (!enabled) '  enabled: false,',
      if (enabled) '  onPress: () {},',
      ')',
    ];
    return lines.join('\n');
  }
}

class _StoryOptionChip extends StatelessWidget {
  const _StoryOptionChip({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = StorybookThemeScope.of(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: theme.chipUnselectedBackgroundColor,
          borderRadius: theme.chipBorderRadius,
          border: Border.all(
            color: theme.chipBorderColor,
            width: theme.chipBorderWidth,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: theme.chipUnselectedTextColor,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
