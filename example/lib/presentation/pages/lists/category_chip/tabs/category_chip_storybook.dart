import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _categoryChipBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrCategoryItemChip`.
final class CategoryChipStorybook
    extends ComponentStorybookTab<TrCategoryItemChip> {
  /// Cria uma [CategoryChipStorybook].
  const CategoryChipStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrCategoryItemChip>> get contexts => [
    DocumentationStorybookContext<TrCategoryItemChip>(
      id: 'catalog_strip',
      label: 'Faixa de Catálogo',
      caption: 'Chip inserido em uma barra horizontal de departamentos.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              component,
              SizedBox(width: ds.spacing.md),
              TrCategoryItemChip(
                label: 'Casa',
                icon: TrIcons.home,
                onTap: () {},
              ),
              SizedBox(width: ds.spacing.md),
              TrCategoryItemChip(
                label: 'Moda',
                icon: TrIcons.categories,
                onTap: () {},
              ),
            ],
          ),
        );
      },
    ),
    DocumentationStorybookContext<TrCategoryItemChip>(
      id: 'quick_filters',
      label: 'Filtros Rápidos',
      caption: 'Seleção de categoria acima de uma grade de produtos.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Explorar por categoria',
                style: ds.typography.titleSmall.copyWith(
                  color: ds.colors.onSurface,
                ),
              ),
              SizedBox(height: ds.spacing.md),
              component,
            ],
          ),
        );
      },
    ),
    DocumentationStorybookContext<TrCategoryItemChip>(
      id: 'shortcuts',
      label: 'Atalhos da Home',
      caption: 'Destaque individual em seção de acesso rápido.',
      contextBuilder: (context, component) {
        return StorybookSurfaceCard(child: Center(child: component));
      },
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Selecionado (Ofertas)',
      description: 'Estado ativo com cor primária e sombra.',
    ),
    DocumentationStorybookScenario(
      name: 'Padrão (Casa)',
      description: 'Estado inativo em superfície neutra.',
    ),
    DocumentationStorybookScenario(
      name: 'Favoritos ativo',
      description: 'Categoria de favoritos selecionada.',
    ),
    DocumentationStorybookScenario(
      name: 'Entrega padrão',
      description: 'Atalho de entrega expressa não selecionado.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrCategoryItemChip> spec,
  ) {
    return _CategoryChipStorybookView(spec: spec);
  }
}

class _CategoryChipStorybookView extends StatefulWidget {
  const _CategoryChipStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrCategoryItemChip> spec;

  @override
  Storybook<_CategoryChipStorybookView> createState() =>
      _CategoryChipStorybookViewState();
}

class _CategoryChipStorybookViewState
    extends Storybook<_CategoryChipStorybookView>
    with TrStorybookThemeMixin<_CategoryChipStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrCategoryItemChip>>
  _presentationContext = ValueNotifier(widget.spec.contexts.first);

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
  late final List<AttributeModel> attributes = <AttributeModel>[
    AttributeModel(
      name: 'label',
      type: 'String',
      description: 'Rótulo exibido abaixo do círculo.',
      selectedValue: VariableOption(value: 'Ofertas'),
      builders: _categoryChipBuildersAll,
    ),
    AttributeModel(
      name: 'isSelected',
      type: 'bool',
      description: 'Alterna entre estado padrão e selecionado.',
      selectedValue: VariableOption(value: true),
      builders: _categoryChipBuildersAll,
    ),
  ];

  @override
  String get title => 'TrCategoryItemChip';

  @override
  String get description =>
      'Chip circular de categoria com ícone central e animação de seleção.';

  @override
  String get nameObjectInDisplay => 'TrCategoryItemChip';

  @override
  OnBuildExtraAttributesConfigCustom? get extraAttributesConfigCustom =>
      _buildExtraConfig;

  @override
  void onUpdateTheme(MultipleThemeSettings multipleThemeSettings) {
    setState(() => _previewTheme = null);
  }

  void _setAttribute(String name, dynamic value) {
    final attr = attributes.firstWhere((item) => item.name == name);
    attr.selectedValue = VariableOption(value: value);
  }

  void _applyScenario(int index) {
    switch (index) {
      case 0:
        _setAttribute('label', 'Ofertas');
        _setAttribute('isSelected', true);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('label', 'Casa');
        _setAttribute('isSelected', false);
        _presentationContext.value = widget.spec.contexts[0];
      case 2:
        _setAttribute('label', 'Favoritos');
        _setAttribute('isSelected', true);
        _presentationContext.value = widget.spec.contexts[1];
      default:
        _setAttribute('label', 'Entrega');
        _setAttribute('isSelected', false);
        _presentationContext.value = widget.spec.contexts[2];
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrCategoryItemChip.',
      presets: <StorybookQuickPreset>[
        for (var i = 0; i < widget.spec.scenarios.length; i++)
          StorybookQuickPreset(
            label: widget.spec.scenarios[i].name,
            onTap: () => _applyScenario(i),
          ),
      ],
    );
  }

  TrIconData _iconForLabel(String label) {
    return switch (label.toLowerCase()) {
      'casa' => TrIcons.home,
      'favoritos' => TrIcons.favorite,
      'entrega' => TrIcons.palette,
      _ => TrIcons.star,
    };
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    final label = _knob<String>('label') ?? 'Ofertas';
    final isSelected = _knob<bool>('isSelected') ?? false;

    return StorybookPreviewScaffold<
      DocumentationStorybookContext<TrCategoryItemChip>
    >(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = TrCategoryItemChip(
          label: label,
          icon: _iconForLabel(label),
          isSelected: isSelected,
          onTap: () {
            _setAttribute('isSelected', !isSelected);
            onUpdateAttributes(attributes);
            setState(() {});
          },
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
