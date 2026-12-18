import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _topSnackbarBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrTopSnackbar` (equivalente `TrToast`).
final class TopSnackbarStorybook extends ComponentStorybookTab<TrToast> {
  /// Cria uma [TopSnackbarStorybook].
  const TopSnackbarStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrToast>> get contexts => [
    DocumentationStorybookContext<TrToast>(
      id: 'top_overlay',
      label: 'Topo da Tela',
      caption: 'Simulação de notificação ancorada no topo da viewport.',
      contextBuilder: (context, component) => StorybookSurfaceCard(
        child: Align(alignment: Alignment.topCenter, child: component),
      ),
    ),
    DocumentationStorybookContext<TrToast>(
      id: 'form_save',
      label: 'Após Salvar Formulário',
      caption: 'Feedback imediato após submissão de cadastro.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
    DocumentationStorybookContext<TrToast>(
      id: 'sync_error',
      label: 'Erro de Sincronização',
      caption: 'Notificação destrutiva de falha de rede.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Sucesso',
      description: 'Equivalente a showSuccess usando TrToast.success.',
    ),
    DocumentationStorybookScenario(
      name: 'Informativo',
      description: 'Equivalente a showInfo usando TrToast padrão.',
    ),
    DocumentationStorybookScenario(
      name: 'Aviso',
      description: 'Variante warning para alerta de cautela.',
    ),
    DocumentationStorybookScenario(
      name: 'Erro',
      description: 'Equivalente a showError usando TrToast.destructive.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrToast> spec,
  ) {
    return _TopSnackbarStorybookView(spec: spec);
  }
}

class _TopSnackbarStorybookView extends StatefulWidget {
  const _TopSnackbarStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrToast> spec;

  @override
  Storybook<_TopSnackbarStorybookView> createState() =>
      _TopSnackbarStorybookViewState();
}

class _TopSnackbarStorybookViewState
    extends Storybook<_TopSnackbarStorybookView>
    with TrStorybookThemeMixin<_TopSnackbarStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrToast>>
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
      name: 'title',
      type: 'String',
      description: 'Título da notificação.',
      selectedValue: VariableOption(value: 'Pedido salvo com sucesso'),
      builders: _topSnackbarBuildersAll,
    ),
    AttributeModel(
      name: 'description',
      type: 'String',
      description: 'Descrição complementar opcional.',
      selectedValue: VariableOption(
        value: 'O comprovante foi enviado por e-mail.',
      ),
      builders: _topSnackbarBuildersAll,
    ),
    AttributeModel(
      name: 'variantIndex',
      type: 'int',
      description: '0=default_, 1=success, 2=warning, 3=destructive.',
      selectedValue: VariableOption(value: 1),
      builders: _topSnackbarBuildersAll,
    ),
  ];

  @override
  String get title => 'TrTopSnackbar (Deprecado)';

  @override
  String get description =>
      'Preview do substituto recomendado TrToast para notificações rápidas.';

  @override
  String get nameObjectInDisplay => 'TrToast';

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
        _setAttribute('variantIndex', 1);
        _setAttribute('title', 'Pedido salvo com sucesso');
        _setAttribute('description', 'O comprovante foi enviado por e-mail.');
        _presentationContext.value = widget.spec.contexts[1];
      case 1:
        _setAttribute('variantIndex', 0);
        _setAttribute('title', 'Exportação iniciada');
        _setAttribute('description', 'O CSV ficará pronto em instantes.');
        _presentationContext.value = widget.spec.contexts[0];
      case 2:
        _setAttribute('variantIndex', 2);
        _setAttribute('title', 'Conexão instável');
        _setAttribute('description', 'Tentando restabelecer sincronização.');
        _presentationContext.value = widget.spec.contexts.last;
      default:
        _setAttribute('variantIndex', 3);
        _setAttribute('title', 'Erro ao conectar');
        _setAttribute(
          'description',
          'Verifique sua internet e tente novamente.',
        );
        _presentationContext.value = widget.spec.contexts[2];
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos de migração para TrToast.',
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
    final titleText = _knob<String>('title') ?? 'Pedido salvo com sucesso';
    final descriptionText = _knob<String>('description') ?? '';
    final variantIdx = (_knob<int>('variantIndex') ?? 1).clamp(
      0,
      TrToastVariant.values.length - 1,
    );
    final variant = TrToastVariant.values[variantIdx];

    return StorybookPreviewScaffold<DocumentationStorybookContext<TrToast>>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = TrToast(
          title: Text(titleText),
          description: descriptionText.isNotEmpty
              ? Text(descriptionText)
              : null,
          variant: variant,
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
