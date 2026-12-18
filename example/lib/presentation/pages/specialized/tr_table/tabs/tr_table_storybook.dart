import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../presentation/widgets/storybook_preview_support.dart';
import '../../../../../theme/storybook_theme_config.dart';

/// Aba **Storybook** do [TrTable].
final class TrTableStorybook extends ComponentStorybookTab<TrTable<Object>> {
  /// Cria uma [TrTableStorybook].
  const TrTableStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrTable<Object>>> get contexts => [
    DocumentationStorybookContext<TrTable<Object>>(
      id: 'operations',
      label: 'Pedidos',
      caption:
          'Fila de expedição com pedidos recentes, status em badge e total no '
          'rodapé.',
      contextBuilder: (context, component) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Text('Fila de expedição'),
          SizedBox(height: TrTheme.of(context).spacing.xs),
          component,
        ],
      ),
    ),
    DocumentationStorybookContext<TrTable<Object>>(
      id: 'catalog',
      label: 'Catálogo',
      caption:
          'Painel estreito de inventário: em 360px o modo cards assume o '
          'layout automaticamente.',
      contextBuilder: (context, component) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Text('Eletrônicos em estoque'),
          SizedBox(height: TrTheme.of(context).spacing.xs),
          component,
        ],
      ),
    ),
    DocumentationStorybookContext<TrTable<Object>>(
      id: 'finance',
      label: 'Financeiro',
      caption:
          'Consolidado de faturamento por canal com colunas numéricas '
          'alinhadas à direita e totais no rodapé.',
      contextBuilder: (context, component) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Text('Fechamento financeiro — março/2026'),
          SizedBox(height: TrTheme.of(context).spacing.xs),
          component,
        ],
      ),
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios =>
      const <DocumentationStorybookScenario>[
        DocumentationStorybookScenario(
          name: 'Pedidos recentes',
          description:
              'Modo scroll com caption, status em TrBadge, rodapé de total e '
              'linhas clicáveis.',
        ),
        DocumentationStorybookScenario(
          name: 'Painel estreito (cards)',
          description:
              'Catálogo em 360px: responsive cards com coluna Produto como '
              'título e campos rótulo/valor.',
        ),
        DocumentationStorybookScenario(
          name: 'Fechamento financeiro',
          description:
              'Relatório por canal com estilo de cabeçalho da marca e '
              'semanticLabel descritivo.',
        ),
        DocumentationStorybookScenario(
          name: 'Sem resultados',
          description:
              'rows vazio com emptyBuilder personalizado para o filtro de '
              'pedidos de hoje.',
        ),
        DocumentationStorybookScenario(
          name: 'Linhas clicáveis compactas',
          description:
              'Estilo compacto com cellPadding reduzido e onRowTap ativo '
              'para abrir o detalhe do pedido.',
        ),
      ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrTable<Object>> spec,
  ) {
    return const TrTableStorybookPage();
  }
}

/// Único construtor público do [TrTable].
const _trTableBuilders = <String>[''];

/// Simulação de conteúdo disponível para a tabela no Storybook.
enum TrTableDataState { populated, empty }

/// Presets realistas de sobrescrita de [TrTableStyle] derivados do [TrTheme].
enum TrTableStylePreset {
  /// Usa [TrTableStyle.inherit] (`style: null`).
  inherited,

  /// Cabeçalho com a cor de marca (`primaryContainer`).
  brandHeader,

  /// Células com padding vertical reduzido para listas densas.
  compact,

  /// Borda mais evidente e cantos arredondados.
  bordered,
}

/// Contextos reais de apresentação do [TrTable] no preview interativo.
enum TrTablePresentationContext {
  operations(
    label: 'Pedidos',
    caption:
        'Fila de expedição com pedidos recentes, status em TrBadge e total no '
        'rodapé.',
  ),
  catalog(
    label: 'Catálogo',
    caption:
        'Painel estreito de 360px em que o modo cards assume o layout '
        'automático.',
  ),
  finance(
    label: 'Financeiro',
    caption:
        'Relatório de faturamento por canal com colunas numéricas e totais.',
  ),
  standalone(
    label: 'Isolado',
    caption:
        'Inspeção focada da tabela sobre superfície neutra, sem composição ao '
        'redor.',
  );

