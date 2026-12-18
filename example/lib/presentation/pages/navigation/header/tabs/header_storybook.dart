import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _headerBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrHeader`.
final class HeaderStorybook extends ComponentStorybookTab<TrHeader> {
  /// Cria uma [HeaderStorybook].
  const HeaderStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrHeader>> get contexts => [
    DocumentationStorybookContext<TrHeader>(
      id: 'dashboard',
      label: 'Tela Raiz',
      caption: 'Cabeçalho no topo de uma listagem principal.',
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
                    'Conteúdo da tela raiz',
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
      id: 'nested_detail',
      label: 'Subtela de Detalhe',
      caption: 'Navegação aninhada com retorno.',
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
    DocumentationStorybookContext<TrHeader>(
      id: 'mobile_narrow',
      label: 'Largura Mobile',
      caption: 'Verifica truncamento do título em 320px.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Center(
            child: Container(
              width: 320,
              decoration: BoxDecoration(
                border: Border.all(color: ds.colors.outlineVariant),
                borderRadius: ds.borderRadius.md,
              ),
              clipBehavior: Clip.antiAlias,
              child: component,
            ),
          ),
        );
      },
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Raiz com ações',
      description: 'Título à esquerda com busca e opções.',
    ),
    DocumentationStorybookScenario(
      name: 'Aninhado com voltar',
      description: 'Título centralizado e prefixo de retorno.',
    ),
    DocumentationStorybookScenario(
      name: 'Somente título',
      description: 'Cabeçalho minimalista sem ações.',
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
    return _HeaderStorybookView(spec: spec);
  }
}

class _HeaderStorybookView extends StatefulWidget {
  const _HeaderStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrHeader> spec;

  @override
  Storybook<_HeaderStorybookView> createState() => _HeaderStorybookViewState();
}

class _HeaderStorybookViewState extends Storybook<_HeaderStorybookView>
    with TrStorybookThemeMixin<_HeaderStorybookView> {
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
      description: 'Texto exibido como título.',
      selectedValue: VariableOption(value: 'Pedidos'),
      builders: _headerBuildersAll,
    ),
    AttributeModel(
      name: 'nested',
      type: 'bool',
      description: 'Usa TrHeader.nested quando verdadeiro.',
      selectedValue: VariableOption(value: false),
      builders: _headerBuildersAll,
    ),
    AttributeModel(
      name: 'showActions',
      type: 'bool',
      description: 'Exibe ações de sufixo.',
      selectedValue: VariableOption(value: true),
      builders: _headerBuildersAll,
    ),
  ];

  @override
  String get title => 'TrHeader';

  @override
  String get description =>
      'Cabeçalho superior com layouts raiz e aninhado integrados ao TrTheme.';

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
        _setAttribute('title', 'Pedidos');
        _setAttribute('nested', false);
        _setAttribute('showActions', true);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('title', 'Detalhes do Pedido');
        _setAttribute('nested', true);
        _setAttribute('showActions', true);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('title', 'Configurações');
        _setAttribute('nested', false);
        _setAttribute('showActions', false);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('title', 'Pedidos');
        _setAttribute('nested', false);
        _setAttribute('showActions', true);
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
    final titleText = _knob<String>('title') ?? 'Pedidos';
    final nested = _knob<bool>('nested') ?? false;
    final showActions = _knob<bool>('showActions') ?? true;

    return StorybookPreviewScaffold<DocumentationStorybookContext<TrHeader>>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final suffixes = showActions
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
