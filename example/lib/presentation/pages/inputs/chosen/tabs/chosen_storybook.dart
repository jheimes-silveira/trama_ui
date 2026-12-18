// ignore_for_file: deprecated_member_use

import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _chosenBuildersAll = <String>[''];

const _countries = <TrChosenOption<String>>[
  TrChosenOption<String>(value: 'BR', label: 'Brasil'),
  TrChosenOption<String>(value: 'PT', label: 'Portugal'),
  TrChosenOption<String>(value: 'AR', label: 'Argentina'),
  TrChosenOption<String>(value: 'CL', label: 'Chile'),
];

/// Aba Storybook da documentação de `TrChosen`.
final class ChosenStorybook extends ComponentStorybookTab<TrChosen<String>> {
  /// Cria uma [ChosenStorybook].
  const ChosenStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrChosen<String>>> get contexts => [
    DocumentationStorybookContext<TrChosen<String>>(
      id: 'checkout',
      label: 'Checkout',
      caption: 'Escolha de país de faturamento no endereço de cobrança.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'País de faturamento',
                style: ds.typography.titleSmall.copyWith(
                  color: ds.colors.onSurface,
                ),
              ),
              SizedBox(height: ds.spacing.sm),
              component,
            ],
          ),
        );
      },
    ),
    DocumentationStorybookContext<TrChosen<String>>(
      id: 'profile',
      label: 'Perfil',
      caption: 'Configuração de região principal na conta do usuário.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Preferências regionais',
                style: ds.typography.titleSmall.copyWith(
                  color: ds.colors.onSurface,
                ),
              ),
              SizedBox(height: ds.spacing.xxs),
              Text(
                'Define moeda e formato de faturas.',
                style: ds.typography.bodySmall.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
              SizedBox(height: ds.spacing.sm),
              component,
            ],
          ),
        );
      },
    ),
    DocumentationStorybookContext<TrChosen<String>>(
      id: 'filter',
      label: 'Filtro de Tabela',
      caption: 'Filtro compacto aplicado em listagem de pedidos.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Row(
            children: [
              Text(
                'Filtrar:',
                style: ds.typography.labelMedium.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
              SizedBox(width: ds.spacing.sm),
              Expanded(child: component),
            ],
          ),
        );
      },
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'País (Padrão)',
      description: 'Seleção única medium com botão de limpar.',
    ),
    DocumentationStorybookScenario(
      name: 'Compacto',
      description: 'Tamanho small para barras de filtro.',
    ),
    DocumentationStorybookScenario(
      name: 'Expandido',
      description: 'Tamanho large com maior destaque visual.',
    ),
    DocumentationStorybookScenario(
      name: 'Desabilitado',
      description: 'Campo bloqueado para edição.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrChosen<String>> spec,
  ) {
    return _ChosenStorybookView(spec: spec);
  }
}

class _ChosenStorybookView extends StatefulWidget {
  const _ChosenStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrChosen<String>> spec;

  @override
  Storybook<_ChosenStorybookView> createState() => _ChosenStorybookViewState();
}

class _ChosenStorybookViewState extends Storybook<_ChosenStorybookView>
    with TrStorybookThemeMixin<_ChosenStorybookView> {
  ThemeData? _previewTheme;
  String? _selected = 'BR';

  late final ValueNotifier<DocumentationStorybookContext<TrChosen<String>>>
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
      name: 'allowClear',
      type: 'bool',
      description: 'Exibe botão de limpar quando há seleção.',
      selectedValue: VariableOption(value: true),
      builders: _chosenBuildersAll,
    ),
    AttributeModel(
      name: 'disabled',
      type: 'bool',
      description: 'Desabilita todo o componente.',
      selectedValue: VariableOption(value: false),
      builders: _chosenBuildersAll,
    ),
    AttributeModel(
      name: 'size',
      type: 'TrChosenSize',
      description: 'Variante de tamanho do campo.',
      selectedValue: VariableOption(
        value: TrChosenSize.medium,
        textInDisplay: 'TrChosenSize.medium',
      ),
      builders: _chosenBuildersAll,
    ),
  ];

  @override
  String get title => 'TrChosen';

  @override
  String get description =>
      'Componente de seleção suspensa com busca, limpeza e controle de tamanho.';

  @override
  String get nameObjectInDisplay => 'TrChosen';

  @override
  OnBuildExtraAttributesConfigCustom? get extraAttributesConfigCustom =>
      _buildExtraConfig;

  @override
  void onUpdateTheme(MultipleThemeSettings multipleThemeSettings) {
    setState(() => _previewTheme = null);
  }

  void _setAttribute(String name, dynamic value, {String? textInDisplay}) {
    final attr = attributes.firstWhere((item) => item.name == name);
    attr.selectedValue = VariableOption(
      value: value,
      textInDisplay: textInDisplay,
    );
  }

  void _applyScenario(int index) {
    switch (index) {
      case 0:
        _setAttribute('allowClear', true);
        _setAttribute('disabled', false);
        _setAttribute(
          'size',
          TrChosenSize.medium,
          textInDisplay: 'TrChosenSize.medium',
        );
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('allowClear', true);
        _setAttribute('disabled', false);
        _setAttribute(
          'size',
          TrChosenSize.small,
          textInDisplay: 'TrChosenSize.small',
        );
        _presentationContext.value = widget.spec.contexts[2];
      case 2:
        _setAttribute('allowClear', false);
        _setAttribute('disabled', false);
        _setAttribute(
          'size',
          TrChosenSize.large,
          textInDisplay: 'TrChosenSize.large',
        );
        _presentationContext.value = widget.spec.contexts[1];
      default:
        _setAttribute('allowClear', false);
        _setAttribute('disabled', true);
        _setAttribute(
          'size',
          TrChosenSize.medium,
          textInDisplay: 'TrChosenSize.medium',
        );
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar estados do TrChosen.',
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
    final allowClear = _knob<bool>('allowClear') ?? true;
    final disabled = _knob<bool>('disabled') ?? false;
    final size = _knob<TrChosenSize>('size') ?? TrChosenSize.medium;

    return StorybookPreviewScaffold<
      DocumentationStorybookContext<TrChosen<String>>
    >(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = TrChosen<String>(
          options: _countries,
          value: _selected,
          allowClear: allowClear,
          disabled: disabled,
          size: size,
          disableSearchThreshold: 2,
          placeholder: 'Selecione um país...',
          onChanged: (value) => setState(() => _selected = value),
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
