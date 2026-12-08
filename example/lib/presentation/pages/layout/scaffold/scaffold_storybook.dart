import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';

/// Construtor padrão disponível em [TrScaffold].
const _scaffoldBuildersAll = <String>[''];

/// Presets realistas de sobrescrita de [TrScaffoldStyle] derivados do [TrTheme].
enum ScaffoldStylePreset {
  /// Usa [TrScaffoldStyle.inherit] (sem sobrescrita, `style: null`).
  inherited,

  /// Superfície suavizada com destaque sutil para a sidebar.
  tintedSurface,

  /// Preenchimento amplo (`spacing.lg`) quando `childPad` está ativo.
  spaciousPadding,

  /// Cabeçalho e rodapé com fundo elevado e borda delimitada.
  accentedChrome,
}

/// Opções para o slot [TrScaffold.fixedBottomBar] usando [TrFixedBottomBar].
enum ScaffoldBottomBarOption {
  /// Sem barra inferior fixa (`fixedBottomBar: null`).
  none,

  /// Ações em linha (`TrFixedBottomBarStyle.row`).
  rowActions,

  /// Ações empilhadas com legenda informativa (`TrFixedBottomBarStyle.column`).
  columnActions,

  /// Ação positiva em estado de carregamento (`isLoadingPositive: true`).
  loadingAction,
}

/// Contextos reais de apresentação do [TrScaffold] no preview interativo.
enum ScaffoldPresentationContext {
  dashboardShell(
    label: 'Painel administrativo',
    caption:
        'Combina cabeçalho, navegação lateral opcional e cartões operacionais em um shell de página.',
  ),
  checkoutFlow(
    label: 'Fluxo de checkout',
    caption:
        'Organiza revisão de pedido e confirmação com TrFixedBottomBar ancorada na base.',
  ),
  formEditor(
    label: 'Editor de cadastro',
    caption:
        'Estrutura campos de formulário com padding consistente e ações de salvamento.',
  ),
  standalone(
    label: 'Isolado',
    caption:
        'Visualização esquemática dos slots ativos (header, sidebar, body, footer e barra inferior).',
  );

