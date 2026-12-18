import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:storybook_ds/storybook_ds.dart';

import '../../../../../theme/storybook_theme_config.dart';

/// Aba **Storybook** do [TrDivider].
final class DividerStorybook extends ComponentStorybookTab<TrDivider> {
  /// Cria uma [DividerStorybook].
  const DividerStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrDivider>> get contexts => [
    DocumentationStorybookContext<TrDivider>(
      id: 'checkout',
      label: 'Checkout',
      caption:
          'Separa itens de cobranÃ§a e o total final em um resumo de pedido.',
      contextBuilder: (context, component) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Text('Subtotal: R\$ 259,00'),
          component,
          const Text('Total: R\$ 240,00'),
        ],
      ),
    ),
    DocumentationStorybookContext<TrDivider>(
      id: 'settings',
      label: 'ConfiguraÃ§Ãµes',
      caption: 'Organiza preferÃªncias da conta dentro de um mesmo card.',
      contextBuilder: (context, component) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Text('NotificaÃ§Ãµes por e-mail'),
          component,
          const Text('VerificaÃ§Ã£o em duas etapas'),
        ],
      ),
    ),
    DocumentationStorybookContext<TrDivider>(
      id: 'metrics',
      label: 'KPIs',
      caption: 'Divide indicadores lado a lado em uma barra horizontal.',
      contextBuilder: (context, component) => IntrinsicHeight(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const Text('Pedidos: 128'),
            component,
            const Text('ConversÃ£o: 4,2%'),
          ],
        ),
      ),
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios =>
      const <DocumentationStorybookScenario>[
        DocumentationStorybookScenario(
          name: 'PadrÃ£o (Tema)',
          description: 'Divisor horizontal com tokens padrÃ£o de TrTheme.',
        ),
        DocumentationStorybookScenario(
          name: 'Destaque Checkout',
          description: 'Divisor horizontal com outline e semanticsLabel.',
        ),
        DocumentationStorybookScenario(
          name: 'KPIs Vertical',
          description: 'TrDivider.vertical() separando mÃ©tricas em linha.',
        ),
        DocumentationStorybookScenario(
          name: 'Compacto sem padding',
          description: 'DivisÃ³ria rente com EdgeInsets.zero.',
        ),
        DocumentationStorybookScenario(
          name: 'Acento da marca',
          description: 'Divisor com cor primary e espessura 2px.',
        ),
      ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrDivider> spec,
  ) {
    return const DividerStorybookPage();
  }
}

/// Todos os construtores disponÃ­veis em [TrDivider]:
/// - `''`: construtor padrÃ£o `TrDivider(...)`
/// - `'horizontal'`: construtor nomeado `TrDivider.horizontal(...)`
/// - `'vertical'`: construtor nomeado `TrDivider.vertical(...)`
const _dividerBuildersAll = <String>['', 'horizontal', 'vertical'];

/// Apenas o construtor padrÃ£o `TrDivider(...)`, Ãºnico que recebe `axis`.
const _dividerBuilderDefaultOnly = <String>[''];

/// Presets realistas de sobrescrita de [TrDividerStyle] derivados do [TrTheme].
enum DividerStylePreset {
  /// Usa [TrDividerStyle.inherit] (sem sobrescrita, `style: null`).
  inherited,

  /// TraÃ§o discreto com espaÃ§amento reduzido.
  subtle,

  /// TraÃ§o com maior contraste (`outline`) e espessura reforÃ§ada.
  prominent,

  /// TraÃ§o destacado com a cor primÃ¡ria da marca (`primary`).
  accent,

  /// TraÃ§o semÃ¢ntico de alerta/erro (`error`).
  destructive,

  /// EspaÃ§amento ampliado ao redor da linha (`spacing.md`).
  spaced,

  /// Divisor compacto sem padding externo (`EdgeInsets.zero`).
  compact,
}

/// Contextos reais de apresentaÃ§Ã£o do [TrDivider] no preview interativo.
enum DividerPresentationContext {
  settingsCard(
    label: 'ConfiguraÃ§Ãµes',
    caption:
        'Separa grupos de preferÃªncias dentro de um card de conta ou sistema.',
  ),
  orderSummary(
    label: 'Resumo financeiro',
    caption: 'Delimita os itens de cobranÃ§a e o total final em um resumo de pedido.',
  ),
  toolbarMetrics(
    label: 'Barra de mÃ©tricas',
    caption:
        'Divide indicadores lado a lado em cabeÃ§alhos e cartÃµes de resumo.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'VisualizaÃ§Ã£o focada do separador sobre superfÃ­cie neutra para inspeÃ§Ã£o.',
  );

