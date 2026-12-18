import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _portalBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrPortal`.
final class PortalStorybook extends ComponentStorybookTab<TrPortal> {
  /// Cria uma [PortalStorybook].
  const PortalStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrPortal>> get contexts => [
    DocumentationStorybookContext<TrPortal>(
      id: 'menu',
      label: 'Menu de Ações',
      caption: 'Overlay ancorado abaixo de um botão de ações.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: Center(child: component)),
    ),
    DocumentationStorybookContext<TrPortal>(
      id: 'tooltip',
      label: 'Dica Contextual',
      caption: 'Informação flutuante posicionada próxima ao elemento.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: Center(child: component)),
    ),
    DocumentationStorybookContext<TrPortal>(
      id: 'popover',
      label: 'Popover de Filtros',
      caption: 'Painel suspenso com opções rápidas de filtragem.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: Center(child: component)),
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'flipThenShift',
      description: 'Estratégia padrão de reposicionamento.',
    ),
    DocumentationStorybookScenario(
      name: 'flip',
      description: 'Inversão simples de âncora.',
    ),
    DocumentationStorybookScenario(
      name: 'shift',
      description: 'Deslizamento dentro da viewport.',
    ),
    DocumentationStorybookScenario(
      name: 'Isolado',
      description: 'Inspeção direta do componente.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrPortal> spec,
  ) {
    return _PortalStorybookView(spec: spec);
  }
}

class _PortalStorybookView extends StatefulWidget {
  const _PortalStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrPortal> spec;

  @override
  Storybook<_PortalStorybookView> createState() => _PortalStorybookViewState();
}

class _PortalStorybookViewState extends Storybook<_PortalStorybookView>
    with TrStorybookThemeMixin<_PortalStorybookView> {
  ThemeData? _previewTheme;
  final TrPortalController _controller = TrPortalController();

  late final ValueNotifier<DocumentationStorybookContext<TrPortal>>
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
    _controller.dispose();
    _presentationContext.dispose();
    super.dispose();
  }

  T? _knob<T>(String name) => getWhereAttribut(name) as T?;

  @override
  late final List<AttributeModel> attributes = <AttributeModel>[
    AttributeModel(
      name: 'offsetY',
      type: 'double',
      description: 'Deslocamento vertical em pixels entre o alvo e o overlay.',
      selectedValue: VariableOption(value: 8.0),
      builders: _portalBuildersAll,
    ),
    AttributeModel(
      name: 'showWhenUnlinked',
      type: 'bool',
      description: 'Mantém o overlay visível mesmo se o alvo se desvincular.',
      selectedValue: VariableOption(value: false),
      builders: _portalBuildersAll,
    ),
  ];

  @override
  String get title => 'TrPortal';

  @override
  String get description =>
      'Primitiva de overlay ancorado com reposicionamento sensível à viewport.';

  @override
  String get nameObjectInDisplay => 'TrPortal';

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
        _setAttribute('offsetY', 8.0);
        _setAttribute('showWhenUnlinked', false);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('offsetY', 4.0);
        _setAttribute('showWhenUnlinked', false);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('offsetY', 12.0);
        _setAttribute('showWhenUnlinked', false);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('offsetY', 8.0);
        _setAttribute('showWhenUnlinked', false);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrPortal.',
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
    final offsetY = _knob<double>('offsetY') ?? 8.0;
    final showWhenUnlinked = _knob<bool>('showWhenUnlinked') ?? false;

    return StorybookPreviewScaffold<DocumentationStorybookContext<TrPortal>>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final ds = TrTheme.of(context);
        final component = TrPortal(
          controller: _controller,
          offset: Offset(0, offsetY),
          showWhenUnlinked: showWhenUnlinked,
          portalBuilder: (context, controller) => Container(
            width: 200,
            padding: EdgeInsets.all(ds.spacing.sm),
            decoration: BoxDecoration(
              color: ds.colors.surface,
              borderRadius: ds.borderRadius.md,
              border: Border.all(color: ds.colors.outlineVariant),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Conteúdo do TrPortal',
                  style: ds.typography.labelMedium.copyWith(
                    color: ds.colors.onSurface,
                  ),
                ),
                SizedBox(height: ds.spacing.xs),
                TrButton(
                  variant: TrButtonVariant.ghost,
                  onPressed: controller.hide,
                  child: const Text('Fechar'),
                ),
              ],
            ),
          ),
          child: TrButton(
            onPressed: _controller.toggle,
            child: const Text('Alternar overlay'),
          ),
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