  const ScaffoldPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _ScaffoldQuickPreset {
  const _ScaffoldQuickPreset({
    required this.title,
    required this.childPad,
    required this.showHeader,
    required this.showSidebar,
    required this.showFooter,
    required this.fixedBottomBarStyle,
    required this.showFab,
    required this.stylePreset,
    required this.headerTitle,
    required this.context,
  });

  final String title;
  final bool childPad;
  final bool showHeader;
  final bool showSidebar;
  final bool showFooter;
  final ScaffoldBottomBarOption fixedBottomBarStyle;
  final bool showFab;
  final ScaffoldStylePreset stylePreset;
  final String headerTitle;
  final ScaffoldPresentationContext context;
}

const _quickPresets = <_ScaffoldQuickPreset>[
  _ScaffoldQuickPreset(
    title: 'Dashboard completo',
    childPad: true,
    showHeader: true,
    showSidebar: true,
    showFooter: true,
    fixedBottomBarStyle: ScaffoldBottomBarOption.none,
    showFab: false,
    stylePreset: ScaffoldStylePreset.accentedChrome,
    headerTitle: 'Painel de pedidos',
    context: ScaffoldPresentationContext.dashboardShell,
  ),
  _ScaffoldQuickPreset(
    title: 'Checkout (linha)',
    childPad: true,
    showHeader: true,
    showSidebar: false,
    showFooter: false,
    fixedBottomBarStyle: ScaffoldBottomBarOption.rowActions,
    showFab: false,
    stylePreset: ScaffoldStylePreset.inherited,
    headerTitle: 'Finalizar assinatura',
    context: ScaffoldPresentationContext.checkoutFlow,
  ),
  _ScaffoldQuickPreset(
    title: 'Confirmação (coluna)',
    childPad: true,
    showHeader: true,
    showSidebar: false,
    showFooter: false,
    fixedBottomBarStyle: ScaffoldBottomBarOption.columnActions,
    showFab: false,
    stylePreset: ScaffoldStylePreset.tintedSurface,
    headerTitle: 'Revisar envio',
    context: ScaffoldPresentationContext.checkoutFlow,
  ),
  _ScaffoldQuickPreset(
    title: 'Salvando formulário',
    childPad: true,
    showHeader: true,
    showSidebar: false,
    showFooter: false,
    fixedBottomBarStyle: ScaffoldBottomBarOption.loadingAction,
    showFab: false,
    stylePreset: ScaffoldStylePreset.spaciousPadding,
    headerTitle: 'Novo cliente',
    context: ScaffoldPresentationContext.formEditor,
  ),
  _ScaffoldQuickPreset(
    title: 'Lista com FAB',
    childPad: true,
    showHeader: true,
    showSidebar: false,
    showFooter: true,
    fixedBottomBarStyle: ScaffoldBottomBarOption.none,
    showFab: true,
    stylePreset: ScaffoldStylePreset.inherited,
    headerTitle: 'Projetos ativos',
    context: ScaffoldPresentationContext.dashboardShell,
  ),
  _ScaffoldQuickPreset(
    title: 'Esqueleto isolado',
    childPad: true,
    showHeader: true,
    showSidebar: true,
    showFooter: true,
    fixedBottomBarStyle: ScaffoldBottomBarOption.rowActions,
    showFab: false,
    stylePreset: ScaffoldStylePreset.accentedChrome,
    headerTitle: 'Estrutura TrScaffold',
    context: ScaffoldPresentationContext.standalone,
  ),
];

/// Constrói a lista de atributos editáveis do Storybook do [TrScaffold].
List<AttributeModel> _buildScaffoldAttributes() {
  return [
    AttributeModel(
      name: 'childPad',
      type: 'bool',
      description:
          'Aplica TrScaffoldStyle.childPadding ao redor do conteúdo principal.',
      selectedValue: VariableOption(value: true),
      builders: _scaffoldBuildersAll,
    ),
    AttributeModel(
      name: 'showHeader',
      type: 'bool',
      description: 'Exibe o slot opcional header acima do conteúdo principal.',
      selectedValue: VariableOption(value: true),
      builders: _scaffoldBuildersAll,
    ),
    AttributeModel(
      name: 'showSidebar',
      type: 'bool',
      description:
          'Exibe o slot opcional sidebar persistente à esquerda do conteúdo.',
      selectedValue: VariableOption(value: false),
      builders: _scaffoldBuildersAll,
    ),
    AttributeModel(
      name: 'showFooter',
      type: 'bool',
      description: 'Exibe o slot estrutural opcional footer abaixo do conteúdo.',
      selectedValue: VariableOption(value: false),
      builders: _scaffoldBuildersAll,
    ),
    AttributeModel.enumType(
      name: 'fixedBottomBarStyle',
      description:
          'Configuração opcional de TrFixedBottomBar ancorada na base.',
      selectedValue: ScaffoldBottomBarOption.none,
      values: ScaffoldBottomBarOption.values,
      builders: _scaffoldBuildersAll,
    ),
    AttributeModel(
      name: 'showFab',
      type: 'bool',
      description: 'Exibe um FloatingActionButton no slot floatingActionButton.',
      selectedValue: VariableOption(value: false),
      builders: _scaffoldBuildersAll,
    ),
    AttributeModel.enumType(
      name: 'stylePreset',
      description:
          'Sobrescrita opcional de TrScaffoldStyle derivada dos tokens de TrTheme.',
      selectedValue: ScaffoldStylePreset.inherited,
      values: ScaffoldStylePreset.values,
      builders: _scaffoldBuildersAll,
    ),
    AttributeModel.string(
      name: 'headerTitle',
      description: 'Título renderizado no slot header quando ativo.',
      selectedValue: 'Painel de pedidos',
      canBeNull: false,
      builders: _scaffoldBuildersAll,
    ),
  ];
}

/// Dados pré-processados em uma nova isolate para inicializar o Storybook
/// do [TrScaffold] sem bloquear a thread principal de interface.
@immutable
class ScaffoldStorybookPayload {
  /// Cria um [ScaffoldStorybookPayload].
  const ScaffoldStorybookPayload({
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
typedef ScaffoldStorybookPayloadLoader =
    Future<ScaffoldStorybookPayload> Function();

/// Cache em memória dos temas pré-construídos na isolate para evitar
/// recriação e transferência repetida de [ThemeData] entre isolates.
({ThemeData lightTheme, ThemeData darkTheme})? _cachedThemes;

/// Requisição em voo deduplicada para evitar spawn simultâneo de múltiplas
/// isolates quando a aba é aberta ou reconstruída rapidamente.
Future<({ThemeData lightTheme, ThemeData darkTheme})>? _inFlightThemesLoad;

/// Limpa o cache em memória do payload do Storybook (apenas para testes).
@visibleForTesting
void resetScaffoldStorybookPayloadCache() {
  _cachedThemes = null;
  _inFlightThemesLoad = null;
}

/// Executa o processamento pesado dos temas [TrTheme] em uma isolate separada.
({ThemeData lightTheme, ThemeData darkTheme}) _prepareScaffoldThemes(void _) {
  return (lightTheme: TrTheme.light(), darkTheme: TrTheme.dark());
}

/// Carrega [ScaffoldStorybookPayload] em uma isolate separada via [compute]
/// (compatível com VM/desktop/mobile e fallback seguro na Web), reutilizando
/// os temas já computados em cache e gerando uma lista limpa de atributos.
@visibleForTesting
Future<ScaffoldStorybookPayload> loadScaffoldStorybookPayload() async {
  final cached = _cachedThemes;
  if (cached != null) {
    return ScaffoldStorybookPayload(
      lightTheme: cached.lightTheme,
      darkTheme: cached.darkTheme,
      attributes: _buildScaffoldAttributes(),
    );
  }

  final pending = _inFlightThemesLoad ??= compute<
    void,
    ({ThemeData lightTheme, ThemeData darkTheme})
  >(_prepareScaffoldThemes, null);

  try {
    final themes = await pending;
    _cachedThemes = themes;
    return ScaffoldStorybookPayload(
      lightTheme: themes.lightTheme,
      darkTheme: themes.darkTheme,
      attributes: _buildScaffoldAttributes(),
    );
  } finally {
    if (identical(_inFlightThemesLoad, pending)) {
      _inFlightThemesLoad = null;
    }
  }
}

/// Aba Storybook interativa para o componente [TrScaffold].
///
/// Exibe imediatamente um indicador de carregamento enquanto prepara os temas
/// e atributos pesados em uma nova isolate via [compute], evitando travamentos
/// ao alternar para a aba. Usa [AutomaticKeepAliveClientMixin] para preservar
/// o estado carregado ao navegar entre abas.
class ScaffoldStorybookPage extends StatefulWidget {
  /// Cria uma [ScaffoldStorybookPage].
  const ScaffoldStorybookPage({
    super.key,
    @visibleForTesting this.payloadLoader,
  });

  /// Carregador opcional usado em testes para controlar o ciclo de loading.
  @visibleForTesting
  final ScaffoldStorybookPayloadLoader? payloadLoader;

  @override
  State<ScaffoldStorybookPage> createState() => _ScaffoldStorybookPageState();
}

class _ScaffoldStorybookPageState extends State<ScaffoldStorybookPage>
    with AutomaticKeepAliveClientMixin<ScaffoldStorybookPage> {
  ScaffoldStorybookPayload? _payload;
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

    // Aguarda o término de eventual animação de rota para não competir com a
    // montagem inicial pesada do DevicePreview/Storybook na UI thread.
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

    // Garante que o frame atual de loading conclua antes de montar a árvore
    // pesada do Storybook, evitando engasgo perceptível na abertura da aba.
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
      final loader = widget.payloadLoader ?? loadScaffoldStorybookPayload;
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
      child = const _ScaffoldStorybookLoadingView(
        key: ValueKey<String>('scaffold-storybook-loading'),
      );
    } else if (_error != null || _payload == null) {
      child = _ScaffoldStorybookErrorView(
        key: const ValueKey<String>('scaffold-storybook-error'),
        onRetry: _loadPayload,
      );
    } else {
      child = RepaintBoundary(
        key: const ValueKey<String>('scaffold-storybook-content'),
        child: _ScaffoldStorybookContent(payload: _payload!),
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

class _ScaffoldStorybookLoadingView extends StatelessWidget {
  const _ScaffoldStorybookLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return ColoredBox(
      color: ds.colors.background,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const TrProgress.circular(
              size: 36,
              semanticsLabel: 'Carregando Storybook do TrScaffold',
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

class _ScaffoldStorybookErrorView extends StatelessWidget {
  const _ScaffoldStorybookErrorView({super.key, required this.onRetry});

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
            children: [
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

/// Conteúdo interativo do Storybook montado após o pré-processamento na isolate.
class _ScaffoldStorybookContent extends StatefulWidget {
  const _ScaffoldStorybookContent({required this.payload});

  final ScaffoldStorybookPayload payload;

  @override
  Storybook<_ScaffoldStorybookContent> createState() =>
      _ScaffoldStorybookContentState();
}

class _ScaffoldStorybookContentState extends Storybook<_ScaffoldStorybookContent>
    with TrStorybookThemeMixin<_ScaffoldStorybookContent> {
  ThemeData? _previewTheme;

  final ValueNotifier<ScaffoldPresentationContext> _presentationContext =
      ValueNotifier<ScaffoldPresentationContext>(
        ScaffoldPresentationContext.dashboardShell,
      );

  @override
  void initState() {
    super.initState();
    multipleThemeSettings = MultipleThemeSettings(
      selectableThemes: [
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
  String get title => 'TrScaffold';

  @override
  String get description =>
      'Scaffold estrutural de página com slots de header, sidebar, footer, '
      'childPad e TrFixedBottomBar estilizados com TrTheme. Alterne slots, '
      'presets de estilo e contextos reais para inspecionar o componente.';

  @override
  String get nameObjectInDisplay => 'TrScaffold';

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

  void _applyQuickPreset(_ScaffoldQuickPreset preset) {
    _setAttribute('childPad', preset.childPad);
    _setAttribute('showHeader', preset.showHeader);
    _setAttribute('showSidebar', preset.showSidebar);
    _setAttribute('showFooter', preset.showFooter);
    _setAttribute('fixedBottomBarStyle', preset.fixedBottomBarStyle);
    _setAttribute('showFab', preset.showFab);
    _setAttribute('stylePreset', preset.stylePreset);
    _setAttribute('headerTitle', preset.headerTitle);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    final ds = TrTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Cenários prontos',
          style: ds.typography.titleSmall.copyWith(
            color: ds.colors.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: ds.spacing.xxs),
        Text(
          'Aplica combinações reais de slots, barra fixa inferior, estilo e contexto.',
          style: ds.typography.bodySmall.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
        SizedBox(height: ds.spacing.xs),
        Wrap(
          spacing: ds.spacing.xs,
          runSpacing: ds.spacing.xs,
          children: [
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

  bool get _childPad => _knob<bool>('childPad') ?? true;
  bool get _showHeader => _knob<bool>('showHeader') ?? true;
  bool get _showSidebar => _knob<bool>('showSidebar') ?? false;
  bool get _showFooter => _knob<bool>('showFooter') ?? false;
  bool get _showFab => _knob<bool>('showFab') ?? false;

  ScaffoldBottomBarOption get _bottomBarOption =>
      _knob<ScaffoldBottomBarOption>('fixedBottomBarStyle') ??
      ScaffoldBottomBarOption.none;

  String get _effectiveHeaderTitle {
    final raw = _knob<String>('headerTitle')?.trim() ?? '';
    return raw.isEmpty ? 'Sem título' : raw;
  }

  TrScaffoldStyle? _resolveScaffoldStyle(TrTheme ds) {
    final preset =
        _knob<ScaffoldStylePreset>('stylePreset') ??
        ScaffoldStylePreset.inherited;

    if (preset == ScaffoldStylePreset.inherited) {
      return null;
    }

    final base = TrScaffoldStyle.inherit(ds);
    return switch (preset) {
      ScaffoldStylePreset.inherited => null,
      ScaffoldStylePreset.tintedSurface => base.copyWith(
        backgroundColor: ds.colors.surface,
        sidebarBackgroundColor: ds.colors.surfaceContainerHighest.withValues(
          alpha: 0.45,
        ),
      ),
      ScaffoldStylePreset.spaciousPadding => base.copyWith(
        childPadding: EdgeInsets.all(ds.spacing.lg),
      ),
      ScaffoldStylePreset.accentedChrome => base.copyWith(
        sidebarBorderColor: ds.colors.primary.withValues(alpha: 0.4),
        headerDecoration: BoxDecoration(
          color: ds.colors.surfaceContainerHighest.withValues(alpha: 0.45),
          border: Border(bottom: BorderSide(color: ds.colors.outlineVariant)),
        ),
        footerDecoration: BoxDecoration(
          color: ds.colors.surfaceContainerHighest.withValues(alpha: 0.45),
          border: Border(top: BorderSide(color: ds.colors.outlineVariant)),
        ),
      ),
    };
  }

  Widget? _buildHeaderSlot(TrTheme ds) {
    if (!_showHeader) return null;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: ds.spacing.md,
        vertical: ds.spacing.sm,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              _effectiveHeaderTitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: ds.typography.titleSmall.copyWith(
                color: ds.colors.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          SizedBox(width: ds.spacing.xs),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: ds.spacing.xs,
              vertical: 2,
            ),
            decoration: BoxDecoration(
              color: ds.colors.primaryContainer,
              borderRadius: ds.borderRadius.sm,
            ),
            child: Text(
              'Ativo',
              style: ds.typography.labelSmall.copyWith(
                color: ds.colors.onPrimaryContainer,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget? _buildSidebarSlot(TrTheme ds) {
    if (!_showSidebar) return null;

    const items = <String>['Visão geral', 'Pedidos', 'Clientes', 'Ajustes'];

    return SizedBox(
      width: 112,
      child: Padding(
        padding: EdgeInsets.all(ds.spacing.sm),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Navegação',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: ds.typography.labelSmall.copyWith(
                color: ds.colors.onSurfaceVariant,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: ds.spacing.xs),
            for (var i = 0; i < items.length; i++)
              Padding(
                padding: EdgeInsets.only(bottom: ds.spacing.xxs),
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(
                    horizontal: ds.spacing.xs,
                    vertical: ds.spacing.xxs + 2,
                  ),
                  decoration: BoxDecoration(
                    color: i == 0 ? ds.colors.primaryContainer : null,
                    borderRadius: ds.borderRadius.sm,
                  ),
                  child: Text(
                    items[i],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: ds.typography.labelSmall.copyWith(
                      color: i == 0
                          ? ds.colors.onPrimaryContainer
                          : ds.colors.onSurfaceVariant,
                      fontWeight: i == 0 ? FontWeight.w600 : FontWeight.w500,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget? _buildFooterSlot(TrTheme ds) {
    if (!_showFooter) return null;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: ds.spacing.md,
        vertical: ds.spacing.xs,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Última sincronização há 2 min',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: ds.typography.labelSmall.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
          ),
          Text(
            'v2.4',
            style: ds.typography.labelSmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  TrFixedBottomBar? _buildFixedBottomBar() {
    return switch (_bottomBarOption) {
      ScaffoldBottomBarOption.none => null,
      ScaffoldBottomBarOption.rowActions => TrFixedBottomBar(
        style: TrFixedBottomBarStyle.row,
        textNegative: 'Voltar',
        onPressedNegative: () {},
        textPositive: 'Continuar',
        onPressedPositive: () {},
      ),
      ScaffoldBottomBarOption.columnActions => TrFixedBottomBar(
        style: TrFixedBottomBarStyle.column,
        text: 'Revise os dados antes de confirmar.',
        textPositive: 'Confirmar',
        onPressedPositive: () {},
        textNegative: 'Cancelar',
        onPressedNegative: () {},
      ),
      ScaffoldBottomBarOption.loadingAction => TrFixedBottomBar(
        style: TrFixedBottomBarStyle.row,
        textNegative: 'Cancelar',
        onPressedNegative: () {},
        textPositive: 'Salvando...',
        onPressedPositive: () {},
        isLoadingPositive: true,
      ),
    };
  }

  Widget? _buildFab(TrTheme ds) {
    if (!_showFab) return null;

    return FloatingActionButton.small(
      onPressed: () {},
      backgroundColor: ds.colors.primary,
      foregroundColor: ds.colors.onPrimary,
      child: const Icon(Icons.add),
    );
  }

  Widget _buildInfoCard(
    TrTheme ds, {
    required String title,
    required String subtitle,
    String? trailing,
  }) {
    return Container(
      padding: EdgeInsets.all(ds.spacing.sm),
      decoration: BoxDecoration(
        color: ds.colors.surface,
        borderRadius: ds.borderRadius.sm,
        border: Border.all(color: ds.colors.outlineVariant),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: ds.typography.labelLarge.copyWith(
                    color: ds.colors.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: ds.spacing.xxs),
                Text(
                  subtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: ds.typography.bodySmall.copyWith(
                    color: ds.colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          if (trailing != null) ...[
            SizedBox(width: ds.spacing.sm),
            Text(
              trailing,
              style: ds.typography.labelLarge.copyWith(
                color: ds.colors.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildBodyForContext(
    TrTheme ds,
    ScaffoldPresentationContext scenario,
  ) {
    return switch (scenario) {
      ScaffoldPresentationContext.dashboardShell => ListView(
        padding: EdgeInsets.symmetric(vertical: ds.spacing.sm),
        children: [
          _buildInfoCard(
            ds,
            title: 'Assinaturas ativas',
            subtitle: 'Crescimento de +12% nos últimos 30 dias',
            trailing: '128',
          ),
          SizedBox(height: ds.spacing.xs),
          _buildInfoCard(
            ds,
            title: 'Pedidos pendentes',
            subtitle: 'Aguardando confirmação de pagamento',
            trailing: '14',
          ),
          SizedBox(height: ds.spacing.xs),
          _buildInfoCard(
            ds,
            title: 'Ticket médio',
            subtitle: 'Plano Equipe mensal',
            trailing: 'R\$ 189',
          ),
        ],
      ),
      ScaffoldPresentationContext.checkoutFlow => ListView(
        padding: EdgeInsets.symmetric(vertical: ds.spacing.sm),
        children: [
          _buildInfoCard(
            ds,
            title: 'Plano Equipe (mensal)',
            subtitle: 'Até 10 membros · Renovação automática',
            trailing: 'R\$ 189,00',
          ),
          SizedBox(height: ds.spacing.xs),
          _buildInfoCard(
            ds,
            title: 'Forma de pagamento',
            subtitle: 'Cartão final 4821 · Aprovação imediata',
          ),
        ],
      ),
      ScaffoldPresentationContext.formEditor => ListView(
        padding: EdgeInsets.symmetric(vertical: ds.spacing.sm),
        children: [
          _buildInfoCard(
            ds,
            title: 'Nome completo',
            subtitle: 'Marina Costa',
          ),
          SizedBox(height: ds.spacing.xs),
          _buildInfoCard(
            ds,
            title: 'E-mail corporativo',
            subtitle: 'marina@trama.dev',
          ),
          SizedBox(height: ds.spacing.xs),
          _buildInfoCard(
            ds,
            title: 'Perfil de acesso',
            subtitle: 'Administradora do workspace',
          ),
        ],
      ),
      ScaffoldPresentationContext.standalone => ListView(
        padding: EdgeInsets.symmetric(vertical: ds.spacing.sm),
        children: [
          _buildInfoCard(
            ds,
            title: 'Slot body / child',
            subtitle: _childPad
                ? 'Envolvido por TrScaffoldStyle.childPadding.'
                : 'Sem padding automático (childPad: false).',
          ),
          SizedBox(height: ds.spacing.xs),
          _buildInfoCard(
            ds,
            title: 'Slots estruturais ativos',
            subtitle: [
              if (_showHeader) 'header',
              if (_showSidebar) 'sidebar',
              if (_showFooter) 'footer',
              if (_bottomBarOption != ScaffoldBottomBarOption.none)
                'fixedBottomBar',
              if (_showFab) 'floatingActionButton',
            ].join(' · ').ifEmpty('Apenas body'),
          ),
        ],
      ),
    };
  }

  TrScaffold _buildActiveScaffold(
    TrTheme ds,
    ScaffoldPresentationContext scenario,
  ) {
    return TrScaffold(
      childPad: _childPad,
      style: _resolveScaffoldStyle(ds),
      header: _buildHeaderSlot(ds),
      sidebar: _buildSidebarSlot(ds),
      footer: _buildFooterSlot(ds),
      fixedBottomBar: _buildFixedBottomBar(),
      floatingActionButton: _buildFab(ds),
      body: _buildBodyForContext(ds, scenario),
    );
  }

  Widget _buildContextSelector(
    TrTheme ds,
    ScaffoldPresentationContext activeContext,
  ) {
    return Wrap(
      spacing: ds.spacing.xs,
      runSpacing: ds.spacing.xs,
      children: [
        for (final scenario in ScaffoldPresentationContext.values)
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

  @override
  Widget buildComponentWidget(BuildContext context) {
    final effectiveTheme = _previewTheme ?? Theme.of(context);

    return Theme(
      data: effectiveTheme,
      child: Builder(
        builder: (previewContext) {
          final ds = TrTheme.of(previewContext);

          return Scaffold(
            backgroundColor: ds.colors.background,
            body: ValueListenableBuilder<ScaffoldPresentationContext>(
              valueListenable: _presentationContext,
              builder: (context, scenario, _) {
                final scaffoldWidget = _buildActiveScaffold(ds, scenario);

                return Center(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(ds.spacing.md),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 520),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _buildContextSelector(ds, scenario),
                          SizedBox(height: ds.spacing.sm),
                          Container(
                            height: 400,
                            decoration: BoxDecoration(
                              color: ds.colors.surface,
                              borderRadius: ds.borderRadius.md,
                              border: Border.all(
                                color: ds.colors.outlineVariant,
                              ),
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: scaffoldWidget,
                          ),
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

extension _StringFallbackExtension on String {
  String ifEmpty(String fallback) => isEmpty ? fallback : this;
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
