import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';

const _itemGroupBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrItemGroup] no preview interativo.
enum ItemGroupPresentationContext {
  accountSettings(
    label: 'Configurações',
    caption:
        'Agrupa opções da conta com rótulo de seção e divisores automáticos.',
  ),
  menu(
    label: 'Menu',
    caption: 'Lista de navegação com ícones, chevrons e descrição auxiliar.',
  ),
  standalone(
    label: 'Isolado',
    caption:
        'Visualização focada do grupo sobre superfície neutra para inspeção.',
  );

  const ItemGroupPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _ItemGroupQuickPreset {
  const _ItemGroupQuickPreset({
    required this.title,
    required this.itemCount,
    required this.showDividers,
    required this.showLabel,
    required this.showDescription,
    required this.scrollable,
    required this.semanticsLabel,
    required this.context,
  });

  final String title;
  final int itemCount;
  final bool showDividers;
  final bool showLabel;
  final bool showDescription;
  final bool scrollable;
  final String? semanticsLabel;
  final ItemGroupPresentationContext context;
}

const _quickPresets = <_ItemGroupQuickPreset>[
  _ItemGroupQuickPreset(
    title: 'Configurações',
    itemCount: 3,
    showDividers: true,
    showLabel: true,
    showDescription: true,
    scrollable: false,
    semanticsLabel: 'Preferências da conta',
    context: ItemGroupPresentationContext.accountSettings,
  ),
  _ItemGroupQuickPreset(
    title: 'Menu',
    itemCount: 4,
    showDividers: true,
    showLabel: false,
    showDescription: false,
    scrollable: false,
    semanticsLabel: null,
    context: ItemGroupPresentationContext.menu,
  ),
  _ItemGroupQuickPreset(
    title: 'Sem divisores',
    itemCount: 3,
    showDividers: false,
    showLabel: true,
    showDescription: false,
    scrollable: false,
    semanticsLabel: null,
    context: ItemGroupPresentationContext.accountSettings,
  ),
  _ItemGroupQuickPreset(
    title: 'Com rolagem',
    itemCount: 5,
    showDividers: true,
    showLabel: true,
    showDescription: true,
    scrollable: true,
    semanticsLabel: 'Lista rolável de opções',
    context: ItemGroupPresentationContext.menu,
  ),
  _ItemGroupQuickPreset(
    title: 'Compacto',
    itemCount: 2,
    showDividers: true,
    showLabel: false,
    showDescription: false,
    scrollable: false,
    semanticsLabel: null,
    context: ItemGroupPresentationContext.standalone,
  ),
];

List<AttributeModel> _buildItemGroupAttributes() {
  return <AttributeModel>[
    AttributeModel.rangeIntInterval(
      name: 'itemCount',
      description: 'Quantidade de itens agrupados.',
      begin: 1,
      end: 5,
      selectedValue: 3,
      builders: _itemGroupBuildersAll,
    ),
    AttributeModel(
      name: 'showDividers',
      type: 'bool',
      description: 'Insere N-1 divisores entre os itens.',
      selectedValue: VariableOption(value: true),
      builders: _itemGroupBuildersAll,
    ),
    AttributeModel(
      name: 'showLabel',
      type: 'bool',
      description: 'Exibe um rótulo acima do contêiner do grupo.',
      selectedValue: VariableOption(value: true),
      builders: _itemGroupBuildersAll,
    ),
    AttributeModel(
      name: 'showDescription',
      type: 'bool',
      description: 'Exibe um texto auxiliar abaixo do grupo.',
      selectedValue: VariableOption(value: true),
      builders: _itemGroupBuildersAll,
    ),
    AttributeModel(
      name: 'scrollable',
      type: 'bool',
      description: 'Habilita rolagem via maxHeight (ListView.separated).',
      selectedValue: VariableOption(value: false),
      builders: _itemGroupBuildersAll,
    ),
    AttributeModel.string(
      name: 'semanticsLabel',
      description: 'Rótulo acessível que descreve o grupo de itens.',
      selectedValue: null,
      canBeNull: true,
      builders: _itemGroupBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrItemGroup].
class ItemGroupStorybookPage extends StatefulWidget {
  /// Cria uma [ItemGroupStorybookPage].
  const ItemGroupStorybookPage({super.key});

  @override
  Storybook<ItemGroupStorybookPage> createState() =>
      _ItemGroupStorybookPageState();
}

class _ItemGroupStorybookPageState extends Storybook<ItemGroupStorybookPage>
    with TrStorybookThemeMixin<ItemGroupStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<ItemGroupPresentationContext> _presentationContext =
      ValueNotifier<ItemGroupPresentationContext>(
        ItemGroupPresentationContext.accountSettings,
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
  late final List<AttributeModel> attributes = _buildItemGroupAttributes();

  @override
  String get title => 'TrItemGroup';

  @override
  String get description =>
      'Container agrupador com borda unificada que insere automaticamente N-1 '
      'divisores entre N filhos e suporta rolagem sob demanda.';

  @override
  String get nameObjectInDisplay => 'TrItemGroup';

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
    } else {
      attr.selectedValue = VariableOption(value: value);
    }
  }

  void _applyQuickPreset(_ItemGroupQuickPreset preset) {
    _setAttribute('itemCount', preset.itemCount);
    _setAttribute('showDividers', preset.showDividers);
    _setAttribute('showLabel', preset.showLabel);
    _setAttribute('showDescription', preset.showDescription);
    _setAttribute('scrollable', preset.scrollable);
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
          'Aplica combinações reais de itens, divisores e rolagem.',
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

  List<Widget> _buildChildren(
    TrTheme ds,
    ItemGroupPresentationContext context,
  ) {
    final count = (_knob<int>('itemCount') ?? 3).clamp(1, 5);
    final isMenu = context == ItemGroupPresentationContext.menu;

    const settings = <(TrIconData, String, String)>[
      (TrIcons.user, 'Perfil', 'Nome, foto e dados pessoais'),
      (TrIcons.notifications, 'Notificações', 'Alertas e resumos por e-mail'),
      (TrIcons.key, 'Segurança', 'Senha, chaves e sessões ativas'),
      (TrIcons.bell, 'Privacidade', 'Visibilidade e compartilhamento de dados'),
      (TrIcons.bookOpen, 'Preferências', 'Idioma, fuso horário e aparência'),
    ];

    return List<Widget>.generate(count, (index) {
      final (icon, title, subtitle) = settings[index % settings.length];
      return TrItem(
        prefix: TrIcon(icon),
        title: Text(title),
        subtitle: isMenu ? null : Text(subtitle),
        suffix: TrIcon(TrIcons.chevronRight),
        onPress: () {},
      );
    });
  }

  Widget _buildFrame({
    required TrTheme ds,
    required ItemGroupPresentationContext context,
    required Widget group,
  }) {
    if (context == ItemGroupPresentationContext.standalone) {
      return _buildSurfaceCard(ds, child: group);
    }
    return group;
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
    ItemGroupPresentationContext activeContext,
  ) {
    return Wrap(
      spacing: ds.spacing.xs,
      runSpacing: ds.spacing.xs,
      children: <Widget>[
        for (final scenario in ItemGroupPresentationContext.values)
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
          final showDividers = _knob<bool>('showDividers') ?? true;
          final showLabel = _knob<bool>('showLabel') ?? false;
          final showDescription = _knob<bool>('showDescription') ?? false;
          final scrollable = _knob<bool>('scrollable') ?? false;
          final rawSemantics = _knob<String>('semanticsLabel');
          final semanticsLabel =
              (rawSemantics != null && rawSemantics.isNotEmpty)
              ? rawSemantics
              : null;

          return Scaffold(
            backgroundColor: ds.colors.background,
            body: ValueListenableBuilder<ItemGroupPresentationContext>(
              valueListenable: _presentationContext,
              builder: (context, scenario, _) {
                final group = TrItemGroup(
                  showDividers: showDividers,
                  maxHeight: scrollable ? 180 : null,
                  label: showLabel ? const Text('Preferências da conta') : null,
                  description: showDescription
                      ? const Text('Gerencie as opções da sua conta.')
                      : null,
                  semanticsLabel: semanticsLabel,
                  children: _buildChildren(ds, scenario),
                );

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
                          _buildFrame(ds: ds, context: scenario, group: group),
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
    final itemCount = (_knob<int>('itemCount') ?? 3).clamp(1, 5);
    final showDividers = _knob<bool>('showDividers') ?? true;
    final showLabel = _knob<bool>('showLabel') ?? false;
    final scrollable = _knob<bool>('scrollable') ?? false;
    final semantics = _knob<String>('semanticsLabel');

    final lines = <String>[
      'TrItemGroup(',
      if (!showDividers) '  showDividers: false,',
      if (scrollable) '  maxHeight: 180,',
      if (showLabel) "  label: const Text('Preferências da conta'),",
      if (semantics != null && semantics.isNotEmpty)
        "  semanticsLabel: '$semantics',",
      "  children: List.generate($itemCount, (i) => TrItem(title: Text('Opção \${i + 1}'))),",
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
