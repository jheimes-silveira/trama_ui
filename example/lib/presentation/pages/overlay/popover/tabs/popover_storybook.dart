import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _popoverBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrPopover`.
final class PopoverStorybook extends ComponentStorybookTab<TrPopover> {
  /// Cria uma [PopoverStorybook].
  const PopoverStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrPopover>> get contexts => [
    DocumentationStorybookContext<TrPopover>(
      id: 'filter',
      label: 'Barra de Filtros',
      caption: 'Gatilho de filtro ancorado no topo.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
    DocumentationStorybookContext<TrPopover>(
      id: 'quota',
      label: 'Resumo de Cota',
      caption: 'Cartão informativo leve sobre consumo.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
    DocumentationStorybookContext<TrPopover>(
      id: 'share',
      label: 'Compartilhamento',
      caption: 'Ação de copiar link ancorada à direita.',
      contextBuilder: (context, component) => StorybookSurfaceCard(
        child: Align(alignment: Alignment.centerRight, child: component),
      ),
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Padrão',
      description: 'Fecha ao clicar fora e por Escape.',
    ),
    DocumentationStorybookScenario(
      name: 'Sem fechar fora',
      description: 'Exige clique no botão Fechar ou Escape.',
    ),
    DocumentationStorybookScenario(
      name: 'Sem autofocus',
      description: 'Mantém o foco no gatilho ao abrir.',
    ),
    DocumentationStorybookScenario(
      name: 'Isolado',
      description: 'Inspeção direta do componente.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrPopover> spec,
  ) {
    return _PopoverStorybookView(spec: spec);
  }
}

class _PopoverStorybookView extends StatefulWidget {
  const _PopoverStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrPopover> spec;

  @override
  Storybook<_PopoverStorybookView> createState() =>
      _PopoverStorybookViewState();
}

class _PopoverStorybookViewState extends Storybook<_PopoverStorybookView>
    with TrStorybookThemeMixin<_PopoverStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrPopover>>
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
      name: 'dismissOnTapOutside',
      type: 'bool',
      description: 'Fecha o popover ao tocar fora.',
      selectedValue: VariableOption(value: true),
      builders: _popoverBuildersAll,
    ),
    AttributeModel(
      name: 'autofocus',
      type: 'bool',
      description: 'Solicita foco automaticamente ao abrir.',
      selectedValue: VariableOption(value: true),
      builders: _popoverBuildersAll,
    ),
  ];

  @override
  String get title => 'TrPopover';

  @override
  String get description =>
      'Superfície flutuante ancorada com reposicionamento automático.';

  @override
  String get nameObjectInDisplay => 'TrPopover';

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
        _setAttribute('dismissOnTapOutside', true);
        _setAttribute('autofocus', true);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('dismissOnTapOutside', false);
        _setAttribute('autofocus', true);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('dismissOnTapOutside', true);
        _setAttribute('autofocus', false);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('dismissOnTapOutside', true);
        _setAttribute('autofocus', true);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrPopover.',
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
    final dismissOnTapOutside = _knob<bool>('dismissOnTapOutside') ?? true;
    final autofocus = _knob<bool>('autofocus') ?? true;

    return StorybookPreviewScaffold<DocumentationStorybookContext<TrPopover>>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = TrPopover(
          dismissOnTapOutside: dismissOnTapOutside,
          autofocus: autofocus,
          popoverBuilder: (ctx, ctrl) => Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Conteúdo do TrPopover'),
              const SizedBox(height: 8),
              TrButton(
                variant: TrButtonVariant.outline,
                onPressed: ctrl.hide,
                child: const Text('Fechar'),
              ),
            ],
          ),
          builder: (ctx, ctrl, _) => TrButton(
            variant: TrButtonVariant.primary,
            onPressed: ctrl.toggle,
            child: const Text('Abrir Popover'),
          ),
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
