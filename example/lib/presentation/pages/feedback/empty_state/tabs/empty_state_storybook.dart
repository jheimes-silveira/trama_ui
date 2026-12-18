import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _emptyStateBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrEmptyState`.
final class EmptyStateStorybook extends ComponentStorybookTab<TrEmptyState> {
  /// Cria uma [EmptyStateStorybook].
  const EmptyStateStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrEmptyState>> get contexts => [
    DocumentationStorybookContext<TrEmptyState>(
      id: 'orders',
      label: 'Lista de Pedidos',
      caption: 'Estado vazio dentro de um card de listagem de pedidos.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
    DocumentationStorybookContext<TrEmptyState>(
      id: 'search',
      label: 'Resultado de Busca',
      caption: 'Exibido abaixo da barra de pesquisa quando não há resultados.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Resultados para "SKU-9999"',
                style: ds.typography.labelLarge.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
              SizedBox(height: ds.spacing.sm),
              component,
            ],
          ),
        );
      },
    ),
    DocumentationStorybookContext<TrEmptyState>(
      id: 'notifications',
      label: 'Central de Notificações',
      caption: 'Painel de avisos sem pendências.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Busca sem resultado',
      description: 'Ícone de lupa com orientação para limpar filtros.',
    ),
    DocumentationStorybookScenario(
      name: 'Caixa de entrada vazia',
      description: 'Ícone inbox com estado positivo.',
    ),
    DocumentationStorybookScenario(
      name: 'Catálogo inicial',
      description: 'Primeiro acesso sem produtos cadastrados.',
    ),
    DocumentationStorybookScenario(
      name: 'Compacto (48px)',
      description: 'Escala reduzida para cards e painéis.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrEmptyState> spec,
  ) {
    return _EmptyStateStorybookView(spec: spec);
  }
}

class _EmptyStateStorybookView extends StatefulWidget {
  const _EmptyStateStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrEmptyState> spec;

  @override
  Storybook<_EmptyStateStorybookView> createState() =>
      _EmptyStateStorybookViewState();
}

class _EmptyStateStorybookViewState extends Storybook<_EmptyStateStorybookView>
    with TrStorybookThemeMixin<_EmptyStateStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrEmptyState>>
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
      description: 'Título principal do estado vazio.',
      selectedValue: VariableOption(value: 'Nenhum pedido encontrado'),
      builders: _emptyStateBuildersAll,
    ),
    AttributeModel(
      name: 'description',
      type: 'String',
      description: 'Descrição explicativa exibida abaixo do título.',
      selectedValue: VariableOption(
        value: 'Ajuste os filtros ou busque por outro código de pedido.',
      ),
      builders: _emptyStateBuildersAll,
    ),
    AttributeModel(
      name: 'iconSize',
      type: 'double',
      description: 'Tamanho do ícone em pixels lógicos.',
      selectedValue: VariableOption(value: 56.0),
      builders: _emptyStateBuildersAll,
    ),
  ];

  @override
  String get title => 'TrEmptyState';

  @override
  String get description =>
      'Componente centralizado para comunicar estados vazios.';

  @override
  String get nameObjectInDisplay => 'TrEmptyState';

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
        _setAttribute('title', 'Nenhum pedido encontrado');
        _setAttribute(
          'description',
          'Ajuste os filtros ou busque por outro código de pedido.',
        );
        _setAttribute('iconSize', 56.0);
        _presentationContext.value = widget.spec.contexts[1];
      case 1:
        _setAttribute('title', 'Caixa de entrada vazia');
        _setAttribute(
          'description',
          'Todas as notificações operacionais foram lidas.',
        );
        _setAttribute('iconSize', 64.0);
        _presentationContext.value = widget.spec.contexts[2];
      case 2:
        _setAttribute('title', 'Nenhum produto cadastrado');
        _setAttribute(
          'description',
          'Cadastre o primeiro item ou importe uma planilha CSV.',
        );
        _setAttribute('iconSize', 72.0);
        _presentationContext.value = widget.spec.contexts[0];
      default:
        _setAttribute('title', 'Sem registros recentes');
        _setAttribute('description', 'Os novos itens aparecerão aqui.');
        _setAttribute('iconSize', 48.0);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrEmptyState.',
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
    final titleText = _knob<String>('title') ?? 'Nenhum pedido encontrado';
    final descriptionText =
        _knob<String>('description') ??
        'Ajuste os filtros ou busque por outro código de pedido.';
    final iconSize = (_knob<double>('iconSize') ?? 56.0).clamp(24.0, 120.0);

    return StorybookPreviewScaffold<
      DocumentationStorybookContext<TrEmptyState>
    >(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = TrEmptyState(
          icon: TrIcons.search,
          iconSize: iconSize,
          title: titleText,
          description: descriptionText,
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
