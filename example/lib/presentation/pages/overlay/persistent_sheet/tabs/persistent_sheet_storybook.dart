import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _persistentSheetBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrPersistentSheet`.
final class PersistentSheetStorybook
    extends ComponentStorybookTab<TrPersistentSheet> {
  /// Cria uma [PersistentSheetStorybook].
  const PersistentSheetStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrPersistentSheet>> get contexts => [
    DocumentationStorybookContext<TrPersistentSheet>(
      id: 'batch',
      label: 'Ações em Lote',
      caption: 'Folha inferior para itens selecionados em tabela.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
    DocumentationStorybookContext<TrPersistentSheet>(
      id: 'inspector',
      label: 'Inspetor Lateral',
      caption: 'Painel persistente de propriedades à direita.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
    DocumentationStorybookContext<TrPersistentSheet>(
      id: 'player',
      label: 'Mini-player',
      caption: 'Controles persistentes sem alça de arrasto.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Inferior com alça',
      description: 'Configuração padrão arrastável.',
    ),
    DocumentationStorybookScenario(
      name: 'Sem alça',
      description: 'Alça de arrasto oculta.',
    ),
    DocumentationStorybookScenario(
      name: 'Fixa (não arrastável)',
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
    DocumentationStorybookSpec<TrPersistentSheet> spec,
  ) {
    return _PersistentSheetStorybookView(spec: spec);
  }
}

class _PersistentSheetStorybookView extends StatefulWidget {
  const _PersistentSheetStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrPersistentSheet> spec;

  @override
  Storybook<_PersistentSheetStorybookView> createState() =>
      _PersistentSheetStorybookViewState();
}

class _PersistentSheetStorybookViewState
    extends Storybook<_PersistentSheetStorybookView>
    with TrStorybookThemeMixin<_PersistentSheetStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrPersistentSheet>>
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
      description: 'Habilita arrasto para dispensar a folha.',
      selectedValue: VariableOption(value: true),
      builders: _persistentSheetBuildersAll,
    ),
    AttributeModel(
      name: 'showDragHandle',
      type: 'bool',
      description: 'Exibe a alça visual de arrasto.',
      selectedValue: VariableOption(value: true),
      builders: _persistentSheetBuildersAll,
    ),
  ];

  @override
  String get title => 'TrPersistentSheet';

  @override
  String get description =>
      'Folha persistente não modal com suporte a arrasto e controller.';

  @override
  String get nameObjectInDisplay => 'TrPersistentSheet';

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
      description: 'Cenários prontos para inspecionar o TrPersistentSheet.',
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

    return StorybookPreviewScaffold<
      DocumentationStorybookContext<TrPersistentSheet>
    >(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final ds = TrTheme.of(context);
        final component = TrPersistentSheet(
          draggable: draggable,
          showDragHandle: showDragHandle,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '3 itens selecionados',
                style: ds.typography.titleSmall.copyWith(
                  color: ds.colors.onSurface,
                ),
              ),
              SizedBox(height: ds.spacing.xxs),
              Text(
                'Interaja com o fundo ou aplique uma ação em lote.',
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