  const DividerPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _DividerQuickPreset {
  const _DividerQuickPreset({
    required this.title,
    required this.constructorName,
    required this.axis,
    required this.stylePreset,
    required this.thickness,
    required this.semanticsLabel,
    required this.context,
  });

  final String title;
  final String constructorName;
  final Axis axis;
  final DividerStylePreset stylePreset;
  final double? thickness;
  final String? semanticsLabel;
  final DividerPresentationContext context;
}

const _quickPresets = <_DividerQuickPreset>[
  _DividerQuickPreset(
    title: 'SeÃ§Ã£o padrÃ£o',
    constructorName: 'horizontal',
    axis: Axis.horizontal,
    stylePreset: DividerStylePreset.inherited,
    thickness: null,
    semanticsLabel: null,
    context: DividerPresentationContext.settingsCard,
  ),
  _DividerQuickPreset(
    title: 'Resumo financeiro',
    constructorName: 'horizontal',
    axis: Axis.horizontal,
    stylePreset: DividerStylePreset.prominent,
    thickness: 2.0,
    semanticsLabel: 'Separador de total do pedido',
    context: DividerPresentationContext.orderSummary,
  ),
  _DividerQuickPreset(
    title: 'MÃ©tricas (vertical)',
    constructorName: 'vertical',
    axis: Axis.vertical,
    stylePreset: DividerStylePreset.inherited,
    thickness: null,
    semanticsLabel: null,
    context: DividerPresentationContext.toolbarMetrics,
  ),
  _DividerQuickPreset(
    title: 'Destaque primÃ¡rio',
    constructorName: '',
    axis: Axis.horizontal,
    stylePreset: DividerStylePreset.accent,
    thickness: 2.5,
    semanticsLabel: 'Destaque entre seÃ§Ãµes',
    context: DividerPresentationContext.settingsCard,
  ),
  _DividerQuickPreset(
    title: 'Compacto sem margem',
    constructorName: 'horizontal',
    axis: Axis.horizontal,
    stylePreset: DividerStylePreset.compact,
    thickness: 1.0,
    semanticsLabel: null,
    context: DividerPresentationContext.standalone,
  ),
  _DividerQuickPreset(
    title: 'Alerta vertical',
    constructorName: 'vertical',
    axis: Axis.vertical,
    stylePreset: DividerStylePreset.destructive,
    thickness: 2.0,
    semanticsLabel: 'Separador de alerta',
    context: DividerPresentationContext.toolbarMetrics,
  ),
];

/// ConstrÃ³i a lista de atributos editÃ¡veis do Storybook do [TrDivider].
List<AttributeModel> _buildDividerAttributes() {
  return [
    AttributeModel.enumType(
      name: 'axis',
      description: 'OrientaÃ§Ã£o da linha divisÃ³ria no construtor padrÃ£o.',
      selectedValue: Axis.horizontal,
      values: Axis.values,
      builders: _dividerBuilderDefaultOnly,
    ),
    AttributeModel.enumType(
      name: 'stylePreset',
      description: 'Sobrescrita opcional de TrDividerStyle derivada dos tokens de TrTheme.',
      selectedValue: DividerStylePreset.inherited,
      values: DividerStylePreset.values,
      builders: _dividerBuildersAll,
    ),
    AttributeModel.rangeDoubleInterval(
      name: 'thickness',
      description:
          'Espessura opcional (TrDividerStyle.width) em pixels lÃ³gicos.',
      begin: 0.5,
      end: 6.0,
      canBeNull: true,
      selectedValue: null,
      builders: _dividerBuildersAll,
    ),
    AttributeModel.string(
      name: 'semanticsLabel',
      description:
          'RÃ³tulo acessÃ­vel para leitores de tela (vazio/nulo = decorativo).',
      selectedValue: null,
      canBeNull: true,
      builders: _dividerBuildersAll,
    ),
  ];
}

/// Dados prÃ©-processados em uma nova isolate para inicializar o Storybook
/// do [TrDivider] sem bloquear a thread principal de interface.
@immutable
class DividerStorybookPayload {
  /// Cria um [DividerStorybookPayload].
  const DividerStorybookPayload({
    required this.lightTheme,
    required this.darkTheme,
    required this.attributes,
  });

