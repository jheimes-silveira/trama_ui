import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _popoverMenuBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrPopoverMenu`.
final class PopoverMenuStorybook extends ComponentStorybookTab<TrPopoverMenu> {
  /// Cria uma [PopoverMenuStorybook].
  const PopoverMenuStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrPopoverMenu>> get contexts => [
    DocumentationStorybookContext<TrPopoverMenu>(
      id: 'table',
      label: 'Linha de Tabela',
      caption: 'Menu de ações secundárias de um registro.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
    DocumentationStorybookContext<TrPopoverMenu>(
      id: 'header',
      label: 'Menu da Conta',
      caption: 'Gatilho alinhado à direita no cabeçalho.',
      contextBuilder: (context, component) => StorybookSurfaceCard(
        child: Align(alignment: Alignment.centerRight, child: component),
      ),
    ),
    DocumentationStorybookContext<TrPopoverMenu>(
      id: 'toolbar',
      label: 'Barra de Ferramentas',
      caption: 'Menu de exportação em múltiplos formatos.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Padrão',
      description: 'Fecha ao selecionar item.',
    ),
    DocumentationStorybookScenario(
      name: 'Mantém aberto',
      description: 'closeOnSelect desativado.',
    ),
    DocumentationStorybookScenario(
      name: 'Sem fechar fora',
      description: 'dismissOnTapOutside desativado.',
    ),
    DocumentationStorybookScenario(
      name: 'Isolado',
      description: 'Inspeção direta do componente.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrPopoverMenu> spec,
  ) {
    return _PopoverMenuStorybookView(spec: spec);
  }
}

class _PopoverMenuStorybookView extends StatefulWidget {
  const _PopoverMenuStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrPopoverMenu> spec;

  @override
  Storybook<_PopoverMenuStorybookView> createState() =>
      _PopoverMenuStorybookViewState();
}

class _PopoverMenuStorybookViewState
    extends Storybook<_PopoverMenuStorybookView>
    with TrStorybookThemeMixin<_PopoverMenuStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrPopoverMenu>>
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
      name: 'closeOnSelect',
      type: 'bool',
      description: 'Fecha automaticamente ao clicar em um item.',
      selectedValue: VariableOption(value: true),
      builders: _popoverMenuBuildersAll,
    ),
    AttributeModel(
      name: 'dismissOnTapOutside',
      type: 'bool',
      description: 'Fecha ao tocar fora do menu.',
      selectedValue: VariableOption(value: true),
      builders: _popoverMenuBuildersAll,
    ),
  ];

  @override
  String get title => 'TrPopoverMenu';

  @override
  String get description =>
      'Menu popover ancorado composto por TrPopover e TrItemGroup.';

  @override
  String get nameObjectInDisplay => 'TrPopoverMenu';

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
        _setAttribute('closeOnSelect', true);
        _setAttribute('dismissOnTapOutside', true);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('closeOnSelect', false);
        _setAttribute('dismissOnTapOutside', true);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('closeOnSelect', true);
        _setAttribute('dismissOnTapOutside', false);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('closeOnSelect', true);
        _setAttribute('dismissOnTapOutside', true);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrPopoverMenu.',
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
    final closeOnSelect = _knob<bool>('closeOnSelect') ?? true;
    final dismissOnTapOutside = _knob<bool>('dismissOnTapOutside') ?? true;

    return StorybookPreviewScaffold<
      DocumentationStorybookContext<TrPopoverMenu>
    >(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = TrPopoverMenu(
          closeOnSelect: closeOnSelect,
          dismissOnTapOutside: dismissOnTapOutside,
          menu: [
            TrItemGroup(
              children: [
                TrItem(
                  prefix: const TrIcon(TrIcons.fileText, size: 16),
                  title: const Text('Editar'),
                  onPress: () {},
                ),
                TrItem(
                  prefix: const TrIcon(TrIcons.copy, size: 16),
                  title: const Text('Duplicar'),
                  onPress: () {},
                ),
              ],
            ),
            TrItemGroup(
              children: [
                TrItem(
                  prefix: const TrIcon(TrIcons.error, size: 16),
                  title: const Text('Excluir'),
                  onPress: () {},
                ),
              ],
            ),
          ],
          builder: (ctx, ctrl, _) => TrButton(
            variant: TrButtonVariant.primary,
            onPressed: ctrl.toggle,
            child: const Text('Abrir Menu'),
          ),
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
