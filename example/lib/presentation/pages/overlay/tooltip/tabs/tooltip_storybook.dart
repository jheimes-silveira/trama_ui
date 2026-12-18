import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _tooltipBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrTooltip`.
final class TooltipStorybook extends ComponentStorybookTab<TrTooltip> {
  /// Cria uma [TooltipStorybook].
  const TooltipStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrTooltip>> get contexts => [
    DocumentationStorybookContext<TrTooltip>(
      id: 'toolbar',
      label: 'Barra de Ferramentas',
      caption: 'Botão de ícone com dica rápida.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: Center(child: component)),
    ),
    DocumentationStorybookContext<TrTooltip>(
      id: 'metric',
      label: 'Cabeçalho de Métrica',
      caption: 'Explicação breve de sigla ou KPI.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: Center(child: component)),
    ),
    DocumentationStorybookContext<TrTooltip>(
      id: 'footer',
      label: 'Ação de Rodapé',
      caption: 'Dica ancorada próxima à base.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: Center(child: component)),
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Padrão (500ms)',
      description: 'Atraso padrão antes de exibir no hover.',
    ),
    DocumentationStorybookScenario(
      name: 'Hover imediato',
      description: 'hoverEnterDuration zerado.',
    ),
    DocumentationStorybookScenario(
      name: 'Sem toque longo',
      description: 'enableLongPress desativado.',
    ),
    DocumentationStorybookScenario(
      name: 'Isolado',
      description: 'Inspeção direta do componente.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrTooltip> spec,
  ) {
    return _TooltipStorybookView(spec: spec);
  }
}

class _TooltipStorybookView extends StatefulWidget {
  const _TooltipStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrTooltip> spec;

  @override
  Storybook<_TooltipStorybookView> createState() =>
      _TooltipStorybookViewState();
}

class _TooltipStorybookViewState extends Storybook<_TooltipStorybookView>
    with TrStorybookThemeMixin<_TooltipStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrTooltip>>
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
      name: 'instantHover',
      type: 'bool',
      description: 'Exibe o tooltip imediatamente ao passar o mouse.',
      selectedValue: VariableOption(value: false),
      builders: _tooltipBuildersAll,
    ),
    AttributeModel(
      name: 'enableLongPress',
      type: 'bool',
      description: 'Permite abrir o tooltip por toque longo.',
      selectedValue: VariableOption(value: true),
      builders: _tooltipBuildersAll,
    ),
  ];

  @override
  String get title => 'TrTooltip';

  @override
  String get description =>
      'Tooltip ancorado acionado por hover e toque longo.';

  @override
  String get nameObjectInDisplay => 'TrTooltip';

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
        _setAttribute('instantHover', false);
        _setAttribute('enableLongPress', true);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('instantHover', true);
        _setAttribute('enableLongPress', true);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('instantHover', false);
        _setAttribute('enableLongPress', false);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('instantHover', false);
        _setAttribute('enableLongPress', true);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrTooltip.',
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
    final instantHover = _knob<bool>('instantHover') ?? false;
    final enableLongPress = _knob<bool>('enableLongPress') ?? true;

    return StorybookPreviewScaffold<DocumentationStorybookContext<TrTooltip>>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = TrTooltip(
          hoverEnterDuration: instantHover
              ? Duration.zero
              : const Duration(milliseconds: 500),
          enableLongPress: enableLongPress,
          tip: const Text('Copiar link (Ctrl+C)'),
          semanticsTooltip: 'Copiar link',
          child: TrButton(
            variant: TrButtonVariant.outline,
            onPressed: () {},
            child: const TrIcon(TrIcons.copy, size: 16),
          ),
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
