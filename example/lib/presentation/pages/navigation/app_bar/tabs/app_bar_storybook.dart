import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _appBarBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrHeader` (App Bar).
final class AppBarStorybook extends ComponentStorybookTab<TrHeader> {
  /// Cria uma [AppBarStorybook].
  const AppBarStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrHeader>> get contexts => [
    DocumentationStorybookContext<TrHeader>(
      id: 'clients',
      label: 'Lista de Clientes',
      caption: 'Tela raiz com barra superior e listagem.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: ds.colors.outlineVariant),
              borderRadius: ds.borderRadius.md,
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                component,
                Padding(
                  padding: EdgeInsets.all(ds.spacing.md),
                  child: Text(
                    '128 clientes ativos',
                    style: ds.typography.bodySmall.copyWith(
                      color: ds.colors.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ),
    DocumentationStorybookContext<TrHeader>(
      id: 'edit_form',
      label: 'Edição de Registro',
      caption: 'Subtela de formulário com retorno e ação de salvar.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: ds.colors.outlineVariant),
              borderRadius: ds.borderRadius.md,
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                component,
                Padding(
                  padding: EdgeInsets.all(ds.spacing.md),
                  child: Text(
                    'Formulário de dados do cliente',
                    style: ds.typography.bodySmall.copyWith(
                      color: ds.colors.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ),
    DocumentationStorybookContext<TrHeader>(
      id: 'settings',
      label: 'Configurações',
      caption: 'Cabeçalho limpo para preferências do sistema.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: ds.colors.outlineVariant),
              borderRadius: ds.borderRadius.md,
            ),
            clipBehavior: Clip.antiAlias,
            child: component,
          ),
        );
      },
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Raiz com ações',
      description: 'Título à esquerda com busca e mais opções.',
    ),
    DocumentationStorybookScenario(
      name: 'Aninhado com voltar',
      description: 'Título centralizado e botão de retorno.',
    ),
    DocumentationStorybookScenario(
      name: 'Somente título',
      description: 'Cabeçalho mínimo sem ações.',
    ),
    DocumentationStorybookScenario(
      name: 'Isolado',
      description: 'Inspeção direta do componente.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrHeader> spec,
  ) {
    return _AppBarStorybookView(spec: spec);
  }
}

class _AppBarStorybookView extends StatefulWidget {
  const _AppBarStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrHeader> spec;

  @override
  Storybook<_AppBarStorybookView> createState() => _AppBarStorybookViewState();
}

class _AppBarStorybookViewState extends Storybook<_AppBarStorybookView>
    with TrStorybookThemeMixin<_AppBarStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrHeader>>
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
      description: 'Texto exibido como título do cabeçalho.',
      selectedValue: VariableOption(value: 'Clientes'),
      builders: _appBarBuildersAll,
    ),
    AttributeModel(
      name: 'nested',
      type: 'bool',
      description: 'Alterna entre TrHeader (raiz) e TrHeader.nested.',
      selectedValue: VariableOption(value: false),
      builders: _appBarBuildersAll,
    ),
    AttributeModel(
      name: 'showSuffixes',
      type: 'bool',
      description: 'Exibe ações de sufixo à direita.',
      selectedValue: VariableOption(value: true),
      builders: _appBarBuildersAll,
    ),
  ];

  @override
  String get title => 'TrHeader (App Bar)';

  @override
  String get description =>
      'Cabeçalho superior com suporte a layout raiz e aninhado.';

  @override
  String get nameObjectInDisplay => 'TrHeader';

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
        _setAttribute('title', 'Clientes');
        _setAttribute('nested', false);
        _setAttribute('showSuffixes', true);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('title', 'Editar cliente');
        _setAttribute('nested', true);
        _setAttribute('showSuffixes', true);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('title', 'Configurações');
        _setAttribute('nested', false);
        _setAttribute('showSuffixes', false);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('title', 'Clientes');
        _setAttribute('nested', false);
        _setAttribute('showSuffixes', true);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrHeader.',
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
    final titleText = _knob<String>('title') ?? 'Clientes';
    final nested = _knob<bool>('nested') ?? false;
    final showSuffixes = _knob<bool>('showSuffixes') ?? true;

    return StorybookPreviewScaffold<DocumentationStorybookContext<TrHeader>>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final suffixes = showSuffixes
            ? <Widget>[
                TrHeaderAction(
                  icon: TrIcons.search,
                  onPress: () {},
                  semanticsLabel: 'Buscar',
                ),
                TrHeaderAction(
                  icon: TrIcons.moreVertical,
                  onPress: () {},
                  semanticsLabel: 'Mais opções',
                ),
              ]
            : const <Widget>[];

        final component = nested
            ? TrHeader.nested(
                title: Text(titleText),
                prefixes: [TrHeaderAction.back(onPress: () {})],
                suffixes: suffixes,
              )
            : TrHeader(title: Text(titleText), suffixes: suffixes);

        return ctx.contextBuilder(context, component);
      },
    );
  }
}
