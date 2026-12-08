import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';

/// Construtor padrão disponível em [TrResizable].
const _resizableBuildersAll = <String>[''];

/// Quantidade de painéis renderizados no preview do [TrResizable].
enum ResizablePanelCount {
  /// Dois painéis com 1 alça redimensionável.
  two(count: 2, initialRatios: <double>[0.45, 0.55]),

  /// Três painéis com 2 alças redimensionáveis.
  three(count: 3, initialRatios: <double>[0.28, 0.44, 0.28]);

  const ResizablePanelCount({required this.count, required this.initialRatios});

  final int count;
  final List<double> initialRatios;
}

/// Presets realistas de sobrescrita de [TrResizableStyle] derivados do [TrTheme].
enum ResizableStylePreset {
  /// Usa [TrResizableStyle.inherit] (sem sobrescrita, `style: null`).
  inherited,

  /// Divisor fino e alça discreta para layouts densos.
  subtle,

  /// Divisor com maior contraste (`outline`) e alça mais visível.
  prominent,

  /// Divisor destacado com a cor primária da marca (`primary`).
  accent,

  /// Alça compacta para painéis estreitos.
  compactHandle,

  /// Área de toque ampliada e passo de teclado maior para acessibilidade.
  wideHitArea,
}

/// Contextos reais de apresentação do [TrResizable] no preview interativo.
enum ResizablePresentationContext {
  codeWorkspace(
    label: 'Workspace IDE',
    caption:
        'Divide árvore de arquivos, editor de código e saída de logs em painéis ajustáveis.',
  ),
  inboxSplit(
    label: 'Caixa de entrada',
    caption:
        'Permite ajustar a largura entre a lista de conversas, a leitura e os detalhes.',
  ),
  analyticsBoard(
    label: 'Painel de dados',
    caption:
        'Organiza métricas, resumo operacional e eventos recentes com redimensionamento fluido.',
  ),
  standalone(
    label: 'Isolado',
    caption:
        'Visualização focada das alças divisoras, proporções e limites mínimos.',
  );

