import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _categoryChipBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrCategoryItemChip] no preview.
enum CategoryChipPresentationContext {
  filterBar(
    label: 'Filtro',
    caption: 'Barra de filtro de categoria com seleção única.',
  ),
  catalog(
    label: 'Catálogo',
    caption: 'Categorias de um catálogo de produtos.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada de um chip sobre superfície neutra.',
  );

  const CategoryChipPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _CategoryChipQuickPreset {
  const _CategoryChipQuickPreset({
    required this.title,
    required this.selectedIndex,
    required this.enabled,
    required this.context,
  });

  final String title;
  final int selectedIndex;
  final bool enabled;
  final CategoryChipPresentationContext context;
}

const _quickPresets = <_CategoryChipQuickPreset>[
  _CategoryChipQuickPreset(
    title: 'Todos ativo',
    selectedIndex: 0,
    enabled: true,
    context: CategoryChipPresentationContext.filterBar,
  ),
  _CategoryChipQuickPreset(
    title: 'Rural ativo',
    selectedIndex: 1,
    enabled: true,
    context: CategoryChipPresentationContext.catalog,
  ),
  _CategoryChipQuickPreset(
    title: 'Somente leitura',
    selectedIndex: 0,
    enabled: false,
    context: CategoryChipPresentationContext.standalone,
  ),
];

List<AttributeModel> _buildCategoryChipAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Se os chips aceitam interação (onTap).',
      selectedValue: VariableOption(value: true),
      builders: _categoryChipBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrCategoryItemChip].
class CategoryChipStorybookPage extends StatefulWidget {
  /// Cria uma [CategoryChipStorybookPage].
  const CategoryChipStorybookPage({super.key});

  @override
  Storybook<CategoryChipStorybookPage> createState() =>
      _CategoryChipStorybookPageState();
}

class _CategoryChipStorybookPageState
    extends Storybook<CategoryChipStorybookPage>
    with TrStorybookThemeMixin<CategoryChipStorybookPage> {
  ThemeData? _previewTheme;
  int _selectedIndex = 0;

  final ValueNotifier<CategoryChipPresentationContext> _presentationContext =
      ValueNotifier<CategoryChipPresentationContext>(
        CategoryChipPresentationContext.filterBar,
      );

  static const _items = <({String label, TrIconData icon})>[
    (label: 'Todos', icon: TrIcons.categories),
    (label: 'Rural', icon: TrIcons.plant),
    (label: 'Comercial', icon: TrIcons.storefront),
    (label: 'Industrial', icon: TrIcons.factory),
    (label: 'Serviços', icon: TrIcons.briefcase),
  ];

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
  late final List<AttributeModel> attributes = _buildCategoryChipAttributes();

  @override
  String get title => 'TrCategoryItemChip';

  @override
  String get description =>
      'Chip circular de categoria com ícone, rótulo e estado de seleção. '
      'Alterne o item ativo e a interatividade.';

  @override
  String get nameObjectInDisplay => 'TrCategoryItemChip';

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

  void _applyQuickPreset(_CategoryChipQuickPreset preset) {
    _setAttribute('enabled', preset.enabled);
    setState(() => _selectedIndex = preset.selectedIndex);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica seleção e interatividade reais.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  Widget _buildStage(TrTheme ds, CategoryChipPresentationContext context) {
    final enabled = _knob<bool>('enabled') ?? true;
    return StorybookSurfaceCard(
      child: Wrap(
        spacing: ds.spacing.lg,
        runSpacing: ds.spacing.md,
        children: <Widget>[
          for (var i = 0; i < _items.length; i++)
            TrCategoryItemChip(
              label: _items[i].label,
              icon: _items[i].icon,
              isSelected: i == _selectedIndex,
              onTap: enabled ? () => setState(() => _selectedIndex = i) : null,
            ),
        ],
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<CategoryChipPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: CategoryChipPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) => _buildStage(TrTheme.of(context), scenario),
    );
  }
}
