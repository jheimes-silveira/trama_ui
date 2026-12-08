import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _breadcrumbBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrBreadcrumb] no preview.
enum BreadcrumbPresentationContext {
  fileManager(
    label: 'Arquivos',
    caption: 'Hierarquia profunda com itens intermediários recolhidos.',
  ),
  ecommerce(
    label: 'E-commerce',
    caption: 'Trilha de categoria até o produto atual.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada da trilha sobre superfície neutra.',
  );

  const BreadcrumbPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _BreadcrumbQuickPreset {
  const _BreadcrumbQuickPreset({
    required this.title,
    required this.useCollapsed,
    required this.context,
  });

  final String title;
  final bool useCollapsed;
  final BreadcrumbPresentationContext context;
}

const _quickPresets = <_BreadcrumbQuickPreset>[
  _BreadcrumbQuickPreset(
    title: 'Trilha curta',
    useCollapsed: false,
    context: BreadcrumbPresentationContext.ecommerce,
  ),
  _BreadcrumbQuickPreset(
    title: 'Com recolhidos',
    useCollapsed: true,
    context: BreadcrumbPresentationContext.fileManager,
  ),
  _BreadcrumbQuickPreset(
    title: 'Isolado',
    useCollapsed: false,
    context: BreadcrumbPresentationContext.standalone,
  ),
];

List<AttributeModel> _buildBreadcrumbAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'useCollapsed',
      type: 'bool',
      description: 'Recolhe itens intermediários em um TrPopover.',
      selectedValue: VariableOption(value: false),
      builders: _breadcrumbBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrBreadcrumb].
class BreadcrumbStorybookPage extends StatefulWidget {
  /// Cria uma [BreadcrumbStorybookPage].
  const BreadcrumbStorybookPage({super.key});

  @override
  Storybook<BreadcrumbStorybookPage> createState() =>
      _BreadcrumbStorybookPageState();
}

class _BreadcrumbStorybookPageState
    extends Storybook<BreadcrumbStorybookPage>
    with TrStorybookThemeMixin<BreadcrumbStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<BreadcrumbPresentationContext> _presentationContext =
      ValueNotifier<BreadcrumbPresentationContext>(
        BreadcrumbPresentationContext.ecommerce,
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
  late final List<AttributeModel> attributes = _buildBreadcrumbAttributes();

  @override
  String get title => 'TrBreadcrumb';

  @override
  String get description =>
      'Trilha hierárquica com separadores personalizáveis e itens recolhidos '
      'via TrPopover. Alterne contextos e profundidade.';

  @override
  String get nameObjectInDisplay => 'TrBreadcrumb';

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

  void _applyQuickPreset(_BreadcrumbQuickPreset preset) {
    _setAttribute('useCollapsed', preset.useCollapsed);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica trilhas curtas ou com itens recolhidos.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  List<TrBreadcrumbItem> _itemsFor(
    BreadcrumbPresentationContext context,
    bool useCollapsed,
  ) {
    if (context == BreadcrumbPresentationContext.ecommerce) {
      return <TrBreadcrumbItem>[
        TrBreadcrumbItem(child: const Text('Início'), onPress: () {}),
        TrBreadcrumbItem(child: const Text('Informática'), onPress: () {}),
        TrBreadcrumbItem(child: const Text('Notebooks'), onPress: () {}),
        const TrBreadcrumbItem(child: Text('Dell XPS 15'), current: true),
      ];
    }
    if (context == BreadcrumbPresentationContext.fileManager && useCollapsed) {
      return <TrBreadcrumbItem>[
        TrBreadcrumbItem(child: const Text('Início'), onPress: () {}),
        TrBreadcrumbItem.collapsed(
          items: <TrBreadcrumbItem>[
            TrBreadcrumbItem(child: const Text('Clientes'), onPress: () {}),
            TrBreadcrumbItem(child: const Text('2024'), onPress: () {}),
            TrBreadcrumbItem(child: const Text('Contratos'), onPress: () {}),
          ],
        ),
        TrBreadcrumbItem(child: const Text('Documentos'), onPress: () {}),
        const TrBreadcrumbItem(child: Text('Contrato.pdf'), current: true),
      ];
    }
    return <TrBreadcrumbItem>[
      TrBreadcrumbItem(child: const Text('Início'), onPress: () {}),
      TrBreadcrumbItem(child: const Text('Configurações'), onPress: () {}),
      const TrBreadcrumbItem(child: Text('Perfil'), current: true),
    ];
  }

  Widget _buildStage(
    TrTheme ds,
    BreadcrumbPresentationContext context,
  ) {
    final useCollapsed = _knob<bool>('useCollapsed') ?? false;
    return StorybookSurfaceCard(
      child: TrBreadcrumb(
        children: _itemsFor(context, useCollapsed),
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<BreadcrumbPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: BreadcrumbPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) => _buildStage(TrTheme.of(context), scenario),
    );
  }
}
