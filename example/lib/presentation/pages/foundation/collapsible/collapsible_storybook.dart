import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _collapsibleBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrCollapsible] no preview.
enum CollapsiblePresentationContext {
  accordion(
    label: 'Acordeão',
    caption: 'Expansão vertical de um painel de conteúdo oculto.',
  ),
  sidePanel(
    label: 'Painel lateral',
    caption: 'Expansão horizontal de um painel auxiliar.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada do recorte sobre superfície neutra.',
  );

  const CollapsiblePresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _CollapsibleQuickPreset {
  const _CollapsibleQuickPreset({
    required this.title,
    required this.value,
    required this.axis,
    required this.context,
  });

  final String title;
  final double value;
  final Axis axis;
  final CollapsiblePresentationContext context;
}

const _quickPresets = <_CollapsibleQuickPreset>[
  _CollapsibleQuickPreset(
    title: 'Expandido',
    value: 1.0,
    axis: Axis.vertical,
    context: CollapsiblePresentationContext.accordion,
  ),
  _CollapsibleQuickPreset(
    title: 'Recolhido',
    value: 0.0,
    axis: Axis.vertical,
    context: CollapsiblePresentationContext.accordion,
  ),
  _CollapsibleQuickPreset(
    title: 'Meio aberto',
    value: 0.5,
    axis: Axis.vertical,
    context: CollapsiblePresentationContext.standalone,
  ),
  _CollapsibleQuickPreset(
    title: 'Painel lateral',
    value: 1.0,
    axis: Axis.horizontal,
    context: CollapsiblePresentationContext.sidePanel,
  ),
];

List<AttributeModel> _buildCollapsibleAttributes() {
  return <AttributeModel>[
    AttributeModel.rangeDoubleInterval(
      name: 'value',
      description: 'Fator de expansão entre 0.0 e 1.0.',
      begin: 0.0,
      end: 1.0,
      selectedValue: 1.0,
      builders: _collapsibleBuildersAll,
    ),
    AttributeModel.enumType(
      name: 'axis',
      description: 'Direção de expansão do conteúdo.',
      selectedValue: Axis.vertical,
      values: Axis.values,
      builders: _collapsibleBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrCollapsible].
class CollapsibleStorybookPage extends StatefulWidget {
  /// Cria uma [CollapsibleStorybookPage].
  const CollapsibleStorybookPage({super.key});

  @override
  Storybook<CollapsibleStorybookPage> createState() =>
      _CollapsibleStorybookPageState();
}

class _CollapsibleStorybookPageState
    extends Storybook<CollapsibleStorybookPage>
    with TrStorybookThemeMixin<CollapsibleStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<CollapsiblePresentationContext> _presentationContext =
      ValueNotifier<CollapsiblePresentationContext>(
        CollapsiblePresentationContext.accordion,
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
  late final List<AttributeModel> attributes = _buildCollapsibleAttributes();

  @override
  String get title => 'TrCollapsible';

  @override
  String get description =>
      'Primitiva de colapso animado controlada por fator normalizado, com '
      'recorte seguro e respeito a movimento reduzido. Ajuste fator e eixo.';

  @override
  String get nameObjectInDisplay => 'TrCollapsible';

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
    if (value is Enum) {
      attr.selectedValue = VariableOption(
        value: value,
        textInDisplay: '$value',
        textInSelectedOptions: value.name,
      );
    } else {
      attr.selectedValue = VariableOption(value: value);
    }
  }

  void _applyQuickPreset(_CollapsibleQuickPreset preset) {
    _setAttribute('value', preset.value);
    _setAttribute('axis', preset.axis);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica fatores e eixos reais de expansão.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  Widget _buildStage(TrTheme ds, CollapsiblePresentationContext context) {
    final value = (_knob<num>('value') ?? 1.0).toDouble().clamp(0.0, 1.0);
    final axis = _knob<Axis>('axis') ?? Axis.vertical;
    final isHorizontal = axis == Axis.horizontal;

    final content = Container(
      width: isHorizontal ? 220 : double.infinity,
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: ds.colors.primaryContainer,
        borderRadius: ds.borderRadius.sm,
      ),
      child: Text(
        isHorizontal ? 'Painel lateral' : 'Conteúdo recolhível',
        style: ds.typography.bodyMedium.copyWith(
          color: ds.colors.onPrimaryContainer,
        ),
      ),
    );

    return StorybookSurfaceCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Flexible(
            child: TrCollapsible(
              value: value,
              axis: axis,
              child: content,
            ),
          ),
          if (isHorizontal) const Spacer(),
        ],
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<CollapsiblePresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: CollapsiblePresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) => _buildStage(TrTheme.of(context), scenario),
    );
  }
}
