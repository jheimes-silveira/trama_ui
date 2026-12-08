import 'dart:async';

import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';

/// Presets de ícone contextual para o preview do [TrEmptyState].
enum EmptyStateIconPreset {
  /// Ícone de documento para listas vazias de arquivos.
  fileText(TrIcons.fileText),

  /// Ícone de cliente para cadastros vazios.
  account(TrIcons.account),

  /// Ícone de busca para resultados não encontrados.
  search(TrIcons.search),

  /// Ícone de gráfico para relatórios sem dados.
  chartBar(TrIcons.chartBar),

  /// Ícone de pacote para catálogos vazios.
  parcel(TrIcons.parcel);

  const EmptyStateIconPreset(this.icon);

  /// Ícone embutido no preset.
  final TrIconData icon;
}

/// Contextos reais de apresentação do [TrEmptyState] no preview interativo.
enum EmptyStatePresentationContext {
  dashboard(
    label: 'Dashboard',
    caption:
        'Primeiro acesso ao painel: nenhum dado foi gerado ainda.',
  ),
  clientList(
    label: 'Busca',
    caption: 'Filtro aplicado não retornou nenhum cliente cadastrado.',
  ),
  catalog(
    label: 'Catálogo',
    caption: 'Loja recém-criada sem produtos; CTA direto para cadastro.',
  ),
  reports(
    label: 'Relatórios',
    caption: 'Período selecionado sem movimentações para exibir.',
  ),
  standalone(
    label: 'Isolado',
    caption:
        'Visualização focada do estado vazio sobre superfície neutra.',
  );

  const EmptyStatePresentationContext({
    required this.label,
    required this.caption,
  });

  /// Rótulo exibido no seletor de cenários.
  final String label;

  /// Legenda descritiva do cenário.
  final String caption;
}

class _EmptyStateQuickPreset {
  const _EmptyStateQuickPreset({
    required this.title,
    required this.iconPreset,
    required this.titleText,
    required this.descriptionText,
    required this.iconSize,
    required this.context,
  });

  final String title;
  final EmptyStateIconPreset iconPreset;
  final String titleText;
  final String descriptionText;
  final double iconSize;
  final EmptyStatePresentationContext context;
}

const _quickPresets = <_EmptyStateQuickPreset>[
  _EmptyStateQuickPreset(
    title: 'Documentos vazios',
    iconPreset: EmptyStateIconPreset.fileText,
    titleText: 'Nenhum documento encontrado',
    descriptionText: 'Adicione seu primeiro documento para começar.',
    iconSize: 120,
    context: EmptyStatePresentationContext.dashboard,
  ),
  _EmptyStateQuickPreset(
    title: 'Busca sem resultado',
    iconPreset: EmptyStateIconPreset.search,
    titleText: 'Nenhum cliente encontrado',
    descriptionText: 'Tente ajustar os filtros ou limpe a busca.',
    iconSize: 120,
    context: EmptyStatePresentationContext.clientList,
  ),
  _EmptyStateQuickPreset(
    title: 'Catálogo vazio',
    iconPreset: EmptyStateIconPreset.parcel,
    titleText: 'Sem produtos no catálogo',
    descriptionText: 'Adicione produtos para começar a vender online.',
    iconSize: 160,
    context: EmptyStatePresentationContext.catalog,
  ),
  _EmptyStateQuickPreset(
    title: 'Relatório vazio',
    iconPreset: EmptyStateIconPreset.chartBar,
    titleText: 'Nenhum dado no período',
    descriptionText:
        'Selecione outro intervalo ou aguarde novas movimentações.',
    iconSize: 96,
    context: EmptyStatePresentationContext.reports,
  ),
];

List<AttributeModel> _buildEmptyStateAttributes() {
  return <AttributeModel>[
    AttributeModel.enumType(
      name: 'iconPreset',
      description: 'Ícone ilustrativo exibido no container circular.',
      selectedValue: EmptyStateIconPreset.fileText,
      values: EmptyStateIconPreset.values,
    ),
    AttributeModel.string(
      name: 'title',
      description: 'Título principal do estado vazio.',
      selectedValue: 'Nenhum documento encontrado',
      canBeNull: true,
    ),
    AttributeModel.string(
      name: 'description',
      description: 'Descrição orientativa abaixo do título.',
      selectedValue: 'Adicione seu primeiro documento para começar.',
      canBeNull: true,
    ),
    AttributeModel.rangeDoubleInterval(
      name: 'iconSize',
      description: 'Tamanho do ícone em pixels lógicos.',
      begin: 48,
      end: 240,
      canBeNull: true,
      selectedValue: 120.0,
    ),
  ];
}

/// Dados pré-processados para inicializar o Storybook do [TrEmptyState].
@immutable
class EmptyStateStorybookPayload {
  /// Cria um [EmptyStateStorybookPayload].
  const EmptyStateStorybookPayload({
    required this.lightTheme,
    required this.darkTheme,
    required this.attributes,
  });

