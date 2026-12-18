import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _contextMenuBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrContextMenu`.
final class ContextMenuStorybook extends ComponentStorybookTab<TrContextMenu> {
  /// Cria uma [ContextMenuStorybook].
  const ContextMenuStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrContextMenu>> get contexts => [
    DocumentationStorybookContext<TrContextMenu>(
      id: 'files',
      label: 'Lista de Arquivos',
      caption: 'Clique direito ou toque longo sobre um documento.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
    DocumentationStorybookContext<TrContextMenu>(
      id: 'kanban',
      label: 'Card Kanban',
      caption: 'Ações rápidas sobre uma tarefa do quadro.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
    DocumentationStorybookContext<TrContextMenu>(
      id: 'canvas',
      label: 'Camada de Canvas',
      caption: 'Operações de edição e bloqueio sobre um elemento visual.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Padrão',
      description: 'Clique secundário e toque longo ativos.',
    ),
    DocumentationStorybookScenario(
      name: 'Sem toque longo',
      description: 'Apenas clique direito habilitado.',
    ),
    DocumentationStorybookScenario(
      name: 'Mantém aberto',
      description: 'closeOnSelect desativado para múltiplas ações.',
    ),
    DocumentationStorybookScenario(
      name: 'Isolado',
      description: 'Inspeção direta do componente.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrContextMenu> spec,
  ) {
    return _ContextMenuStorybookView(spec: spec);
  }
}

class _ContextMenuStorybookView extends StatefulWidget {
  const _ContextMenuStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrContextMenu> spec;

  @override
  Storybook<_ContextMenuStorybookView> createState() =>
      _ContextMenuStorybookViewState();
}

class _ContextMenuStorybookViewState
    extends Storybook<_ContextMenuStorybookView>
    with TrStorybookThemeMixin<_ContextMenuStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrContextMenu>>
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
      description: 'Fecha o menu automaticamente ao selecionar um item.',
      selectedValue: VariableOption(value: true),
      builders: _contextMenuBuildersAll,
    ),
    AttributeModel(
      name: 'enableLongPress',
      type: 'bool',
      description: 'Habilita abertura por toque longo.',
      selectedValue: VariableOption(value: true),
      builders: _contextMenuBuildersAll,
    ),
    AttributeModel(
      name: 'dismissOnEscape',
      type: 'bool',
      description: 'Permite fechar o menu pressionando Escape.',
      selectedValue: VariableOption(value: true),
      builders: _contextMenuBuildersAll,
    ),
  ];

  @override
  String get title => 'TrContextMenu';

  @override
  String get description =>
      'Menu de contexto acionado por clique secundário ou toque longo.';

  @override
  String get nameObjectInDisplay => 'TrContextMenu';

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
        _setAttribute('enableLongPress', true);
        _setAttribute('dismissOnEscape', true);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('closeOnSelect', true);
        _setAttribute('enableLongPress', false);
        _setAttribute('dismissOnEscape', true);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('closeOnSelect', false);
        _setAttribute('enableLongPress', true);
        _setAttribute('dismissOnEscape', true);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('closeOnSelect', true);
        _setAttribute('enableLongPress', true);
        _setAttribute('dismissOnEscape', true);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrContextMenu.',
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
    final enableLongPress = _knob<bool>('enableLongPress') ?? true;
    final dismissOnEscape = _knob<bool>('dismissOnEscape') ?? true;

    return StorybookPreviewScaffold<
      DocumentationStorybookContext<TrContextMenu>
    >(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final ds = TrTheme.of(context);
        final component = TrContextMenu(
          closeOnSelect: closeOnSelect,
          enableLongPress: enableLongPress,
          dismissOnEscape: dismissOnEscape,
          menu: [
            TrItemGroup(
              children: [
                TrItem(
                  prefix: const TrIcon(TrIcons.copy, size: 16),
                  title: const Text('Duplicar'),
                  onPress: () {},
                ),
                TrItem(
                  prefix: const TrIcon(TrIcons.fileText, size: 16),
                  title: const Text('Renomear'),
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
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(ds.spacing.md),
            decoration: BoxDecoration(
              color: ds.colors.surface,
              border: Border.all(color: ds.colors.outlineVariant),
              borderRadius: ds.borderRadius.md,
            ),
            child: Text(
              'Clique direito ou toque longo aqui',
              style: ds.typography.bodyMedium.copyWith(
                color: ds.colors.onSurface,
              ),
            ),
          ),
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