  const TrTablePresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _TrTableQuickPreset {
  const _TrTableQuickPreset({
    required this.title,
    required this.context,
    required this.responsive,
    required this.compactBreakpoint,
    required this.caption,
    required this.showFooter,
    required this.clickableRows,
    required this.dataState,
    required this.stylePreset,
    required this.semanticsLabel,
  });

  final String title;
  final TrTablePresentationContext context;
  final TrTableResponsive responsive;
  final double compactBreakpoint;
  final String? caption;
  final bool showFooter;
  final bool clickableRows;
  final TrTableDataState dataState;
  final TrTableStylePreset stylePreset;
  final String? semanticsLabel;
}

const _quickPresets = <_TrTableQuickPreset>[
  _TrTableQuickPreset(
    title: 'Pedidos recentes',
    context: TrTablePresentationContext.operations,
    responsive: TrTableResponsive.scroll,
    compactBreakpoint: 600,
    caption: 'Pedidos recentes',
    showFooter: true,
    clickableRows: true,
    dataState: TrTableDataState.populated,
    stylePreset: TrTableStylePreset.inherited,
    semanticsLabel: null,
  ),
  _TrTableQuickPreset(
    title: 'Painel estreito (cards)',
    context: TrTablePresentationContext.catalog,
    responsive: TrTableResponsive.cards,
    compactBreakpoint: 600,
    caption: 'Catálogo — Eletrônicos',
    showFooter: false,
    clickableRows: false,
    dataState: TrTableDataState.populated,
    stylePreset: TrTableStylePreset.inherited,
    semanticsLabel: null,
  ),
  _TrTableQuickPreset(
    title: 'Fechamento financeiro',
    context: TrTablePresentationContext.finance,
    responsive: TrTableResponsive.scroll,
    compactBreakpoint: 560,
    caption: 'Faturamento por canal — março/2026',
    showFooter: true,
    clickableRows: false,
    dataState: TrTableDataState.populated,
    stylePreset: TrTableStylePreset.brandHeader,
    semanticsLabel: 'Faturamento consolidado por canal em março de 2026',
  ),
  _TrTableQuickPreset(
    title: 'Sem resultados',
    context: TrTablePresentationContext.operations,
    responsive: TrTableResponsive.cards,
    compactBreakpoint: 600,
    caption: 'Pedidos de hoje',
    showFooter: false,
    clickableRows: false,
    dataState: TrTableDataState.empty,
    stylePreset: TrTableStylePreset.inherited,
    semanticsLabel: null,
  ),
  _TrTableQuickPreset(
    title: 'Linhas clicáveis compactas',
    context: TrTablePresentationContext.operations,
    responsive: TrTableResponsive.scroll,
    compactBreakpoint: 600,
    caption: 'Pedidos recentes',
    showFooter: true,
    clickableRows: true,
    dataState: TrTableDataState.populated,
    stylePreset: TrTableStylePreset.compact,
    semanticsLabel: 'Pedidos recentes da filial São Paulo',
  ),
];

List<AttributeModel> _buildTrTableAttributes() {
  return <AttributeModel>[
    AttributeModel.enumType(
      name: 'responsive',
      description: 'Modo responsivo preferido da tabela.',
      selectedValue: TrTableResponsive.scroll,
      values: TrTableResponsive.values,
      builders: _trTableBuilders,
    ),
    AttributeModel.rangeDoubleInterval(
      name: 'compactBreakpoint',
      description:
          'Largura do container abaixo da qual o modo cards é forçado.',
      begin: 280,
      end: 1000,
      selectedValue: 600.0,
      builders: _trTableBuilders,
    ),
    AttributeModel.string(
      name: 'caption',
      description: 'Título visível e rótulo semântico padrão da tabela.',
      selectedValue: 'Pedidos recentes',
      canBeNull: true,
      builders: _trTableBuilders,
    ),
    AttributeModel(
      name: 'showFooter',
      type: 'bool',
      selectedValue: VariableOption(value: true),
      builders: _trTableBuilders,
    ),
    AttributeModel(
      name: 'clickableRows',
      type: 'bool',
      selectedValue: VariableOption(value: false),
      builders: _trTableBuilders,
    ),
    AttributeModel.enumType(
      name: 'dataState',
      description: 'Conteúdo dos registros: preenchido ou vazio.',
      selectedValue: TrTableDataState.populated,
      values: TrTableDataState.values,
      builders: _trTableBuilders,
    ),
    AttributeModel.enumType(
      name: 'stylePreset',
      description:
          'Sobrescrita opcional de TrTableStyle derivada dos tokens de '
          'TrTheme.',
      selectedValue: TrTableStylePreset.inherited,
      values: TrTableStylePreset.values,
      builders: _trTableBuilders,
    ),
    AttributeModel.string(
      name: 'semanticLabel',
      description: 'Rótulo acessível que sobrescreve caption (vazio/nulo = usa caption).',
      selectedValue: null,
      canBeNull: true,
      builders: _trTableBuilders,
    ),
  ];
}

/// Dados pré-processados em uma nova isolate para inicializar o Storybook do
/// [TrTable] sem bloquear a thread principal de interface.
@immutable
class TrTableStorybookPayload {
  /// Cria um [TrTableStorybookPayload].
  const TrTableStorybookPayload({
    required this.lightTheme,
    required this.darkTheme,
    required this.attributes,
  });