  /// Tema claro pré-construído.
  final ThemeData lightTheme;

  /// Tema escuro pré-construído.
  final ThemeData darkTheme;

  /// Atributos configuráveis do Storybook.
  final List<AttributeModel> attributes;
}

/// Assinatura de carregador assíncrono do payload do Storybook.
typedef EmptyStateStorybookPayloadLoader =
    Future<EmptyStateStorybookPayload> Function();

/// Carrega o payload do Storybook do [TrEmptyState].
@visibleForTesting
Future<EmptyStateStorybookPayload> loadEmptyStateStorybookPayload() async {
  return EmptyStateStorybookPayload(
    lightTheme: TrTheme.light(),
    darkTheme: TrTheme.dark(),
    attributes: _buildEmptyStateAttributes(),
  );
}

/// Aba Storybook interativa para o componente [TrEmptyState].
class EmptyStateStorybookPage extends StatefulWidget {
  /// Cria uma [EmptyStateStorybookPage].
  const EmptyStateStorybookPage({
    super.key,
    @visibleForTesting this.payloadLoader,
  });

  /// Carregador opcional usado em testes para controlar o carregamento.
  @visibleForTesting
  final EmptyStateStorybookPayloadLoader? payloadLoader;

  @override
  State<EmptyStateStorybookPage> createState() =>
      _EmptyStateStorybookPageState();
}

