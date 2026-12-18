import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _progressBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrProgress`.
final class ProgressStorybook extends ComponentStorybookTab<TrProgress> {
  /// Cria uma [ProgressStorybook].
  const ProgressStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrProgress>> get contexts => [
    DocumentationStorybookContext<TrProgress>(
      id: 'upload',
      label: 'Card de Upload',
      caption: 'Progresso de envio de arquivo fiscal dentro de um card.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Enviando catalogo_produtos.csv',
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
    DocumentationStorybookContext<TrProgress>(
      id: 'quota',
      label: 'Cota de Armazenamento',
      caption: 'Uso do plano mensal exibido em barra de resumo.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Armazenamento utilizado',
                style: ds.typography.labelLarge.copyWith(
                  color: ds.colors.onSurface,
                ),
              ),
              SizedBox(height: ds.spacing.xs),
              component,
            ],
          ),
        );
      },
    ),
    DocumentationStorybookContext<TrProgress>(
      id: 'sync',
      label: 'Barra de Sincronização',
      caption: 'Indicador acompanhado de mensagem de status.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Row(
            children: [
              Expanded(child: component),
              SizedBox(width: ds.spacing.sm),
              Text(
                'Sincronizando...',
                style: ds.typography.bodySmall.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        );
      },
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Linear 65%',
      description: 'Barra horizontal determinada.',
    ),
    DocumentationStorybookScenario(
      name: 'Linear indeterminado',
      description: 'Barra horizontal em carregamento contínuo.',
    ),
    DocumentationStorybookScenario(
      name: 'Circular 80%',
      description: 'Anel circular determinado.',
    ),
    DocumentationStorybookScenario(
      name: 'Circular indeterminado',
      description: 'Spinner circular contínuo.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrProgress> spec,
  ) {
    return _ProgressStorybookView(spec: spec);
  }
}

class _ProgressStorybookView extends StatefulWidget {
  const _ProgressStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrProgress> spec;

  @override
  Storybook<_ProgressStorybookView> createState() =>
      _ProgressStorybookViewState();
}

class _ProgressStorybookViewState extends Storybook<_ProgressStorybookView>
    with TrStorybookThemeMixin<_ProgressStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrProgress>>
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
      name: 'circular',
      type: 'bool',
      description: 'Alterna entre linear (false) e circular (true).',
      selectedValue: VariableOption(value: false),
      builders: _progressBuildersAll,
    ),
    AttributeModel(
      name: 'indeterminate',
      type: 'bool',
      description: 'Quando true, define value como null.',
      selectedValue: VariableOption(value: false),
      builders: _progressBuildersAll,
    ),
    AttributeModel(
      name: 'value',
      type: 'double',
      description: 'Progresso determinado entre 0.0 e 1.0.',
      selectedValue: VariableOption(value: 0.65),
      builders: _progressBuildersAll,
    ),
  ];

  @override
  String get title => 'TrProgress';

  @override
  String get description =>
      'Indicador de progresso linear ou circular, determinado ou indeterminado.';

  @override
  String get nameObjectInDisplay => 'TrProgress';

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
        _setAttribute('circular', false);
        _setAttribute('indeterminate', false);
        _setAttribute('value', 0.65);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('circular', false);
        _setAttribute('indeterminate', true);
        _presentationContext.value = widget.spec.contexts[2];
      case 2:
        _setAttribute('circular', true);
        _setAttribute('indeterminate', false);
        _setAttribute('value', 0.8);
        _presentationContext.value = widget.spec.contexts[1];
      default:
        _setAttribute('circular', true);
        _setAttribute('indeterminate', true);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrProgress.',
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
    final circular = _knob<bool>('circular') ?? false;
    final indeterminate = _knob<bool>('indeterminate') ?? false;
    final rawValue = _knob<double>('value') ?? 0.65;
    final value = indeterminate ? null : rawValue.clamp(0.0, 1.0);

    return StorybookPreviewScaffold<DocumentationStorybookContext<TrProgress>>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = circular
            ? TrProgress.circular(
                value: value,
                size: 36,
                strokeWidth: 4,
                semanticsLabel: 'Progresso circular',
              )
            : TrProgress.linear(
                value: value,
                semanticsLabel: 'Progresso linear',
              );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