  const ResizablePresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _ResizableQuickPreset {
  const _ResizableQuickPreset({
    required this.title,
    required this.axis,
    required this.panelCount,
    required this.stylePreset,
    required this.minExtent,
    required this.dividerThickness,
    required this.handleSemanticsPrefix,
    required this.context,
  });

  final String title;
  final Axis axis;
  final ResizablePanelCount panelCount;
  final ResizableStylePreset stylePreset;
  final double minExtent;
  final double? dividerThickness;
  final String? handleSemanticsPrefix;
  final ResizablePresentationContext context;
}

const _quickPresets = <_ResizableQuickPreset>[
  _ResizableQuickPreset(
    title: 'IDE (2 painéis)',
    axis: Axis.horizontal,
    panelCount: ResizablePanelCount.two,
    stylePreset: ResizableStylePreset.inherited,
    minExtent: 72.0,
    dividerThickness: null,
    handleSemanticsPrefix: 'Divisor do workspace',
    context: ResizablePresentationContext.codeWorkspace,
  ),
  _ResizableQuickPreset(
    title: 'IDE (3 painéis)',
    axis: Axis.horizontal,
    panelCount: ResizablePanelCount.three,
    stylePreset: ResizableStylePreset.subtle,
    minExtent: 56.0,
    dividerThickness: null,
    handleSemanticsPrefix: 'Divisor de painel',
    context: ResizablePresentationContext.codeWorkspace,
  ),
  _ResizableQuickPreset(
    title: 'Caixa de entrada',
    axis: Axis.horizontal,
    panelCount: ResizablePanelCount.two,
    stylePreset: ResizableStylePreset.prominent,
    minExtent: 80.0,
    dividerThickness: 2.5,
    handleSemanticsPrefix: 'Divisor da caixa de entrada',
    context: ResizablePresentationContext.inboxSplit,
  ),
  _ResizableQuickPreset(
    title: 'Split vertical',
    axis: Axis.vertical,
    panelCount: ResizablePanelCount.two,
    stylePreset: ResizableStylePreset.accent,
    minExtent: 64.0,
    dividerThickness: 2.0,
    handleSemanticsPrefix: 'Divisor vertical',
    context: ResizablePresentationContext.analyticsBoard,
  ),
  _ResizableQuickPreset(
    title: 'Alça acessível ampla',
    axis: Axis.horizontal,
    panelCount: ResizablePanelCount.two,
    stylePreset: ResizableStylePreset.wideHitArea,
    minExtent: 72.0,
    dividerThickness: 3.0,
    handleSemanticsPrefix: 'Alça de redimensionamento',
    context: ResizablePresentationContext.standalone,
  ),
  _ResizableQuickPreset(
    title: 'Isolado (3 verticais)',
    axis: Axis.vertical,
    panelCount: ResizablePanelCount.three,
    stylePreset: ResizableStylePreset.compactHandle,
    minExtent: 48.0,
    dividerThickness: null,
    handleSemanticsPrefix: null,
    context: ResizablePresentationContext.standalone,
  ),
];

/// Constrói a lista de atributos editáveis do Storybook do [TrResizable].
List<AttributeModel> _buildResizableAttributes() {
  return [
    AttributeModel.enumType(
      name: 'axis',
      description: 'Direção da divisão entre os painéis redimensionáveis.',
      selectedValue: Axis.horizontal,
      values: Axis.values,
      builders: _resizableBuildersAll,
    ),
    AttributeModel.enumType(
      name: 'panelCount',
      description: 'Quantidade de painéis (2 ou 3) gerenciados pelo componente.',
      selectedValue: ResizablePanelCount.two,
      values: ResizablePanelCount.values,
      builders: _resizableBuildersAll,
    ),
    AttributeModel.enumType(
      name: 'stylePreset',
      description:
          'Sobrescrita opcional de TrResizableStyle derivada dos tokens de TrTheme.',
      selectedValue: ResizableStylePreset.inherited,
      values: ResizableStylePreset.values,
      builders: _resizableBuildersAll,
    ),
    AttributeModel.rangeDoubleInterval(
      name: 'minExtent',
      description: 'Extensão mínima padrão de cada painel em pixels lógicos.',
      begin: 0.0,
      end: 120.0,
      canBeNull: false,
      selectedValue: 64.0,
      builders: _resizableBuildersAll,
    ),
    AttributeModel.rangeDoubleInterval(
      name: 'dividerThickness',
      description:
          'Espessura opcional da linha divisória (TrResizableStyle.dividerThickness).',
      begin: 1.0,
      end: 6.0,
      canBeNull: true,
      selectedValue: null,
      builders: _resizableBuildersAll,
    ),
    AttributeModel.string(
      name: 'handleSemanticsPrefix',
      description:
          'Prefixo acessível aplicado via handleSemanticsLabelBuilder (vazio/nulo usa o padrão).',
      selectedValue: null,
      canBeNull: true,
      builders: _resizableBuildersAll,
    ),
  ];
}

/// Dados pré-processados em uma nova isolate para inicializar o Storybook
/// do [TrResizable] sem bloquear a thread principal de interface.
@immutable
class ResizableStorybookPayload {
  /// Cria um [ResizableStorybookPayload].
  const ResizableStorybookPayload({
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
typedef ResizableStorybookPayloadLoader =
    Future<ResizableStorybookPayload> Function();

/// Cache em memória dos temas pré-construídos na isolate para evitar
/// recriação e transferência repetida de [ThemeData] entre isolates.
({ThemeData lightTheme, ThemeData darkTheme})? _cachedThemes;

/// Requisição em voo deduplicada para evitar spawn simultâneo de múltiplas
/// isolates quando a aba é aberta ou reconstruída rapidamente.
Future<({ThemeData lightTheme, ThemeData darkTheme})>? _inFlightThemesLoad;

/// Limpa o cache em memória do payload do Storybook (apenas para testes).
@visibleForTesting
void resetResizableStorybookPayloadCache() {
  _cachedThemes = null;
  _inFlightThemesLoad = null;
}

/// Executa o processamento pesado dos temas [TrTheme] em uma isolate separada.
({ThemeData lightTheme, ThemeData darkTheme}) _prepareResizableThemes(void _) {
  return (lightTheme: TrTheme.light(), darkTheme: TrTheme.dark());
}

/// Carrega [ResizableStorybookPayload] em uma isolate separada via [compute]
/// (compatível com VM/desktop/mobile e fallback seguro na Web), reutilizando
/// os temas já computados em cache e gerando uma lista limpa de atributos.
@visibleForTesting
Future<ResizableStorybookPayload> loadResizableStorybookPayload() async {
  final cached = _cachedThemes;
  if (cached != null) {
    return ResizableStorybookPayload(
      lightTheme: cached.lightTheme,
      darkTheme: cached.darkTheme,
      attributes: _buildResizableAttributes(),
    );
  }

  final pending = _inFlightThemesLoad ??= compute<
    void,
    ({ThemeData lightTheme, ThemeData darkTheme})
  >(_prepareResizableThemes, null);

  try {
    final themes = await pending;
    _cachedThemes = themes;
    return ResizableStorybookPayload(
      lightTheme: themes.lightTheme,
      darkTheme: themes.darkTheme,
      attributes: _buildResizableAttributes(),
    );
  } finally {
    if (identical(_inFlightThemesLoad, pending)) {
      _inFlightThemesLoad = null;
    }
  }
}

/// Aba Storybook interativa para o componente [TrResizable].
///
/// Exibe imediatamente um indicador de carregamento enquanto prepara os temas
/// e atributos pesados em uma nova isolate via [compute], evitando travamentos
/// ao alternar para a aba. Usa [AutomaticKeepAliveClientMixin] para preservar
/// o estado carregado ao navegar entre abas.
class ResizableStorybookPage extends StatefulWidget {
  /// Cria uma [ResizableStorybookPage].
  const ResizableStorybookPage({
    super.key,
    @visibleForTesting this.payloadLoader,
  });

  /// Carregador opcional usado em testes para controlar o ciclo de loading.
  @visibleForTesting
  final ResizableStorybookPayloadLoader? payloadLoader;

  @override
  State<ResizableStorybookPage> createState() => _ResizableStorybookPageState();
}

class _ResizableStorybookPageState extends State<ResizableStorybookPage>
    with AutomaticKeepAliveClientMixin<ResizableStorybookPage> {
  ResizableStorybookPayload? _payload;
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
      final loader = widget.payloadLoader ?? loadResizableStorybookPayload;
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
      child = const _ResizableStorybookLoadingView(
        key: ValueKey<String>('resizable-storybook-loading'),
      );
    } else if (_error != null || _payload == null) {
      child = _ResizableStorybookErrorView(
        key: const ValueKey<String>('resizable-storybook-error'),
        onRetry: _loadPayload,
      );
    } else {
      child = RepaintBoundary(
        key: const ValueKey<String>('resizable-storybook-content'),
        child: _ResizableStorybookContent(payload: _payload!),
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

class _ResizableStorybookLoadingView extends StatelessWidget {
  const _ResizableStorybookLoadingView({super.key});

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
              semanticsLabel: 'Carregando Storybook do TrResizable',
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

class _ResizableStorybookErrorView extends StatelessWidget {
  const _ResizableStorybookErrorView({super.key, required this.onRetry});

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
class _ResizableStorybookContent extends StatefulWidget {
  const _ResizableStorybookContent({required this.payload});

  final ResizableStorybookPayload payload;

  @override
  Storybook<_ResizableStorybookContent> createState() =>
      _ResizableStorybookContentState();
}

class _ResizableStorybookContentState
    extends Storybook<_ResizableStorybookContent>
    with TrStorybookThemeMixin<_ResizableStorybookContent> {
  ThemeData? _previewTheme;
  int _presetRevision = 0;

  final ValueNotifier<ResizablePresentationContext> _presentationContext =
      ValueNotifier<ResizablePresentationContext>(
        ResizablePresentationContext.codeWorkspace,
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
  String get title => 'TrResizable';

  @override
  String get description =>
      'Contêiner multipainel com alças divisoras arrastáveis e acessíveis por '
      'teclado. Alterne eixo, número de painéis, estilo, extensão mínima e '
      'contextos reais de interface para inspecionar o componente em uso.';

  @override
  String get nameObjectInDisplay => 'TrResizable';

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

  void _applyQuickPreset(_ResizableQuickPreset preset) {
    _setAttribute('axis', preset.axis);
    _setAttribute('panelCount', preset.panelCount);
    _setAttribute('stylePreset', preset.stylePreset);
    _setAttribute('minExtent', preset.minExtent);
    _setAttribute('dividerThickness', preset.dividerThickness);
    _setAttribute('handleSemanticsPrefix', preset.handleSemanticsPrefix);
    _presentationContext.value = preset.context;
    _presetRevision++;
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
          'Aplica combinações reais de eixo, painéis, estilo, limites e contexto.',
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

  Axis get _effectiveAxis => _knob<Axis>('axis') ?? Axis.horizontal;

  ResizablePanelCount get _effectivePanelCount =>
      _knob<ResizablePanelCount>('panelCount') ?? ResizablePanelCount.two;

  double get _effectiveMinExtent =>
      (_knob<num>('minExtent')?.toDouble() ?? 64.0).clamp(0.0, 120.0);

  String? get _effectiveSemanticsPrefix {
    final raw = _knob<String>('handleSemanticsPrefix');
    if (raw == null || raw.trim().isEmpty) {
      return null;
    }
    return raw.trim();
  }

  TrResizableStyle? _resolveResizableStyle(TrTheme ds) {
    final preset =
        _knob<ResizableStylePreset>('stylePreset') ??
        ResizableStylePreset.inherited;
    final customThickness = _knob<num>('dividerThickness')?.toDouble();

    if (preset == ResizableStylePreset.inherited && customThickness == null) {
      return null;
    }

    final base = TrResizableStyle.inherit(ds);
    final presetStyle = switch (preset) {
      ResizableStylePreset.inherited => base,
      ResizableStylePreset.subtle => base.copyWith(
        dividerColor: ds.colors.outlineVariant,
        dividerThickness: 1.0,
        handleWidth: 3.0,
        handleLength: 24.0,
      ),
      ResizableStylePreset.prominent => base.copyWith(
        dividerColor: ds.colors.outline,
        dividerThickness: 3.0,
        handleWidth: 5.0,
        handleLength: 40.0,
      ),
      ResizableStylePreset.accent => base.copyWith(
        dividerColor: ds.colors.primary.withValues(alpha: 0.45),
        activeDividerColor: ds.colors.primary,
        handleColor: ds.colors.primary,
        handleBackgroundColor: ds.colors.primaryContainer,
        dividerThickness: 2.0,
      ),
      ResizableStylePreset.compactHandle => base.copyWith(
        dividerThickness: 1.5,
        handleWidth: 3.0,
        handleLength: 20.0,
      ),
      ResizableStylePreset.wideHitArea => base.copyWith(
        dividerColor: ds.colors.outline,
        handleHitExtent: 36.0,
        handleLength: 44.0,
        keyboardStep: 24.0,
      ),
    };

    if (customThickness != null) {
      return presetStyle.copyWith(dividerThickness: customThickness);
    }
    return presetStyle;
  }

  Widget _buildPanelTile(
    TrTheme ds, {
    required String title,
    required String subtitle,
    required Color backgroundColor,
    TrIconData? icon,
    List<String> lines = const <String>[],
  }) {
    return Container(
      color: backgroundColor,
      padding: EdgeInsets.all(ds.spacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (icon != null) ...[
                TrIcon(icon, size: 15, color: ds.colors.primary),
                SizedBox(width: ds.spacing.xs),
              ],
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: ds.typography.labelLarge.copyWith(
                    color: ds.colors.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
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
          if (lines.isNotEmpty) ...[
            SizedBox(height: ds.spacing.xs),
            Expanded(
              child: ListView.separated(
                physics: const NeverScrollableScrollPhysics(),
                itemCount: lines.length,
                separatorBuilder: (_, _) => SizedBox(height: ds.spacing.xxs),
                itemBuilder: (_, index) {
                  return Text(
                    lines[index],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: ds.typography.bodySmall.copyWith(
                      color: ds.colors.onSurface,
                    ),
                  );
                },
              ),
            ),
          ],
        ],
      ),
    );
  }

  List<Widget> _buildContextPanels(
    TrTheme ds,
    ResizablePresentationContext scenario,
    ResizablePanelCount panelCount,
  ) {
    final allPanels = switch (scenario) {
      ResizablePresentationContext.codeWorkspace => <Widget>[
        _buildPanelTile(
          ds,
          title: 'Explorador',
          subtitle: 'trama_ui/lib',
          icon: TrIcons.folder,
          backgroundColor: ds.colors.surface,
          lines: const <String>[
            'tr_resizable.dart',
            'tr_scaffold.dart',
            'tr_divider.dart',
          ],
        ),
        _buildPanelTile(
          ds,
          title: 'Editor',
          subtitle: 'tr_resizable.dart',
          icon: TrIcons.fileText,
          backgroundColor: ds.colors.background,
          lines: const <String>[
            'class TrResizable {',
            '  final Axis axis;',
            '  final double minExtent;',
            '}',
          ],
        ),
        _buildPanelTile(
          ds,
          title: 'Console',
          subtitle: 'flutter test',
          icon: TrIcons.info,
          backgroundColor: ds.colors.surfaceContainerHighest.withValues(
            alpha: 0.45,
          ),
          lines: const <String>['00:02 +12: All tests passed!'],
        ),
      ],
      ResizablePresentationContext.inboxSplit => <Widget>[
        _buildPanelTile(
          ds,
          title: 'Conversas',
          subtitle: '3 não lidas',
          icon: TrIcons.chat,
          backgroundColor: ds.colors.surface,
          lines: const <String>[
            'Marina · Revisão do PR',
            'Equipe DS · Tokens v2',
            'Suporte · Fatura #4821',
          ],
        ),
        _buildPanelTile(
          ds,
          title: 'Mensagem selecionada',
          subtitle: 'Marina · Há 5 min',
          icon: TrIcons.paperPlane,
          backgroundColor: ds.colors.background,
          lines: const <String>[
            'O ajuste de acessibilidade nas alças foi aprovado.',
            'Podemos publicar a release hoje.',
          ],
        ),
        _buildPanelTile(
          ds,
          title: 'Detalhes',
          subtitle: 'Contato',
          icon: TrIcons.user,
          backgroundColor: ds.colors.surfaceContainerHighest.withValues(
            alpha: 0.45,
          ),
          lines: const <String>['Design Systems', 'Status: Online'],
        ),
      ],
      ResizablePresentationContext.analyticsBoard => <Widget>[
        _buildPanelTile(
          ds,
          title: 'Indicadores',
          subtitle: 'Últimos 30 dias',
          icon: TrIcons.chartBar,
          backgroundColor: ds.colors.surface,
          lines: const <String>[
            'Retenção: 94,2%',
            'Conversão: 6,8%',
            'NPS: 78',
          ],
        ),
        _buildPanelTile(
          ds,
          title: 'Resumo operacional',
          subtitle: 'Monitoramento em tempo real',
          icon: TrIcons.visibility,
          backgroundColor: ds.colors.background,
          lines: const <String>[
            'Latência média: 112 ms',
            'Disponibilidade: 99,98%',
          ],
        ),
        _buildPanelTile(
          ds,
          title: 'Alertas',
          subtitle: 'Sem incidentes críticos',
          icon: TrIcons.bell,
          backgroundColor: ds.colors.surfaceContainerHighest.withValues(
            alpha: 0.45,
          ),
          lines: const <String>['Deploy v1.4 concluído'],
        ),
      ],
      ResizablePresentationContext.standalone => <Widget>[
        _buildPanelTile(
          ds,
          title: 'Painel 1',
          subtitle: 'Arraste a alça ou use setas',
          backgroundColor: ds.colors.surface,
        ),
        _buildPanelTile(
          ds,
          title: 'Painel 2',
          subtitle: 'Proporção normalizada',
          backgroundColor: ds.colors.background,
        ),
        _buildPanelTile(
          ds,
          title: 'Painel 3',
          subtitle: 'Extensão mínima aplicada',
          backgroundColor: ds.colors.surfaceContainerHighest.withValues(
            alpha: 0.45,
          ),
        ),
      ],
    };

    return allPanels.take(panelCount.count).toList();
  }

  TrResizable _buildActiveResizable(
    TrTheme ds,
    ResizablePresentationContext scenario,
  ) {
    final axis = _effectiveAxis;
    final panelCount = _effectivePanelCount;
    final style = _resolveResizableStyle(ds);
    final minExtent = _effectiveMinExtent;
    final semanticsPrefix = _effectiveSemanticsPrefix;

    return TrResizable(
      key: ValueKey<String>(
        '${axis.name}-${panelCount.count}-$_presetRevision',
      ),
      axis: axis,
      style: style,
      initialRatios: panelCount.initialRatios,
      minExtent: minExtent,
      handleSemanticsLabelBuilder: semanticsPrefix == null
          ? null
          : (index) => '$semanticsPrefix ${index + 1}',
      children: _buildContextPanels(ds, scenario, panelCount),
    );
  }

  Widget _buildContextSelector(
    TrTheme ds,
    ResizablePresentationContext activeContext,
  ) {
    return Wrap(
      spacing: ds.spacing.xs,
      runSpacing: ds.spacing.xs,
      children: [
        for (final scenario in ResizablePresentationContext.values)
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
    final isVertical = _effectiveAxis == Axis.vertical;

    return Theme(
      data: effectiveTheme,
      child: Builder(
        builder: (previewContext) {
          final ds = TrTheme.of(previewContext);

          return Scaffold(
            backgroundColor: ds.colors.background,
            body: ValueListenableBuilder<ResizablePresentationContext>(
              valueListenable: _presentationContext,
              builder: (context, scenario, _) {
                final resizable = _buildActiveResizable(ds, scenario);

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
                            height: isVertical ? 300 : 240,
                            decoration: BoxDecoration(
                              color: ds.colors.surface,
                              borderRadius: ds.borderRadius.md,
                              border: Border.all(
                                color: ds.colors.outlineVariant,
                              ),
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: resizable,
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