class _EmptyStateStorybookPageState extends State<EmptyStateStorybookPage>
    with AutomaticKeepAliveClientMixin<EmptyStateStorybookPage> {
  EmptyStateStorybookPayload? _payload;
  Object? _error;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      unawaited(_loadPayload());
    });
  }

  Future<void> _loadPayload() async {
    setState(() {
      _error = null;
    });

    try {
      final loader = widget.payloadLoader ?? loadEmptyStateStorybookPayload;
      final loaded = await loader();
      if (!mounted) return;
      setState(() {
        _payload = loaded;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    if (_payload == null && _error == null) {
      return const _EmptyStateStorybookLoadingView();
    }

    if (_error != null) {
      return _EmptyStateStorybookErrorView(
        onRetry: () => unawaited(_loadPayload()),
      );
    }

    return RepaintBoundary(
      key: const ValueKey<String>('empty-state-storybook-content'),
      child: _EmptyStateStorybookContent(payload: _payload!),
    );
  }
}

class _EmptyStateStorybookLoadingView extends StatelessWidget {
  const _EmptyStateStorybookLoadingView();

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return ColoredBox(
      color: ds.colors.background,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              'Carregando Storybook...',
              style: ds.typography.bodyMedium.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyStateStorybookErrorView extends StatelessWidget {
  const _EmptyStateStorybookErrorView({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return ColoredBox(
      color: ds.colors.background,
      child: Center(
        child: Padding(
          padding: EdgeInsets.all(ds.spacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                'Não foi possível carregar o Storybook.',
                style: ds.typography.bodyMedium.copyWith(
                  color: ds.colors.onSurface,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: ds.spacing.md),
              ElevatedButton(
                onPressed: onRetry,
                child: const Text('Tentar novamente'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyStateStorybookContent extends StatefulWidget {
  const _EmptyStateStorybookContent({required this.payload});

  final EmptyStateStorybookPayload payload;

  @override
  Storybook<_EmptyStateStorybookContent> createState() =>
      _EmptyStateStorybookContentState();
}

class _EmptyStateStorybookContentState
    extends Storybook<_EmptyStateStorybookContent>
    with TrStorybookThemeMixin<_EmptyStateStorybookContent> {
  ThemeData? _previewTheme;

  final ValueNotifier<EmptyStatePresentationContext> _presentationContext =
      ValueNotifier<EmptyStatePresentationContext>(
    EmptyStatePresentationContext.dashboard,
  );

  @override
  void initState() {
    super.initState();
    multipleThemeSettings = MultipleThemeSettings(
      selectableThemes: <ThemeSettings>[
        ThemeSettings(
          title: 'Trama UI (claro / escuro)',
          light: widget.payload.lightTheme,
          dark: widget.payload.darkTheme,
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
  late final List<AttributeModel> attributes = widget.payload.attributes;

  @override
  String get title => 'TrEmptyState';

  @override
  String get description =>
      'Estado vazio padronizado com ícone circular, título e descrição. '
      'Alterne ícone contextual, textos e tamanho para inspecionar o '
      'componente em cenários reais.';

  @override
  String get nameObjectInDisplay => 'TrEmptyState';

  @override
  OnBuildExtraAttributesConfigCustom? get extraAttributesConfigCustom =>
      _buildExtraConfig;

  @override
  void onUpdateTheme(MultipleThemeSettings multipleThemeSettings) {
    setState(() {
      _previewTheme = multipleThemeSettings.selectedThemes.currentTheme();
    });
  }

  void _setAttribute(String name, dynamic value) {
    final attr = attributes.firstWhere((item) => item.name == name);
    if (value == null) {
      attr.selectedValue = VariableOption(value: null);
    } else if (value is Enum) {
      attr.selectedValue = VariableOption(
        value: value,
        textInDisplay: '$value',
        textInSelectedOptions: value.name,
      );
    } else {
      attr.selectedValue = VariableOption(value: value);
    }
  }

  void _applyQuickPreset(_EmptyStateQuickPreset preset) {
    _setAttribute('iconPreset', preset.iconPreset);
    _setAttribute('title', preset.titleText);
    _setAttribute('description', preset.descriptionText);
    _setAttribute('iconSize', preset.iconSize);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    final ds = TrTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          'Cenários prontos',
          style: ds.typography.titleSmall.copyWith(
            color: ds.colors.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: ds.spacing.xxs),
        Text(
          'Aplica combinações reais de ícone, textos e contexto.',
          style: ds.typography.bodySmall.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
        SizedBox(height: ds.spacing.xs),
        Wrap(
          spacing: ds.spacing.xs,
          runSpacing: ds.spacing.xs,
          children: <Widget>[
            for (final preset in _quickPresets)
              _StoryOptionChip(
                label: preset.title,
                selected: false,
                onTap: () => _applyQuickPreset(preset),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildContextSelector(
    TrTheme ds,
    EmptyStatePresentationContext activeContext,
  ) {
    return Wrap(
      spacing: ds.spacing.xs,
      runSpacing: ds.spacing.xs,
      children: <Widget>[
        for (final scenario in EmptyStatePresentationContext.values)
          GestureDetector(
            onTap: () => _presentationContext.value = scenario,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              padding: EdgeInsets.symmetric(
                horizontal: ds.spacing.sm,
                vertical: ds.spacing.xxs + 2,
              ),
              decoration: BoxDecoration(
                color: activeContext == scenario
                    ? ds.colors.primaryContainer
                    : ds.colors.surface,
                borderRadius: ds.borderRadius.sm,
                border: Border.all(
                  color: activeContext == scenario
                      ? ds.colors.primary
                      : ds.colors.outlineVariant,
                ),
              ),
              child: Text(
                scenario.label,
                style: ds.typography.labelSmall.copyWith(
                  color: activeContext == scenario
                      ? ds.colors.onPrimaryContainer
                      : ds.colors.onSurfaceVariant,
                  fontWeight: activeContext == scenario
                      ? FontWeight.w600
                      : FontWeight.w500,
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildStagePreview(
    TrTheme ds,
    EmptyStatePresentationContext scenario,
    Widget emptyStateWidget,
  ) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: ds.colors.surface,
        borderRadius: ds.borderRadius.md,
        border: Border.all(color: ds.colors.outlineVariant),
      ),
      child: emptyStateWidget,
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    final effectiveTheme = _previewTheme ?? Theme.of(context);

    return Theme(
      data: effectiveTheme,
      child: Builder(
        builder: (previewContext) {
          final ds = TrTheme.of(previewContext);

          final iconPreset = _knob<EmptyStateIconPreset>('iconPreset') ??
              EmptyStateIconPreset.fileText;
          final title =
              _knob<String>('title') ?? 'Nenhum documento encontrado';
          final description =
              _knob<String>('description') ??
              'Adicione seu primeiro documento para começar.';
          final iconSize = _knob<double>('iconSize') ?? 120;

          final emptyStateWidget = TrEmptyState(
            icon: iconPreset.icon,
            title: title,
            description: description,
            iconSize: iconSize,
          );

          return Scaffold(
            backgroundColor: ds.colors.background,
            body: ValueListenableBuilder<EmptyStatePresentationContext>(
              valueListenable: _presentationContext,
              builder: (context, scenario, _) {
                return Center(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(ds.spacing.md),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 440),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          _buildContextSelector(ds, scenario),
                          SizedBox(height: ds.spacing.sm),
                          _buildStagePreview(ds, scenario, emptyStateWidget),
                          SizedBox(height: ds.spacing.xs),
                          Text(
                            scenario.caption,
                            style: ds.typography.bodySmall.copyWith(
                              color: ds.colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class _StoryOptionChip extends StatelessWidget {
  const _StoryOptionChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = StorybookThemeScope.of(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: selected
              ? theme.chipSelectedBackgroundColor
              : theme.chipUnselectedBackgroundColor,
          borderRadius: theme.chipBorderRadius,
          border: Border.all(
            color: theme.chipBorderColor,
            width: theme.chipBorderWidth,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected
                ? theme.chipSelectedTextColor
                : theme.chipUnselectedTextColor,
            fontSize: 12,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
