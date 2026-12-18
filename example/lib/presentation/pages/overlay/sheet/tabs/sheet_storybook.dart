import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _sheetBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrSheet`.
final class SheetStorybook extends ComponentStorybookTab<TrSheet> {
  /// Cria uma [SheetStorybook].
  const SheetStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrSheet>> get contexts => [
    DocumentationStorybookContext<TrSheet>(
      id: 'filters',
      label: 'Filtros Mobile',
      caption: 'Folha modal inferior com alça de arrasto.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
    DocumentationStorybookContext<TrSheet>(
      id: 'details',
      label: 'Detalhes Laterais',
      caption: 'Gaveta direita para inspeção de registro.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
    DocumentationStorybookContext<TrSheet>(
      id: 'nav',
      label: 'Navegação Temporária',
      caption: 'Gaveta esquerda sem alça de arrasto.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Inferior com alça',
      description: 'Configuração padrão.',
    ),
    DocumentationStorybookScenario(
      name: 'Sem alça',
      description: 'showDragHandle desativado.',
    ),
    DocumentationStorybookScenario(
      name: 'Não arrastável',
      description: 'draggable desativado.',
    ),
    DocumentationStorybookScenario(
      name: 'Isolado',
      description: 'Inspeção direta do componente.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrSheet> spec,
  ) {
    return _SheetStorybookView(spec: spec);
  }
}

class _SheetStorybookView extends StatefulWidget {
  const _SheetStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrSheet> spec;

  @override
  Storybook<_SheetStorybookView> createState() => _SheetStorybookViewState();
}

class _SheetStorybookViewState extends Storybook<_SheetStorybookView>
    with TrStorybookThemeMixin<_SheetStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrSheet>>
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
      name: 'draggable',
      type: 'bool',
      description: 'Habilita arrasto para fechar.',
      selectedValue: VariableOption(value: true),
      builders: _sheetBuildersAll,
    ),
    AttributeModel(
      name: 'showDragHandle',
      type: 'bool',
      description: 'Exibe a alça visual de arrasto.',
      selectedValue: VariableOption(value: true),
      builders: _sheetBuildersAll,
    ),
  ];

  @override
  String get title => 'TrSheet';

  @override
  String get description =>
      'Sheet modal ancorado nas quatro bordas da viewport.';

  @override
  String get nameObjectInDisplay => 'TrSheet';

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
        _setAttribute('draggable', true);
        _setAttribute('showDragHandle', true);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('draggable', true);
        _setAttribute('showDragHandle', false);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('draggable', false);
        _setAttribute('showDragHandle', false);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('draggable', true);
        _setAttribute('showDragHandle', true);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrSheet.',
      presets: <StorybookQuickPreset>[
        for (var i = 0; i < widget.spec.scenarios.length; i++)
          StorybookQuickPreset(
            label: widget.spec.scenarios[i].name,
            onTap: () => _applyScenario(i),
          ),
      ],
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    final draggable = _knob<bool>('draggable') ?? true;
    final showDragHandle = _knob<bool>('showDragHandle') ?? true;

    return StorybookPreviewScaffold<DocumentationStorybookContext<TrSheet>>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final ds = TrTheme.of(context);
        final component = TrSheet(
          draggable: draggable,
          showDragHandle: showDragHandle,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Filtros de pedidos',
                style: ds.typography.titleMedium.copyWith(
                  color: ds.colors.onSurface,
                ),
              ),
              SizedBox(height: ds.spacing.xs),
              Text(
                'Personalize os critérios de exibição da tabela.',
                style: ds.typography.bodySmall.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
