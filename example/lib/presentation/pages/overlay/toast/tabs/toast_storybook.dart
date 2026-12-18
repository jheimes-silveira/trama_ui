import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _toastBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrToast`.
final class ToastStorybook extends ComponentStorybookTab<TrToast> {
  /// Cria uma [ToastStorybook].
  const ToastStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrToast>> get contexts => [
    DocumentationStorybookContext<TrToast>(
      id: 'corner',
      label: 'Canto Inferior Direito',
      caption: 'Posição padrão do TrToaster em desktop.',
      contextBuilder: (context, component) => StorybookSurfaceCard(
        child: Align(alignment: Alignment.bottomRight, child: component),
      ),
    ),
    DocumentationStorybookContext<TrToast>(
      id: 'top',
      label: 'Topo Centralizado',
      caption: 'Feedback rápido no topo da tela.',
      contextBuilder: (context, component) => StorybookSurfaceCard(
        child: Align(alignment: Alignment.topCenter, child: component),
      ),
    ),
    DocumentationStorybookContext<TrToast>(
      id: 'mobile',
      label: 'Largura Compacta',
      caption: 'Prévia em viewport estreita.',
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
      name: 'Padrão',
      description: 'Toast informativo neutro.',
    ),
    DocumentationStorybookScenario(
      name: 'Sucesso',
      description: 'Confirmação positiva.',
    ),
    DocumentationStorybookScenario(
      name: 'Aviso',
      description: 'Alerta preventivo.',
    ),
    DocumentationStorybookScenario(
      name: 'Erro com fechar',
      description: 'Variante destrutiva com botão de fechar.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrToast> spec,
  ) {
    return _ToastStorybookView(spec: spec);
  }
}

class _ToastStorybookView extends StatefulWidget {
  const _ToastStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrToast> spec;

  @override
  Storybook<_ToastStorybookView> createState() => _ToastStorybookViewState();
}

class _ToastStorybookViewState extends Storybook<_ToastStorybookView>
    with TrStorybookThemeMixin<_ToastStorybookView> {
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
      name: 'variantIndex',
      type: 'int',
      description: '0=default_, 1=success, 2=warning, 3=destructive.',
      selectedValue: VariableOption(value: 0),
      builders: _toastBuildersAll,
    ),
    AttributeModel(
      name: 'showCloseButton',
      type: 'bool',
      description: 'Exibe o botão de fechar no cartão.',
      selectedValue: VariableOption(value: false),
      builders: _toastBuildersAll,
    ),
  ];

  @override
  String get title => 'TrToast';

  @override
  String get description =>
      'Cartão de notificação transitória com variantes semânticas.';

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
        _setAttribute('variantIndex', 0);
        _setAttribute('showCloseButton', false);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('variantIndex', 1);
        _setAttribute('showCloseButton', false);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('variantIndex', 2);
        _setAttribute('showCloseButton', true);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('variantIndex', 3);
        _setAttribute('showCloseButton', true);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrToast.',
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
    final rawIdx = _knob<int>('variantIndex') ?? 0;
    final variant = TrToastVariant
        .values[rawIdx.clamp(0, TrToastVariant.values.length - 1)];
    final showCloseButton = _knob<bool>('showCloseButton') ?? false;

    return StorybookPreviewScaffold<DocumentationStorybookContext<TrToast>>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = TrToast(
          variant: variant,
          title: Text('Notificação ${variant.name}'),
          description: const Text('Mensagem de apoio exibida no TrToast.'),
          showCloseButton: showCloseButton,
          onDismiss: showCloseButton ? () {} : null,
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
