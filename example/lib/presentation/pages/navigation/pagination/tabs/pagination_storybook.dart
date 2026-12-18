import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _paginationBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrPagination`.
final class PaginationStorybook extends ComponentStorybookTab<TrPagination> {
  /// Cria uma [PaginationStorybook].
  const PaginationStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrPagination>> get contexts => [
    DocumentationStorybookContext<TrPagination>(
      id: 'table_footer',
      label: 'Rodapé de Tabela',
      caption: 'Paginação posicionada abaixo de uma listagem de dados.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Mostrando 20 de 240 registros',
                style: ds.typography.bodySmall.copyWith(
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
    DocumentationStorybookContext<TrPagination>(
      id: 'centered_bar',
      label: 'Centralizado',
      caption: 'Paginação centralizada em rodapé de catálogo.',
      contextBuilder: (context, component) {
        return StorybookSurfaceCard(child: Center(child: component));
      },
    ),
    DocumentationStorybookContext<TrPagination>(
      id: 'narrow_card',
      label: 'Largura Estreita',
      caption: 'Verifica comportamento de Wrap em 300px.',
      contextBuilder: (context, component) {
        return StorybookSurfaceCard(
          child: Center(child: SizedBox(width: 300, child: component)),
        );
      },
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: '12 páginas (início)',
      description: 'Página 1 ativa com Anterior desabilitado.',
    ),
    DocumentationStorybookScenario(
      name: 'Meio da lista',
      description: 'Página 6 ativa com reticências nos dois lados.',
    ),
    DocumentationStorybookScenario(
      name: 'Sem botões de borda',
      description: 'Modo compacto apenas com números.',
    ),
    DocumentationStorybookScenario(
      name: 'Isolado',
      description: 'Inspeção direta do componente.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrPagination> spec,
  ) {
    return _PaginationStorybookView(spec: spec);
  }
}

class _PaginationStorybookView extends StatefulWidget {
  const _PaginationStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrPagination> spec;

  @override
  Storybook<_PaginationStorybookView> createState() =>
      _PaginationStorybookViewState();
}

class _PaginationStorybookViewState extends Storybook<_PaginationStorybookView>
    with TrStorybookThemeMixin<_PaginationStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrPagination>>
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
      name: 'totalPages',
      type: 'int',
      description: 'Total de páginas disponíveis (1 a 30).',
      selectedValue: VariableOption(value: 12),
      builders: _paginationBuildersAll,
    ),
    AttributeModel(
      name: 'initialPage',
      type: 'int',
      description: 'Página ativa inicial (base-1).',
      selectedValue: VariableOption(value: 1),
      builders: _paginationBuildersAll,
    ),
    AttributeModel(
      name: 'showEdges',
      type: 'bool',
      description: 'Exibe os botões Anterior e Próxima.',
      selectedValue: VariableOption(value: true),
      builders: _paginationBuildersAll,
    ),
  ];

  @override
  String get title => 'TrPagination';

  @override
  String get description =>
      'Barra de navegação por páginas com limites estritos e reticências.';

  @override
  String get nameObjectInDisplay => 'TrPagination';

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
        _setAttribute('totalPages', 12);
        _setAttribute('initialPage', 1);
        _setAttribute('showEdges', true);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('totalPages', 12);
        _setAttribute('initialPage', 6);
        _setAttribute('showEdges', true);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('totalPages', 6);
        _setAttribute('initialPage', 2);
        _setAttribute('showEdges', false);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('totalPages', 10);
        _setAttribute('initialPage', 1);
        _setAttribute('showEdges', true);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrPagination.',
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
    final totalPages = (_knob<int>('totalPages') ?? 12).clamp(1, 30);
    final initialPage = (_knob<int>('initialPage') ?? 1).clamp(1, totalPages);
    final showEdges = _knob<bool>('showEdges') ?? true;

    return StorybookPreviewScaffold<
      DocumentationStorybookContext<TrPagination>
    >(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = TrPagination(
          key: ValueKey<String>('$totalPages-$initialPage-$showEdges'),
          totalPages: totalPages,
          initialPage: initialPage,
          showEdges: showEdges,
          onPageChanged: (page) {
            _setAttribute('initialPage', page);
            onUpdateAttributes(attributes);
            setState(() {});
          },
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