  /// Tema claro do [TrTheme] prÃ©-construÃ­do fora da thread de UI.
  final ThemeData lightTheme;

  /// Tema escuro do [TrTheme] prÃ©-construÃ­do fora da thread de UI.
  final ThemeData darkTheme;

  /// Atributos configurÃ¡veis do Storybook prÃ©-montados.
  final List<AttributeModel> attributes;
}

/// Assinatura de carregador assÃ­ncrono do payload do Storybook.
typedef DividerStorybookPayloadLoader =
    Future<DividerStorybookPayload> Function();

/// Cache em memÃ³ria dos temas prÃ©-construÃ­dos na isolate para evitar
/// recriaÃ§Ã£o e transferÃªncia repetida de [ThemeData] entre isolates.
({ThemeData lightTheme, ThemeData darkTheme})? _cachedThemes;

/// RequisiÃ§Ã£o em voo deduplicada para evitar spawn simultÃ¢neo de mÃºltiplas
/// isolates quando a aba Ã© aberta ou reconstruÃ­da rapidamente.
Future<({ThemeData lightTheme, ThemeData darkTheme})>? _inFlightThemesLoad;

/// Limpa o cache em memÃ³ria do payload do Storybook (apenas para testes).
@visibleForTesting
void resetDividerStorybookPayloadCache() {
  _cachedThemes = null;
  _inFlightThemesLoad = null;
}

/// Executa o processamento pesado dos temas [TrTheme] em uma isolate separada.
({ThemeData lightTheme, ThemeData darkTheme}) _prepareDividerThemes(void _) {
  return (lightTheme: TrTheme.light(), darkTheme: TrTheme.dark());
}

/// Carrega [DividerStorybookPayload] em uma isolate separada via [compute]
/// (compatÃ­vel com VM/desktop/mobile e fallback seguro na Web), reutilizando
/// os temas jÃ¡ computados em cache e gerando uma lista limpa de atributos.
@visibleForTesting
Future<DividerStorybookPayload> loadDividerStorybookPayload() async {
  final cached = _cachedThemes;
  if (cached != null) {
    return DividerStorybookPayload(
      lightTheme: cached.lightTheme,
      darkTheme: cached.darkTheme,
      attributes: _buildDividerAttributes(),
    );
  }

  final pending = _inFlightThemesLoad ??=
      compute<void, ({ThemeData lightTheme, ThemeData darkTheme})>(
        _prepareDividerThemes,
        null,
      );

  try {
    final themes = await pending;
    _cachedThemes = themes;
    return DividerStorybookPayload(
      lightTheme: themes.lightTheme,
      darkTheme: themes.darkTheme,
      attributes: _buildDividerAttributes(),
    );
  } finally {
    if (identical(_inFlightThemesLoad, pending)) {
      _inFlightThemesLoad = null;
    }
  }
}

/// Aba Storybook interativa para o componente [TrDivider].
///
/// Exibe imediatamente um indicador de carregamento enquanto prepara os temas
/// e atributos pesados em uma nova isolate via [compute], evitando travamentos
/// ao alternar para a aba. Usa [AutomaticKeepAliveClientMixin] para preservar
/// o estado carregado ao navegar entre abas.
class DividerStorybookPage extends StatefulWidget {
  /// Cria uma [DividerStorybookPage].
  const DividerStorybookPage({
    super.key,
    @visibleForTesting this.payloadLoader,
  });

  /// Carregador opcional usado em testes para controlar o ciclo de loading.
  @visibleForTesting
  final DividerStorybookPayloadLoader? payloadLoader;