  /// Tema claro do [TrTheme] pré-construído fora da thread de UI.
  final ThemeData lightTheme;

  /// Tema escuro do [TrTheme] pré-construído fora da thread de UI.
  final ThemeData darkTheme;

  /// Atributos configuráveis do Storybook pré-montados.
  final List<AttributeModel> attributes;
}

/// Assinatura de carregador assíncrono do payload do Storybook.
typedef TrTableStorybookPayloadLoader =
    Future<TrTableStorybookPayload> Function();

({ThemeData lightTheme, ThemeData darkTheme})? _cachedThemes;
Future<({ThemeData lightTheme, ThemeData darkTheme})>? _inFlightThemesLoad;

/// Limpa o cache em memória do payload do Storybook (apenas para testes).
@visibleForTesting
void resetTrTableStorybookPayloadCache() {
  _cachedThemes = null;
  _inFlightThemesLoad = null;
}

({ThemeData lightTheme, ThemeData darkTheme}) _prepareTrTableThemes(void _) {
  return (lightTheme: TrTheme.light(), darkTheme: TrTheme.dark());
}

/// Carrega [TrTableStorybookPayload] em uma isolate separada via `compute`,
/// reutilizando temas em cache e gerando uma lista limpa de atributos.
@visibleForTesting
Future<TrTableStorybookPayload> loadTrTableStorybookPayload() async {
  final cached = _cachedThemes;
  if (cached != null) {
    return TrTableStorybookPayload(
      lightTheme: cached.lightTheme,
      darkTheme: cached.darkTheme,
      attributes: _buildTrTableAttributes(),
    );
  }

  final pending = _inFlightThemesLoad ??=
      compute<void, ({ThemeData lightTheme, ThemeData darkTheme})>(
        _prepareTrTableThemes,
        null,
      );

  try {
    final themes = await pending;
    _cachedThemes = themes;
    return TrTableStorybookPayload(
      lightTheme: themes.lightTheme,
      darkTheme: themes.darkTheme,
      attributes: _buildTrTableAttributes(),
    );
  } finally {
    if (identical(_inFlightThemesLoad, pending)) {
      _inFlightThemesLoad = null;
    }
  }
}

/// Aba Storybook interativa para o componente [TrTable].
class TrTableStorybookPage extends StatefulWidget {
  /// Cria uma [TrTableStorybookPage].
  const TrTableStorybookPage({
    super.key,
    @visibleForTesting this.payloadLoader,
  });

  /// Carregador opcional usado em testes para controlar o ciclo de loading.
  @visibleForTesting
  final TrTableStorybookPayloadLoader? payloadLoader;

