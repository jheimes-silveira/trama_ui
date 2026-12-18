import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _pickerBuildersAll = <String>[''];

const _storybookMonths = <String>[
  'Janeiro',
  'Fevereiro',
  'Março',
  'Abril',
  'Maio',
  'Junho',
  'Julho',
  'Agosto',
  'Setembro',
  'Outubro',
  'Novembro',
  'Dezembro',
];

const _storybookYears = <String>['2024', '2025', '2026', '2027', '2028'];

/// Aba Storybook da documentação de `TrPicker`.
final class PickerStorybook extends ComponentStorybookTab<TrPicker> {
  /// Cria uma [PickerStorybook].
  const PickerStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrPicker>> get contexts => [
    DocumentationStorybookContext<TrPicker>(
      id: 'billing-period',
      label: 'Competência Contábil',
      caption: 'Seletor de mês e ano em um cartão de filtro.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: SizedBox(width: 320, child: component)),
    ),
    DocumentationStorybookContext<TrPicker>(
      id: 'checkout-sheet',
      label: 'Sheet de Parcelamento',
      caption: 'Seletor exibido dentro de um painel inferior.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: SizedBox(width: 300, child: component)),
    ),
    DocumentationStorybookContext<TrPicker>(
      id: 'settings-dialog',
      label: 'Modal de Preferência',
      caption: 'Ajuste rápido de intervalo em diálogo.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: SizedBox(width: 320, child: component)),
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Mês e Ano (2 rodas)',
      description: 'Duas rodas com loop ativo nos meses.',
    ),
    DocumentationStorybookScenario(
      name: 'Roda única',
      description: 'Apenas a roda de meses sem loop.',
    ),
    DocumentationStorybookScenario(
      name: 'Sem loop',
      description: 'Duas rodas com início e fim limitados.',
    ),
    DocumentationStorybookScenario(
      name: 'Desabilitado',
      description: 'Seletor bloqueado para interação.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrPicker> spec,
  ) {
    return _PickerStorybookView(spec: spec);
  }
}

class _PickerStorybookView extends StatefulWidget {
  const _PickerStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrPicker> spec;

  @override
  Storybook<_PickerStorybookView> createState() => _PickerStorybookViewState();
}

class _PickerStorybookViewState extends Storybook<_PickerStorybookView>
    with TrStorybookThemeMixin<_PickerStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrPicker>>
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
      name: 'multiWheel',
      type: 'bool',
      description: 'Exibe duas rodas (Mês + Ano) ou apenas uma.',
      selectedValue: VariableOption(value: true),
      builders: _pickerBuildersAll,
    ),
    AttributeModel(
      name: 'loop',
      type: 'bool',
      description: 'Ativa rolagem infinita na roda de meses.',
      selectedValue: VariableOption(value: true),
      builders: _pickerBuildersAll,
    ),
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Habilita ou desabilita a rolagem.',
      selectedValue: VariableOption(value: true),
      builders: _pickerBuildersAll,
    ),
  ];

  @override
  String get title => 'TrPicker';

  @override
  String get description =>
      'Seletor de rodas com suporte a múltiplas colunas, loop e teclado.';

  @override
  String get nameObjectInDisplay => 'TrPicker';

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
        _setAttribute('multiWheel', true);
        _setAttribute('loop', true);
        _setAttribute('enabled', true);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('multiWheel', false);
        _setAttribute('loop', false);
        _setAttribute('enabled', true);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('multiWheel', true);
        _setAttribute('loop', false);
        _setAttribute('enabled', true);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('multiWheel', true);
        _setAttribute('loop', false);
        _setAttribute('enabled', false);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrPicker.',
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
    final multiWheel = _knob<bool>('multiWheel') ?? true;
    final loop = _knob<bool>('loop') ?? true;
    final enabled = _knob<bool>('enabled') ?? true;

    return StorybookPreviewScaffold<DocumentationStorybookContext<TrPicker>>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = multiWheel
            ? TrPicker(
                key: ValueKey<String>('multi-$loop'),
                enabled: enabled,
                semanticsLabel: 'Competência',
                wheels: [
                  TrPickerWheel.builder(
                    itemCount: _storybookMonths.length,
                    flex: 2,
                    loop: loop,
                    semanticsLabel: 'Mês',
                    builder: (context, index) => Text(_storybookMonths[index]),
                  ),
                  TrPickerWheel.builder(
                    itemCount: _storybookYears.length,
                    flex: 1,
                    semanticsLabel: 'Ano',
                    builder: (context, index) => Text(_storybookYears[index]),
                  ),
                ],
              )
            : TrPicker.items(
                key: ValueKey<String>('single-$loop'),
                items: _storybookMonths,
                loop: loop,
                enabled: enabled,
                semanticsLabel: 'Mês',
              );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