  @override
  State<DividerStorybookPage> createState() => _DividerStorybookPageState();
}

class _DividerStorybookPageState extends State<DividerStorybookPage>
    with AutomaticKeepAliveClientMixin<DividerStorybookPage> {
  DividerStorybookPayload? _payload;
  Object? _error;
  bool _isLoading = true;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    // Garante que o primeiro frame com o loading seja pintado antes de iniciar
    // a carga assÃ­ncrona na isolate, mantendo a transiÃ§Ã£o da aba fluida.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      unawaited(_loadPayload());
    });
  }

  Future<void> _waitForTransitionsIfNeeded() async {
    if (!mounted) return;

    // Aguarda o tÃ©rmino de eventual animaÃ§Ã£o de rota para nÃ£o competir com a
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

    // Garante que o frame atual de loading conclua antes de montar a Ã¡rvore
    // pesada do Storybook, evitando engasgo perceptÃ­vel na abertura da aba.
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
      final loader = widget.payloadLoader ?? loadDividerStorybookPayload;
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
      child = const _DividerStorybookLoadingView(
        key: ValueKey<String>('divider-storybook-loading'),
      );
    } else if (_error != null || _payload == null) {
      child = _DividerStorybookErrorView(
        key: const ValueKey<String>('divider-storybook-error'),
        onRetry: _loadPayload,
      );
    } else {
      child = RepaintBoundary(
        key: const ValueKey<String>('divider-storybook-content'),
        child: _DividerStorybookContent(payload: _payload!),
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

class _DividerStorybookLoadingView extends StatelessWidget {
  const _DividerStorybookLoadingView({super.key});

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
              semanticsLabel: 'Carregando Storybook do TrDivider',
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

class _DividerStorybookErrorView extends StatelessWidget {
  const _DividerStorybookErrorView({super.key, required this.onRetry});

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
                'NÃ£o foi possÃ­vel carregar o Storybook.',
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

/// ConteÃºdo interativo do Storybook montado apÃ³s o prÃ©-processamento na isolate.
///
/// Usa [TrStorybookThemeMixin] para herdar o tema do Storybook configurado em
/// `main.dart` (alinhado ao [TrTheme] claro/escuro), mantendo a sensaÃ§Ã£o de
/// uma Ãºnica tela. O seletor de tema do painel altera apenas o preview do
/// componente.
class _DividerStorybookContent extends StatefulWidget {
  const _DividerStorybookContent({required this.payload});

  final DividerStorybookPayload payload;

  @override
  Storybook<_DividerStorybookContent> createState() =>
      _DividerStorybookContentState();
}

class _DividerStorybookContentState extends Storybook<_DividerStorybookContent>
    with TrStorybookThemeMixin<_DividerStorybookContent> {
  ThemeData? _previewTheme;

  final ValueNotifier<DividerPresentationContext> _presentationContext =
      ValueNotifier<DividerPresentationContext>(
        DividerPresentationContext.settingsCard,
      );

  @override
  void initState() {
    super.initState();
    multipleThemeSettings = MultipleThemeSettings(
      selectableThemes: [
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
  String get title => 'TrDivider';

  @override
  String get description =>
      'Separador visual horizontal ou vertical estilizado com TrTheme. '
      'Alterne construtores, presets de estilo, espessura e contextos reais '
      'de interface para inspecionar o componente em uso.';

  @override
  String get nameObjectInDisplay => 'TrDivider';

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

  void _applyQuickPreset(_DividerQuickPreset preset) {
    selectedConstructor = preset.constructorName;
    _setAttribute('axis', preset.axis);
    _setAttribute('stylePreset', preset.stylePreset);
    _setAttribute('thickness', preset.thickness);
    _setAttribute('semanticsLabel', preset.semanticsLabel);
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
          'CenÃ¡rios prontos',
          style: ds.typography.titleSmall.copyWith(
            color: ds.colors.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: ds.spacing.xxs),
        Text(
          'Aplica combinaÃ§Ãµes reais de orientaÃ§Ã£o, estilo, acessibilidade e contexto.',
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

  Axis get _effectiveAxis {
    if (selectedConstructor == 'horizontal') {
      return Axis.horizontal;
    }
    if (selectedConstructor == 'vertical') {
      return Axis.vertical;
    }
    return _knob<Axis>('axis') ?? Axis.horizontal;
  }

  String? get _effectiveSemanticsLabel {
    final raw = _knob<String>('semanticsLabel');
    if (raw == null || raw.trim().isEmpty) {
      return null;
    }
    return raw;
  }

  TrDividerStyle? _resolveDividerStyle(TrTheme ds, Axis axis) {
    final preset =
        _knob<DividerStylePreset>('stylePreset') ??
        DividerStylePreset.inherited;
    final customThickness = _knob<num>('thickness')?.toDouble();

    if (preset == DividerStylePreset.inherited && customThickness == null) {
      return null;
    }

    final base = TrDividerStyle.inherit(ds, axis: axis);
    final presetStyle = switch (preset) {
      DividerStylePreset.inherited => base,
      DividerStylePreset.subtle => base.copyWith(
        color: ds.colors.outlineVariant,
        width: 1.0,
        padding: axis == Axis.horizontal
            ? EdgeInsets.symmetric(vertical: ds.spacing.xs)
            : EdgeInsets.symmetric(horizontal: ds.spacing.xs),
      ),
      DividerStylePreset.prominent => base.copyWith(
        color: ds.colors.outline,
        width: 2.0,
        padding: axis == Axis.horizontal
            ? EdgeInsets.symmetric(vertical: ds.spacing.sm)
            : EdgeInsets.symmetric(horizontal: ds.spacing.sm),
      ),
      DividerStylePreset.accent => base.copyWith(
        color: ds.colors.primary,
        width: 2.0,
        padding: axis == Axis.horizontal
            ? EdgeInsets.symmetric(vertical: ds.spacing.sm)
            : EdgeInsets.symmetric(horizontal: ds.spacing.sm),
      ),
      DividerStylePreset.destructive => base.copyWith(
        color: ds.colors.error,
        width: 1.5,
        padding: axis == Axis.horizontal
            ? EdgeInsets.symmetric(vertical: ds.spacing.sm)
            : EdgeInsets.symmetric(horizontal: ds.spacing.sm),
      ),
      DividerStylePreset.spaced => base.copyWith(
        color: ds.colors.outlineVariant,
        width: 1.0,
        padding: axis == Axis.horizontal
            ? EdgeInsets.symmetric(vertical: ds.spacing.md)
            : EdgeInsets.symmetric(horizontal: ds.spacing.md),
      ),
      DividerStylePreset.compact => base.copyWith(
        color: ds.colors.outlineVariant,
        width: 1.0,
        padding: EdgeInsets.zero,
      ),
    };

    if (customThickness != null) {
      return presetStyle.copyWith(width: customThickness);
    }
    return presetStyle;
  }

  TrDivider _buildActiveDivider(TrTheme ds) {
    final axis = _effectiveAxis;
    final style = _resolveDividerStyle(ds, axis);
    final semantics = _effectiveSemanticsLabel;

    if (selectedConstructor == 'horizontal') {
      return TrDivider.horizontal(style: style, semanticsLabel: semantics);
    }
    if (selectedConstructor == 'vertical') {
      return TrDivider.vertical(style: style, semanticsLabel: semantics);
    }
    return TrDivider(axis: axis, style: style, semanticsLabel: semantics);
  }

  Widget _buildSurfaceCard(TrTheme ds, {required Widget child}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: ds.colors.surface,
        borderRadius: ds.borderRadius.md,
        border: Border.all(color: ds.colors.outlineVariant),
      ),
      child: child,
    );
  }

  Widget _buildSettingsCardContext(
    TrTheme ds,
    TrDivider divider,
    bool isHorizontal,
  ) {
    final firstItem = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'NotificaÃ§Ãµes por e-mail',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: ds.typography.titleSmall.copyWith(
            color: ds.colors.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: ds.spacing.xxs),
        Text(
          'Resumo semanal de atividade da equipe.',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: ds.typography.bodySmall.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
      ],
    );

    final secondItem = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'VerificaÃ§Ã£o em duas etapas',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: ds.typography.titleSmall.copyWith(
            color: ds.colors.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: ds.spacing.xxs),
        Text(
          'Camada extra de seguranÃ§a no login.',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: ds.typography.bodySmall.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
      ],
    );

    return _buildSurfaceCard(
      ds,
      child: isHorizontal
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                firstItem,
                SizedBox(height: ds.spacing.xs),
                divider,
                SizedBox(height: ds.spacing.xs),
                secondItem,
              ],
            )
          : IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: firstItem),
                  divider,
                  Expanded(child: secondItem),
                ],
              ),
            ),
    );
  }

  Widget _buildOrderSummaryContext(
    TrTheme ds,
    TrDivider divider,
    bool isHorizontal,
  ) {
    final subtotalBlock = Row(
      children: [
        Expanded(
          child: Text(
            'Plano Equipe (mensal)',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: ds.typography.bodyMedium.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
        ),
        SizedBox(width: ds.spacing.sm),
        Text(
          'R\$ 189,00',
          style: ds.typography.bodyMedium.copyWith(color: ds.colors.onSurface),
        ),
      ],
    );

    final totalBlock = Row(
      children: [
        Expanded(
          child: Text(
            'Total a pagar',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: ds.typography.titleSmall.copyWith(
              color: ds.colors.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        SizedBox(width: ds.spacing.sm),
        Text(
          'R\$ 189,00',
          style: ds.typography.titleSmall.copyWith(
            color: ds.colors.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );

    return _buildSurfaceCard(
      ds,
      child: isHorizontal
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Resumo do pedido #4821',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: ds.typography.labelLarge.copyWith(
                    color: ds.colors.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: ds.spacing.sm),
                subtotalBlock,
                SizedBox(height: ds.spacing.xs),
                divider,
                SizedBox(height: ds.spacing.xs),
                totalBlock,
              ],
            )
          : IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Subtotal',
                          style: ds.typography.labelSmall.copyWith(
                            color: ds.colors.onSurfaceVariant,
                          ),
                        ),
                        Text(
                          'R\$ 189,00',
                          style: ds.typography.titleSmall.copyWith(
                            color: ds.colors.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ),
                  divider,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Total',
                          style: ds.typography.labelSmall.copyWith(
                            color: ds.colors.onSurfaceVariant,
                          ),
                        ),
                        Text(
                          'R\$ 189,00',
                          style: ds.typography.titleSmall.copyWith(
                            color: ds.colors.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildToolbarMetricsContext(
    TrTheme ds,
    TrDivider divider,
    bool isHorizontal,
  ) {
    Widget metricTile(String value, String label) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: ds.typography.titleMedium.copyWith(
              color: ds.colors.onSurface,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: ds.typography.bodySmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
        ],
      );
    }

    return _buildSurfaceCard(
      ds,
      child: isHorizontal
          ? Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                metricTile('128', 'Assinaturas ativas'),
                SizedBox(height: ds.spacing.xs),
                divider,
                SizedBox(height: ds.spacing.xs),
                metricTile('14', 'Pagamentos pendentes'),
              ],
            )
          : SizedBox(
              height: 52,
              child: Row(
                children: [
                  Expanded(child: metricTile('128', 'Ativos')),
                  divider,
                  Expanded(child: metricTile('14', 'Pendentes')),
                ],
              ),
            ),
    );
  }

  Widget _buildStandaloneContext(
    TrTheme ds,
    TrDivider divider,
    bool isHorizontal,
  ) {
    return _buildSurfaceCard(
      ds,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: ds.spacing.sm),
        child: isHorizontal
            ? Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'SeÃ§Ã£o superior',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: ds.typography.bodyMedium.copyWith(
                      color: ds.colors.onSurface,
                    ),
                  ),
                  divider,
                  Text(
                    'SeÃ§Ã£o inferior',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: ds.typography.bodyMedium.copyWith(
                      color: ds.colors.onSurface,
                    ),
                  ),
                ],
              )
            : SizedBox(
                height: 56,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Text(
                        'Esquerda',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: ds.typography.bodyMedium.copyWith(
                          color: ds.colors.onSurface,
                        ),
                      ),
                    ),
                    divider,
                    Flexible(
                      child: Text(
                        'Direita',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: ds.typography.bodyMedium.copyWith(
                          color: ds.colors.onSurface,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildContextSelector(
    TrTheme ds,
    DividerPresentationContext activeContext,
  ) {
    return Wrap(
      spacing: ds.spacing.xs,
      runSpacing: ds.spacing.xs,
      children: [
        for (final scenario in DividerPresentationContext.values)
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
    final isHorizontal = _effectiveAxis == Axis.horizontal;
    final effectiveTheme = _previewTheme ?? Theme.of(context);

    return Theme(
      data: effectiveTheme,
      child: Builder(
        builder: (previewContext) {
          final ds = TrTheme.of(previewContext);
          final divider = _buildActiveDivider(ds);

          return Scaffold(
            backgroundColor: ds.colors.background,
            body: ValueListenableBuilder<DividerPresentationContext>(
              valueListenable: _presentationContext,
              builder: (context, scenario, _) {
                final stage = switch (scenario) {
                  DividerPresentationContext.settingsCard =>
                    _buildSettingsCardContext(ds, divider, isHorizontal),
                  DividerPresentationContext.orderSummary =>
                    _buildOrderSummaryContext(ds, divider, isHorizontal),
                  DividerPresentationContext.toolbarMetrics =>
                    _buildToolbarMetricsContext(ds, divider, isHorizontal),
                  DividerPresentationContext.standalone =>
                    _buildStandaloneContext(ds, divider, isHorizontal),
                };

                return Center(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(ds.spacing.md),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 440),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _buildContextSelector(ds, scenario),
                          SizedBox(height: ds.spacing.sm),
                          stage,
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