  @override
  State<TrTableStorybookPage> createState() => _TrTableStorybookPageState();
}

class _TrTableStorybookPageState extends State<TrTableStorybookPage>
    with AutomaticKeepAliveClientMixin<TrTableStorybookPage> {
  TrTableStorybookPayload? _payload;
  Object? _error;
  bool _isLoading = true;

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

  Future<void> _waitForTransitionsIfNeeded() async {
    if (!mounted) return;

    final routeAnimation = ModalRoute.of(context)?.animation;
    if (routeAnimation != null &&
        routeAnimation.status == AnimationStatus.forward) {
      final completer = Completer<void>();
      void listener(AnimationStatus status) {
        if (status == AnimationStatus.completed ||
            status == AnimationStatus.dismissed) {
          routeAnimation.removeStatusListener(listener);
          if (!completer.isCompleted) {
            completer.complete();
          }
        }
      }

      routeAnimation.addStatusListener(listener);
      await completer.future;
    }

    if (!mounted) return;

    if (SchedulerBinding.instance.schedulerPhase != SchedulerPhase.idle) {
      await SchedulerBinding.instance.endOfFrame;
    }
  }

  Future<void> _loadPayload() async {
    if (!_isLoading || _error != null) {
      setState(() {
        _isLoading = true;
        _error = null;
      });
    }

    try {
      final loader = widget.payloadLoader ?? loadTrTableStorybookPayload;
      final payload = await loader();
      if (!mounted) return;
      await _waitForTransitionsIfNeeded();
      if (!mounted) return;
      setState(() {
        _payload = payload;
        _isLoading = false;
        _error = null;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    final Widget child;
    if (_isLoading) {
      child = const _TrTableStorybookLoadingView(
        key: ValueKey<String>('tr-table-storybook-loading'),
      );
    } else if (_error != null || _payload == null) {
      child = _TrTableStorybookErrorView(
        key: const ValueKey<String>('tr-table-storybook-error'),
        onRetry: _loadPayload,
      );
    } else {
      child = RepaintBoundary(
        key: const ValueKey<String>('tr-table-storybook-content'),
        child: _TrTableStorybookContent(payload: _payload!),
      );
    }

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 180),
      switchInCurve: Curves.easeOut,
      switchOutCurve: Curves.easeIn,
      child: child,
    );
  }
}

class _TrTableStorybookLoadingView extends StatelessWidget {
  const _TrTableStorybookLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return ColoredBox(
      color: ds.colors.background,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const TrProgress.circular(
              size: 36,
              semanticsLabel: 'Carregando Storybook do TrTable',
            ),
            SizedBox(height: ds.spacing.md),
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

class _TrTableStorybookErrorView extends StatelessWidget {
  const _TrTableStorybookErrorView({super.key, required this.onRetry});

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

class _TrTableStorybookContent extends StatefulWidget {
  const _TrTableStorybookContent({required this.payload});

  final TrTableStorybookPayload payload;

  @override
  Storybook<_TrTableStorybookContent> createState() =>
      _TrTableStorybookContentState();
}

class _TrTableStorybookContentState extends Storybook<_TrTableStorybookContent>
    with TrStorybookThemeMixin<_TrTableStorybookContent> {
  ThemeData? _previewTheme;

  final ValueNotifier<TrTablePresentationContext> _presentationContext =
      ValueNotifier<TrTablePresentationContext>(
        TrTablePresentationContext.operations,
      );

  @override
  void initState() {
    super.initState();
    multipleThemeSettings = MultipleThemeSettings(
      selectableThemes: <ThemeSettings>[
        ThemeSettings(
          title: 'Trama UI (claro / escuro)',
          light: trStorybookFmTheme(widget.payload.lightTheme),
          dark: trStorybookFmTheme(widget.payload.darkTheme),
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
  String get title => 'TrTable';

  @override
  String get description =>
      'Tabela de exibição simples e responsiva. Alterne modo responsivo, '
      'breakpoint, caption, rodapé, linhas clicáveis, estilo e contextos '
      'reais de operação, catálogo e financeiro.';

  @override
  String get nameObjectInDisplay => 'TrTable';

  @override
  OnBuildExtraAttributesConfigCustom? get extraAttributesConfigCustom =>
      _buildExtraConfig;

  @override
  void onUpdateTheme(MultipleThemeSettings multipleThemeSettings) {
    setState(() {
      _previewTheme = null;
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

  void _applyQuickPreset(_TrTableQuickPreset preset) {
    _setAttribute('responsive', preset.responsive);
    _setAttribute('compactBreakpoint', preset.compactBreakpoint);
    _setAttribute('caption', preset.caption);
    _setAttribute('showFooter', preset.showFooter);
    _setAttribute('clickableRows', preset.clickableRows);
    _setAttribute('dataState', preset.dataState);
    _setAttribute('stylePreset', preset.stylePreset);
    _setAttribute('semanticLabel', preset.semanticsLabel);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description:
          'Aplica combinações reais de modo responsivo, conteúdo, estilo, '
          'acessibilidade e contexto.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  String? get _effectiveCaption {
    final raw = _knob<String>('caption');
    if (raw == null || raw.trim().isEmpty) {
      return null;
    }
    return raw;
  }

  String? get _effectiveSemanticsLabel {
    final raw = _knob<String>('semanticLabel');
    if (raw == null || raw.trim().isEmpty) {
      return null;
    }
    return raw;
  }

  TrTableStyle? _resolveStyle(TrTheme ds) {
    final preset =
        _knob<TrTableStylePreset>('stylePreset') ??
        TrTableStylePreset.inherited;
    if (preset == TrTableStylePreset.inherited) {
      return null;
    }

    final base = TrTableStyle.inherit(ds);
    return switch (preset) {
      TrTableStylePreset.inherited => null,
      TrTableStylePreset.brandHeader => base.copyWith(
        headerBackgroundColor: ds.colors.primaryContainer,
        headerTextStyle: ds.typography.labelMedium.copyWith(
          fontWeight: FontWeight.bold,
          color: ds.colors.onPrimaryContainer,
        ),
        zebraColor: ds.colors.primaryContainer.withValues(alpha: 0.25),
      ),
      TrTableStylePreset.compact => base.copyWith(
        cellPadding: EdgeInsets.symmetric(
          horizontal: ds.spacing.sm,
          vertical: ds.spacing.xs,
        ),
        cardsSpacing: ds.spacing.xs,
      ),
      TrTableStylePreset.bordered => base.copyWith(
        borderColor: ds.colors.outlineVariant,
        borderRadius: ds.borderRadius.md,
        cellPadding: EdgeInsets.symmetric(
          horizontal: ds.spacing.md,
          vertical: ds.spacing.xs,
        ),
      ),
    };
  }

  Widget _statusBadge(String status) {
    return switch (status) {
      'Entregue' => TrBadge.secondary(child: Text(status)),
      'Enviado' => TrBadge(child: Text(status)),
      'Em separação' => TrBadge.outline(child: Text(status)),
      _ => TrBadge.destructive(child: Text(status)),
    };
  }

  Widget _buildTable(
    BuildContext context,
    TrTablePresentationContext scenario,
  ) {
    final ds = TrTheme.of(context);
    final dataState =
        _knob<TrTableDataState>('dataState') ?? TrTableDataState.populated;
    final isEmpty = dataState == TrTableDataState.empty;
    final responsive =
        _knob<TrTableResponsive>('responsive') ?? TrTableResponsive.scroll;
    final breakpoint = _knob<num>('compactBreakpoint')?.toDouble() ?? 600.0;
    final showFooter = _knob<bool>('showFooter') ?? true;
    final clickable = _knob<bool>('clickableRows') ?? false;

    final List<TrTableColumn<Map<String, String>>> columns;
    final List<Map<String, String>> rows;
    final List<Widget> footer;
    var wrapWidth = double.infinity;

    switch (scenario) {
      case TrTablePresentationContext.operations:
      case TrTablePresentationContext.standalone:
        columns = <TrTableColumn<Map<String, String>>>[
          TrTableColumn(
            label: 'Pedido',
            flex: 2,
            minWidth: 140,
            primary: true,
            semanticLabel: 'Número do pedido',
            cellBuilder: (context, row) => Text(
              row['id'] ?? '',
              style: TrTheme.of(context).typography.bodyMedium
                  .copyWith(fontWeight: FontWeight.w600),
            ),
          ),
          TrTableColumn(
            label: 'Cliente',
            flex: 2,
            minWidth: 120,
            cellBuilder: (context, row) => Text(row['cliente'] ?? ''),
          ),
          TrTableColumn(
            label: 'Status',
            width: 150,
            cellBuilder: (context, row) => _statusBadge(row['status'] ?? ''),
          ),
          TrTableColumn(
            label: 'Valor',
            width: 110,
            alignment: TrTableColumnAlignment.end,
            cellBuilder: (context, row) => Text(row['valor'] ?? ''),
          ),
        ];
        rows = isEmpty
            ? const <Map<String, String>>[]
            : const <Map<String, String>>[
                {
                  'id': 'PED-2026-1041',
                  'cliente': 'João Silva',
                  'status': 'Entregue',
                  'valor': 'R\$ 1.250,00',
                },
                {
                  'id': 'PED-2026-1042',
                  'cliente': 'Maria Santos',
                  'status': 'Em separação',
                  'valor': 'R\$ 890,00',
                },
                {
                  'id': 'PED-2026-1043',
                  'cliente': 'Pedro Oliveira',
                  'status': 'Aguardando pagamento',
                  'valor': 'R\$ 2.100,00',
                },
                {
                  'id': 'PED-2026-1044',
                  'cliente': 'Ana Costa',
                  'status': 'Enviado',
                  'valor': 'R\$ 560,00',
                },
              ];
        footer = const <Widget>[
          Text('Total'),
          SizedBox.shrink(),
          SizedBox.shrink(),
          Text('R\$ 4.800,00'),
        ];
      case TrTablePresentationContext.catalog:
        columns = <TrTableColumn<Map<String, String>>>[
          TrTableColumn(
            label: 'Produto',
            flex: 2,
            minWidth: 150,
            primary: true,
            cellBuilder: (context, row) {
              final theme = TrTheme.of(context);
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text(
                    row['produto'] ?? '',
                    overflow: TextOverflow.ellipsis,
                    style: theme.typography.bodyMedium.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    row['sku'] ?? '',
                    overflow: TextOverflow.ellipsis,
                    style: theme.typography.labelSmall.copyWith(
                      color: theme.colors.onSurfaceVariant,
                    ),
                  ),
                ],
              );
            },
          ),
          TrTableColumn(
            label: 'Categoria',
            width: 120,
            cellBuilder: (context, row) => Text(row['categoria'] ?? ''),
          ),
          TrTableColumn(
            label: 'Estoque',
            width: 90,
            alignment: TrTableColumnAlignment.end,
            semanticLabel: 'Quantidade em estoque',
            cellBuilder: (context, row) => Text('${row['estoque'] ?? '0'} un.'),
          ),
          TrTableColumn(
            label: 'Preço',
            width: 110,
            alignment: TrTableColumnAlignment.end,
            cellBuilder: (context, row) => Text(row['preco'] ?? ''),
          ),
        ];
        rows = isEmpty
            ? const <Map<String, String>>[]
            : const <Map<String, String>>[
                {
                  'sku': 'NB-15-PRO',
                  'produto': 'Notebook Pro 15"',
                  'categoria': 'Notebooks',
                  'estoque': '24',
                  'preco': 'R\$ 6.499,00',
                },
                {
                  'sku': 'MS-SEM-FIO',
                  'produto': 'Mouse sem fio',
                  'categoria': 'Acessórios',
                  'estoque': '142',
                  'preco': 'R\$ 129,90',
                },
                {
                  'sku': 'TEC-MEC-75',
                  'produto': 'Teclado mecânico 75%',
                  'categoria': 'Periféricos',
                  'estoque': '38',
                  'preco': 'R\$ 489,00',
                },
              ];
        footer = const <Widget>[
          Text('3 itens'),
          SizedBox.shrink(),
          SizedBox.shrink(),
          SizedBox.shrink(),
        ];
        wrapWidth = 360;
      case TrTablePresentationContext.finance:
        columns = <TrTableColumn<Map<String, String>>>[
          TrTableColumn(
            label: 'Canal',
            flex: 2,
            minWidth: 160,
            primary: true,
            cellBuilder: (context, row) => Text(row['canal'] ?? ''),
          ),
          TrTableColumn(
            label: 'Pedidos',
            width: 90,
            alignment: TrTableColumnAlignment.end,
            cellBuilder: (context, row) => Text(row['pedidos'] ?? '0'),
          ),
          TrTableColumn(
            label: 'Receita',
            width: 120,
            alignment: TrTableColumnAlignment.end,
            cellBuilder: (context, row) => Text(row['receita'] ?? ''),
          ),
          TrTableColumn(
            label: 'Ticket médio',
            width: 110,
            alignment: TrTableColumnAlignment.end,
            cellBuilder: (context, row) => Text(row['ticket'] ?? ''),
          ),
        ];
        rows = isEmpty
            ? const <Map<String, String>>[]
            : const <Map<String, String>>[
                {
                  'canal': 'E-commerce próprio',
                  'pedidos': '680',
                  'receita': 'R\$ 72.400,00',
                  'ticket': 'R\$ 106,47',
                },
                {
                  'canal': 'Marketplace',
                  'pedidos': '420',
                  'receita': 'R\$ 38.500,00',
                  'ticket': 'R\$ 91,67',
                },
                {
                  'canal': 'Loja física',
                  'pedidos': '150',
                  'receita': 'R\$ 17.550,00',
                  'ticket': 'R\$ 117,00',
                },
              ];
        footer = const <Widget>[
          Text('TOTAL'),
          Text('1.250'),
          Text('R\$ 128.450,00'),
          Text('R\$ 102,76'),
        ];
    }

    final table = TrTable<Map<String, String>>(
      caption: _effectiveCaption,
      semanticLabel: _effectiveSemanticsLabel,
      responsive: responsive,
      compactBreakpoint: breakpoint,
      columns: columns,
      rows: rows,
      footer: showFooter ? footer : null,
      style: _resolveStyle(ds),
      emptyBuilder: isEmpty
          ? (context, theme) => Padding(
              padding: EdgeInsets.all(theme.spacing.xl),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Icon(
                    Icons.search_off,
                    size: 48,
                    color: theme.colors.onSurfaceVariant,
                  ),
                  SizedBox(height: theme.spacing.sm),
                  Text(
                    switch (scenario) {
                      TrTablePresentationContext.catalog =>
                        'Nenhum produto encontrado',
                      TrTablePresentationContext.finance =>
                        'Nenhum canal no período',
                      _ => 'Nenhum pedido encontrado',
                    },
                    style: theme.typography.titleSmall.copyWith(
                      color: theme.colors.onSurfaceVariant,
                    ),
                  ),
                  SizedBox(height: theme.spacing.xs),
                  Text(
                    'Ajuste os filtros ou amplie o período de consulta.',
                    textAlign: TextAlign.center,
                    style: theme.typography.bodySmall.copyWith(
                      color: theme.colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            )
          : null,
      onRowTap: clickable
          ? (row) {
              final label = row['id'] ?? row['produto'] ?? row['canal'] ?? '';
              ScaffoldMessenger.maybeOf(context)?.showSnackBar(
                SnackBar(content: Text('Linha selecionada: $label')),
              );
            }
          : null,
    );

    if (wrapWidth.isFinite) {
      return Align(
        alignment: Alignment.centerLeft,
        child: SizedBox(width: wrapWidth, child: table),
      );
    }
    return table;
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    final effectiveTheme = _previewTheme ?? Theme.of(context);

    return Theme(
      data: effectiveTheme,
      child: Builder(
        builder: (previewContext) {
          return StorybookPreviewScaffold<TrTablePresentationContext>(
            previewTheme: effectiveTheme,
            presentationContext: _presentationContext,
            contexts: TrTablePresentationContext.values,
            labelOf: (context) => context.label,
            captionOf: (context) => context.caption,
            maxWidth: 760,
            builder: (context, scenario) =>
                StorybookSurfaceCard(child: _buildTable(context, scenario)),
          );
        },
      ),
    );
  }
}
