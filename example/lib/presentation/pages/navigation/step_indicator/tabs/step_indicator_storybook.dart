import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _stepIndicatorBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrStepIndicator`.
final class StepIndicatorStorybook
    extends ComponentStorybookTab<TrStepIndicator> {
  /// Cria uma [StepIndicatorStorybook].
  const StepIndicatorStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrStepIndicator>> get contexts => [
    DocumentationStorybookContext<TrStepIndicator>(
      id: 'wizard',
      label: 'Wizard de Cadastro',
      caption: 'Topo de formulário multi-etapa.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Padding(
            padding: EdgeInsets.all(ds.spacing.md),
            child: component,
          ),
        );
      },
    ),
    DocumentationStorybookContext<TrStepIndicator>(
      id: 'checkout',
      label: 'Checkout Mobile',
      caption: 'Largura compacta simulando tela de celular.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Center(
            child: SizedBox(
              width: 320,
              child: Padding(
                padding: EdgeInsets.all(ds.spacing.sm),
                child: component,
              ),
            ),
          ),
        );
      },
    ),
    DocumentationStorybookContext<TrStepIndicator>(
      id: 'onboarding',
      label: 'Onboarding',
      caption: 'Fluxo de ativação de conta em cartão.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Padding(
            padding: EdgeInsets.all(ds.spacing.lg),
            child: component,
          ),
        );
      },
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Início (Passo 1)',
      description: 'Primeira etapa ativa com 4 passos.',
    ),
    DocumentationStorybookScenario(
      name: 'Em progresso',
      description: 'Segunda etapa ativa com rótulos.',
    ),
    DocumentationStorybookScenario(
      name: 'Sem rótulos',
      description: 'Modo compacto numérico.',
    ),
    DocumentationStorybookScenario(
      name: 'Isolado',
      description: 'Inspeção direta do componente.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrStepIndicator> spec,
  ) {
    return _StepIndicatorStorybookView(spec: spec);
  }
}

class _StepIndicatorStorybookView extends StatefulWidget {
  const _StepIndicatorStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrStepIndicator> spec;

  @override
  Storybook<_StepIndicatorStorybookView> createState() =>
      _StepIndicatorStorybookViewState();
}

class _StepIndicatorStorybookViewState
    extends Storybook<_StepIndicatorStorybookView>
    with TrStorybookThemeMixin<_StepIndicatorStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrStepIndicator>>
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
      name: 'currentStep',
      type: 'int',
      description: 'Índice 0-based do passo atual (0 a 3).',
      selectedValue: VariableOption(value: 1),
      builders: _stepIndicatorBuildersAll,
    ),
    AttributeModel(
      name: 'showLabels',
      type: 'bool',
      description: 'Exibe rótulos abaixo de cada passo.',
      selectedValue: VariableOption(value: true),
      builders: _stepIndicatorBuildersAll,
    ),
  ];

  @override
  String get title => 'TrStepIndicator';

  @override
  String get description =>
      'Indicador de passos horizontal com estados concluído, ativo e pendente.';

  @override
  String get nameObjectInDisplay => 'TrStepIndicator';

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
        _setAttribute('currentStep', 0);
        _setAttribute('showLabels', true);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('currentStep', 1);
        _setAttribute('showLabels', true);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('currentStep', 2);
        _setAttribute('showLabels', false);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('currentStep', 1);
        _setAttribute('showLabels', true);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrStepIndicator.',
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
    final rawStep = _knob<int>('currentStep') ?? 1;
    final currentStep = rawStep.clamp(0, 3);
    final showLabels = _knob<bool>('showLabels') ?? true;

    return StorybookPreviewScaffold<
      DocumentationStorybookContext<TrStepIndicator>
    >(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = TrStepIndicator(
          totalSteps: 4,
          currentStep: currentStep,
          labels: showLabels
              ? const ['Identificação', 'Dados', 'Endereço', 'Confirmação']
              : null,
          onStepTapped: (index) {
            _setAttribute('currentStep', index);
            onUpdateAttributes(attributes);
            setState(() {});
          },
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
