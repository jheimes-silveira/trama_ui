import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _dialogBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrDialog`.
final class DialogStorybook extends ComponentStorybookTab<TrDialog> {
  /// Cria uma [DialogStorybook].
  const DialogStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrDialog>> get contexts => [
    DocumentationStorybookContext<TrDialog>(
      id: 'confirm',
      label: 'Confirmação de Ação',
      caption: 'Diálogo sobre superfície de aplicação.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
    DocumentationStorybookContext<TrDialog>(
      id: 'destructive',
      label: 'Exclusão Destrutiva',
      caption: 'Decisão irreversível com destaque visual.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
    DocumentationStorybookContext<TrDialog>(
      id: 'mobile',
      label: 'Viewport Estreita',
      caption: 'Prévia em largura compacta para validar empilhamento.',
      contextBuilder: (context, component) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 320),
          child: component,
        ),
      ),
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Horizontal',
      description: 'Ações lado a lado.',
    ),
    DocumentationStorybookScenario(
      name: 'Vertical',
      description: 'Ações empilhadas em largura total.',
    ),
    DocumentationStorybookScenario(
      name: 'Sem corpo',
      description: 'Apenas título e ações.',
    ),
    DocumentationStorybookScenario(
      name: 'Isolado',
      description: 'Inspeção direta do componente.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrDialog> spec,
  ) {
    return _DialogStorybookView(spec: spec);
  }
}

class _DialogStorybookView extends StatefulWidget {
  const _DialogStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrDialog> spec;

  @override
  Storybook<_DialogStorybookView> createState() => _DialogStorybookViewState();
}

class _DialogStorybookViewState extends Storybook<_DialogStorybookView>
    with TrStorybookThemeMixin<_DialogStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrDialog>>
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
      name: 'verticalActions',
      type: 'bool',
      description: 'Empilha as ações verticalmente (TrDialog.vertical).',
      selectedValue: VariableOption(value: false),
      builders: _dialogBuildersAll,
    ),
    AttributeModel(
      name: 'showBody',
      type: 'bool',
      description: 'Exibe o texto explicativo no slot body.',
      selectedValue: VariableOption(value: true),
      builders: _dialogBuildersAll,
    ),
  ];

  @override
  String get title => 'TrDialog';

  @override
  String get description =>
      'Contêiner de diálogo modal com ações horizontais, verticais ou adaptativas.';

  @override
  String get nameObjectInDisplay => 'TrDialog';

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
        _setAttribute('verticalActions', false);
        _setAttribute('showBody', true);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('verticalActions', true);
        _setAttribute('showBody', true);
        _presentationContext.value = widget.spec.contexts[2];
      case 2:
        _setAttribute('verticalActions', false);
        _setAttribute('showBody', false);
        _presentationContext.value = widget.spec.contexts[1];
      default:
        _setAttribute('verticalActions', false);
        _setAttribute('showBody', true);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrDialog.',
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
    final verticalActions = _knob<bool>('verticalActions') ?? false;
    final showBody = _knob<bool>('showBody') ?? true;

    return StorybookPreviewScaffold<DocumentationStorybookContext<TrDialog>>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final actions = <Widget>[
          TrButton(
            variant: TrButtonVariant.outline,
            onPressed: () {},
            child: const Text('Cancelar'),
          ),
          TrButton(
            variant: TrButtonVariant.primary,
            onPressed: () {},
            child: const Text('Confirmar'),
          ),
        ];
        final component = verticalActions
            ? TrDialog.vertical(
                title: const Text('Publicar versão 2.4?'),
                body: showBody
                    ? const Text(
                        'As alterações ficarão disponíveis para todos os usuários.',
                      )
                    : null,
                actions: actions,
              )
            : TrDialog.horizontal(
                title: const Text('Publicar versão 2.4?'),
                body: showBody
                    ? const Text(
                        'As alterações ficarão disponíveis para todos os usuários.',
                      )
                    : null,
                actions: actions,
              );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
