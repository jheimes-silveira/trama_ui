import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';

/// Todos os construtores disponíveis em [TrCard]:
/// - `''`: construtor padrão `TrCard(...)`
/// - `'raw'`: construtor nomeado `TrCard.raw(...)`
const _cardBuildersAll = <String>['', 'raw'];

/// Apenas o construtor padrão `TrCard(...)`, que aceita `title`, `subtitle` e `image`.
const _cardBuilderDefaultOnly = <String>[''];

/// Presets realistas de sobrescrita de [TrCardStyle] derivados do [TrTheme].
enum CardStylePreset {
  /// Usa [TrCardStyle.inherit] (sem sobrescrita, `style: null`).
  inherited,

  /// Borda primária destacada (`primary`, 1.5px).
  accent,

  /// Superfície tonal suave (`surfaceVariant`) com raio amplo.
  tonal,

  /// Preenchimento reduzido (`spacing.sm`) para layouts densos.
  compact,

  /// Borda neutra reforçada com sombra mais evidente.
  elevated,

  /// Destaque semântico de alerta/erro (`error`).
  destructive,
}

/// Contextos reais de apresentação do [TrCard] no preview interativo.
enum CardPresentationContext {
  dashboard(
    label: 'Painel',
    caption:
        'Exibe um bloco de resumo ou ação rápida dentro de um painel de controle.',
  ),
  feed(
    label: 'Feed',
    caption:
        'Agrupa título, capa e resumo de um item em uma lista ou grade de conteúdo.',
  ),
  checkout(
    label: 'Checkout',
    caption:
        'Apresenta detalhes de plano ou resumo financeiro em um fluxo de assinatura.',
  ),
  standalone(
    label: 'Isolado',
    caption:
        'Visualização focada do card sobre superfície neutra para inspeção.',
  );

  const CardPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _CardQuickPreset {
  const _CardQuickPreset({
    required this.title,
    required this.constructorName,
    required this.cardTitle,
    required this.cardSubtitle,
    required this.bodyText,
    required this.showImage,
    required this.interactive,
    required this.flatElevation,
    required this.stylePreset,
    required this.semanticsLabel,
    required this.context,
  });

  final String title;
  final String constructorName;
  final String? cardTitle;
  final String? cardSubtitle;
  final String? bodyText;
  final bool showImage;
  final bool interactive;
  final bool flatElevation;
  final CardStylePreset stylePreset;
  final String? semanticsLabel;
  final CardPresentationContext context;
}

const _quickPresets = <_CardQuickPreset>[
  _CardQuickPreset(
    title: 'Plano Profissional',
    constructorName: '',
    cardTitle: 'Plano Profissional',
    cardSubtitle: 'Renovação automática em 15 de outubro',
    bodyText: 'R\$ 89,90 / mês • 5 assentos inclusos e suporte prioritário.',
    showImage: false,
    interactive: true,
    flatElevation: false,
    stylePreset: CardStylePreset.inherited,
    semanticsLabel: 'Abrir detalhes do Plano Profissional',
    context: CardPresentationContext.checkout,
  ),
  _CardQuickPreset(
    title: 'Artigo com capa',
    constructorName: '',
    cardTitle: 'Design Systems em Flutter',
    cardSubtitle: 'Leitura de 6 min • Publicado hoje',
    bodyText:
        'Como estruturar tokens de cor, tipografia e componentes reutilizáveis.',
    showImage: true,
    interactive: true,
    flatElevation: false,
    stylePreset: CardStylePreset.accent,
    semanticsLabel: 'Ler artigo Design Systems em Flutter',
    context: CardPresentationContext.feed,
  ),
  _CardQuickPreset(
    title: 'Ação rápida (raw)',
    constructorName: 'raw',
    cardTitle: null,
    cardSubtitle: null,
    bodyText: 'Autenticação em duas etapas ativa • Toque para gerenciar chaves.',
    showImage: false,
    interactive: true,
    flatElevation: false,
    stylePreset: CardStylePreset.compact,
    semanticsLabel: 'Gerenciar autenticação em duas etapas',
    context: CardPresentationContext.dashboard,
  ),
  _CardQuickPreset(
    title: 'Resumo flat',
    constructorName: '',
    cardTitle: 'Metas do trimestre',
    cardSubtitle: 'Atualizado há 10 minutos',
    bodyText: '128 pedidos hoje • Taxa de conversão em 4,8%.',
    showImage: false,
    interactive: false,
    flatElevation: true,
    stylePreset: CardStylePreset.tonal,
    semanticsLabel: null,
    context: CardPresentationContext.dashboard,
  ),
  _CardQuickPreset(
    title: 'Alerta crítico',
    constructorName: '',
    cardTitle: 'Pagamento pendente',
    cardSubtitle: 'Cartão final 4821 recusado',
    bodyText:
        'Atualize o método de pagamento para evitar a suspensão do acesso.',
    showImage: false,
    interactive: true,
    flatElevation: false,
    stylePreset: CardStylePreset.destructive,
    semanticsLabel: 'Resolver pagamento pendente',
    context: CardPresentationContext.standalone,
  ),
];

/// Constrói a lista de atributos editáveis do Storybook do [TrCard].
List<AttributeModel> _buildCardAttributes() {
  return <AttributeModel>[
    AttributeModel.string(
      name: 'title',
      description: 'Título exibido no topo do corpo (construtor padrão).',
      selectedValue: 'Plano Profissional',
      canBeNull: true,
      builders: _cardBuilderDefaultOnly,
    ),
    AttributeModel.string(
      name: 'subtitle',
      description: 'Subtítulo complementar abaixo de title (construtor padrão).',
      selectedValue: 'Renovação automática em 15 de outubro',
      canBeNull: true,
      builders: _cardBuilderDefaultOnly,
    ),
    AttributeModel.string(
      name: 'bodyText',
      description: 'Texto principal do corpo (child) do card.',
      selectedValue:
          'Inclui acesso ilimitado a projetos, suporte prioritário e 100 GB.',
      canBeNull: true,
      builders: _cardBuildersAll,
    ),
    AttributeModel(
      name: 'showImage',
      type: 'bool',
      selectedValue: VariableOption(value: false),
      builders: _cardBuilderDefaultOnly,
    ),
    AttributeModel(
      name: 'interactive',
      type: 'bool',
      selectedValue: VariableOption(value: true),
      builders: _cardBuildersAll,
    ),
    AttributeModel(
      name: 'flatElevation',
      type: 'bool',
      selectedValue: VariableOption(value: false),
      builders: _cardBuildersAll,
    ),
    AttributeModel.enumType(
      name: 'stylePreset',
      description:
          'Sobrescrita opcional de TrCardStyle derivada dos tokens de TrTheme.',
      selectedValue: CardStylePreset.inherited,
      values: CardStylePreset.values,
      builders: _cardBuildersAll,
    ),
    AttributeModel.string(
      name: 'semanticsLabel',
      description: 'Rótulo acessível opcional para leitores de tela.',
      selectedValue: null,
      canBeNull: true,
      builders: _cardBuildersAll,
    ),
  ];
}

/// Dados pré-processados em uma nova isolate para inicializar o Storybook
/// do [TrCard] sem bloquear a thread principal de interface.
@immutable
class CardStorybookPayload {
  /// Cria um [CardStorybookPayload].
  const CardStorybookPayload({
    required this.lightTheme,
    required this.darkTheme,
    required this.attributes,
  });

  /// Tema claro do [TrTheme].
  final ThemeData lightTheme;

  /// Tema escuro do [TrTheme].
  final ThemeData darkTheme;

  /// Atributos configuráveis do Storybook.
  final List<AttributeModel> attributes;
}

/// Assinatura de carregador assíncrono do payload do Storybook.
typedef CardStorybookPayloadLoader = Future<CardStorybookPayload> Function();

({ThemeData lightTheme, ThemeData darkTheme})? _cachedThemes;
Future<({ThemeData lightTheme, ThemeData darkTheme})>? _inFlightThemesLoad;

/// Limpa o cache em memória do payload do Storybook (apenas para testes).
@visibleForTesting
void resetCardStorybookPayloadCache() {
  _cachedThemes = null;
  _inFlightThemesLoad = null;
}

({ThemeData lightTheme, ThemeData darkTheme}) _prepareCardThemes(void _) {
  return (lightTheme: TrTheme.light(), darkTheme: TrTheme.dark());
}

/// Carrega [CardStorybookPayload] via [compute].
@visibleForTesting
Future<CardStorybookPayload> loadCardStorybookPayload() async {
  final cached = _cachedThemes;
  if (cached != null) {
    return CardStorybookPayload(
      lightTheme: cached.lightTheme,
      darkTheme: cached.darkTheme,
      attributes: _buildCardAttributes(),
    );
  }

  final pending = _inFlightThemesLoad ??= compute<
    void,
    ({ThemeData lightTheme, ThemeData darkTheme})
  >(_prepareCardThemes, null);

  try {
    final themes = await pending;
    _cachedThemes = themes;
    return CardStorybookPayload(
      lightTheme: themes.lightTheme,
      darkTheme: themes.darkTheme,
      attributes: _buildCardAttributes(),
    );
  } finally {
    if (identical(_inFlightThemesLoad, pending)) {
      _inFlightThemesLoad = null;
    }
  }
}

/// Aba Storybook interativa para o componente [TrCard].
class CardStorybookPage extends StatefulWidget {
  /// Cria uma [CardStorybookPage].
  const CardStorybookPage({
    super.key,
    @visibleForTesting this.payloadLoader,
  });

  /// Carregador opcional usado em testes.
  @visibleForTesting
  final CardStorybookPayloadLoader? payloadLoader;

  @override
  State<CardStorybookPage> createState() => _CardStorybookPageState();
}

class _CardStorybookPageState extends State<CardStorybookPage>
    with AutomaticKeepAliveClientMixin<CardStorybookPage> {
  CardStorybookPayload? _payload;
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
      await _waitForTransitionsIfNeeded();
      if (!mounted) return;

      final loader = widget.payloadLoader ?? loadCardStorybookPayload;
      final payload = await loader();
      if (!mounted) return;

      setState(() {
        _payload = payload;
        _isLoading = false;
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
      child = const _CardStorybookLoadingView(
        key: ValueKey<String>('card-storybook-loading'),
      );
    } else if (_error != null || _payload == null) {
      child = _CardStorybookErrorView(
        key: const ValueKey<String>('card-storybook-error'),
        onRetry: _loadPayload,
      );
    } else {
      child = RepaintBoundary(
        key: const ValueKey<String>('card-storybook-content'),
        child: _CardStorybookContent(payload: _payload!),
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

class _CardStorybookLoadingView extends StatelessWidget {
  const _CardStorybookLoadingView({super.key});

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
              semanticsLabel: 'Carregando Storybook do TrCard',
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

class _CardStorybookErrorView extends StatelessWidget {
  const _CardStorybookErrorView({super.key, required this.onRetry});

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

class _CardStorybookContent extends StatefulWidget {
  const _CardStorybookContent({required this.payload});

  final CardStorybookPayload payload;

  @override
  Storybook<_CardStorybookContent> createState() =>
      _CardStorybookContentState();
}

class _CardStorybookContentState extends Storybook<_CardStorybookContent>
    with TrStorybookThemeMixin<_CardStorybookContent> {
  ThemeData? _previewTheme;
  int _tapCount = 0;

  final ValueNotifier<CardPresentationContext> _presentationContext =
      ValueNotifier<CardPresentationContext>(
        CardPresentationContext.checkout,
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
  String get title => 'TrCard';

  @override
  String get description =>
      'Contêiner de superfície estruturado ou livre (TrCard.raw) com suporte a mídia, elevação e interatividade via TrTappable.';

  @override
  String get nameObjectInDisplay => 'TrCard';

  @override
  OnBuildExtraAttributesConfigCustom? get extraAttributesConfigCustom =>
      _buildExtraConfig;

  @override
  void onUpdateTheme(MultipleThemeSettings settings) {
    setState(() {
      _previewTheme = settings.selectedThemes.currentTheme();
    });
  }

  void _setAttr(String name, dynamic value) {
    final attr = attributes.firstWhere((a) => a.name == name);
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

  void _applyPreset(_CardQuickPreset preset) {
    selectedConstructor = preset.constructorName;
    _setAttr('title', preset.cardTitle);
    _setAttr('subtitle', preset.cardSubtitle);
    _setAttr('bodyText', preset.bodyText);
    _setAttr('showImage', preset.showImage);
    _setAttr('interactive', preset.interactive);
    _setAttr('flatElevation', preset.flatElevation);
    _setAttr('stylePreset', preset.stylePreset);
    _setAttr('semanticsLabel', preset.semanticsLabel);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  TrCardStyle? _resolveStyle(TrTheme ds, CardStylePreset preset) {
    final base = TrCardStyle.inherit(ds);
    return switch (preset) {
      CardStylePreset.inherited => null,
      CardStylePreset.accent => base.copyWith(
        borderColor: ds.colors.primary,
        borderWidth: 1.5,
      ),
      CardStylePreset.tonal => base.copyWith(
        backgroundColor: ds.colors.surfaceVariant,
        borderRadius: ds.borderRadius.lg,
      ),
      CardStylePreset.compact => base.copyWith(
        padding: EdgeInsets.all(ds.spacing.sm),
      ),
      CardStylePreset.elevated => base.copyWith(
        borderColor: ds.colors.outline,
        shadows: <BoxShadow>[ds.shadows.md],
      ),
      CardStylePreset.destructive => base.copyWith(
        borderColor: ds.colors.error,
        borderWidth: 1.5,
      ),
    };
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
        SizedBox(height: ds.spacing.xs),
        Wrap(
          spacing: ds.spacing.xs,
          runSpacing: ds.spacing.xs,
          children: _quickPresets.map((preset) {
            return _PresetChip(
              label: preset.title,
              onTap: () => _applyPreset(preset),
            );
          }).toList(),
        ),
      ],
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    final activeTheme = _previewTheme ?? Theme.of(context);

    return Theme(
      data: activeTheme,
      child: Builder(
        builder: (themedContext) {
          final ds = TrTheme.of(themedContext);
          final cardWidget = _buildTargetCard(ds);

          return Scaffold(
            backgroundColor: ds.colors.background,
            body: ValueListenableBuilder<CardPresentationContext>(
              valueListenable: _presentationContext,
              builder: (context, presentation, _) {
                return Center(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(ds.spacing.md),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 460),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          _ContextSelectorBar(
                            selected: presentation,
                            onSelected: (next) {
                              _presentationContext.value = next;
                            },
                            ds: ds,
                          ),
                          SizedBox(height: ds.spacing.xs),
                          Text(
                            presentation.caption,
                            style: ds.typography.bodySmall.copyWith(
                              color: ds.colors.onSurfaceVariant,
                            ),
                          ),
                          SizedBox(height: ds.spacing.md),
                          _buildContextualFrame(
                            presentation: presentation,
                            card: cardWidget,
                            ds: ds,
                          ),
                          if (_knob<bool>('interactive') ?? false) ...<Widget>[
                            SizedBox(height: ds.spacing.sm),
                            Text(
                              'Interações registradas: $_tapCount',
                              style: ds.typography.labelSmall.copyWith(
                                color: ds.colors.onSurfaceVariant,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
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

  Widget _buildTargetCard(TrTheme ds) {
    final isRaw = selectedConstructor == 'raw';
    final rawTitle = _knob<String>('title');
    final rawSubtitle = _knob<String>('subtitle');
    final rawBody = _knob<String>('bodyText');
    final showImage = _knob<bool>('showImage') ?? false;
    final interactive = _knob<bool>('interactive') ?? false;
    final flatElevation = _knob<bool>('flatElevation') ?? false;
    final stylePreset =
        _knob<CardStylePreset>('stylePreset') ?? CardStylePreset.inherited;
    final rawSemantics = _knob<String>('semanticsLabel');

    final titleText = (rawTitle != null && rawTitle.isNotEmpty)
        ? rawTitle
        : null;
    final subtitleText = (rawSubtitle != null && rawSubtitle.isNotEmpty)
        ? rawSubtitle
        : null;
    final bodyText = (rawBody != null && rawBody.isNotEmpty) ? rawBody : null;
    final semanticsLabel = (rawSemantics != null && rawSemantics.isNotEmpty)
        ? rawSemantics
        : null;

    final resolvedStyle = _resolveStyle(ds, stylePreset);
    final VoidCallback? onTap = interactive
        ? () => setState(() => _tapCount++)
        : null;
    final double? elevation = flatElevation ? 0 : null;

    if (isRaw) {
      return TrCard.raw(
        onTap: onTap,
        elevation: elevation,
        style: resolvedStyle,
        semanticsLabel: semanticsLabel,
        child: Row(
          children: <Widget>[
            TrIcon(TrIcons.lightning, color: ds.colors.primary),
            SizedBox(width: ds.spacing.sm),
            Expanded(
              child: Text(
                bodyText ?? 'Conteúdo livre em TrCard.raw',
                style: ds.typography.bodyMedium.copyWith(
                  color: ds.colors.onSurface,
                ),
              ),
            ),
          ],
        ),
      );
    }

    // Garante o assert do TrCard caso todos os campos fiquem vazios/nulos.
    final hasAnySlot =
        titleText != null ||
        subtitleText != null ||
        showImage ||
        bodyText != null;

    return TrCard(
      image: showImage
          ? Container(
              height: 112,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: <Color>[
                    ds.colors.primaryContainer,
                    ds.colors.secondaryContainer,
                  ],
                ),
              ),
              alignment: Alignment.center,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  TrIcon(
                    TrIcons.image,
                    size: 24,
                    color: ds.colors.onPrimaryContainer,
                  ),
                  SizedBox(width: ds.spacing.xs),
                  Text(
                    'Capa do Card',
                    style: ds.typography.labelLarge.copyWith(
                      color: ds.colors.onPrimaryContainer,
                    ),
                  ),
                ],
              ),
            )
          : null,
      title: titleText != null ? Text(titleText) : null,
      subtitle: subtitleText != null ? Text(subtitleText) : null,
      onTap: onTap,
      elevation: elevation,
      style: resolvedStyle,
      semanticsLabel: semanticsLabel,
      child: bodyText != null
          ? Text(
              bodyText,
              style: ds.typography.bodyMedium.copyWith(
                color: ds.colors.onSurface,
              ),
            )
          : (!hasAnySlot
                ? Text(
                    'Card vazio',
                    style: ds.typography.bodyMedium.copyWith(
                      color: ds.colors.onSurfaceVariant,
                    ),
                  )
                : null),
    );
  }

  /// Importante: os wrappers de contexto usam apenas Container/DecoratedBox
  /// (nunca TrCard) para manter find.byType(TrCard) == 1 no preview.
  Widget _buildContextualFrame({
    required CardPresentationContext presentation,
    required Widget card,
    required TrTheme ds,
  }) {
    switch (presentation) {
      case CardPresentationContext.standalone:
        return card;
      case CardPresentationContext.dashboard:
        return Container(
          padding: EdgeInsets.all(ds.spacing.md),
          decoration: BoxDecoration(
            color: ds.colors.surfaceVariant,
            borderRadius: ds.borderRadius.md,
            border: Border.all(color: ds.colors.outlineVariant),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Expanded(
                    child: Text(
                      'Visão geral da conta',
                      style: ds.typography.labelLarge.copyWith(
                        color: ds.colors.onSurface,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Text(
                    'Hoje',
                    style: ds.typography.labelSmall.copyWith(
                      color: ds.colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              SizedBox(height: ds.spacing.sm),
              card,
            ],
          ),
        );
      case CardPresentationContext.feed:
        return Container(
          padding: EdgeInsets.all(ds.spacing.md),
          decoration: BoxDecoration(
            color: ds.colors.surfaceVariant,
            borderRadius: ds.borderRadius.md,
            border: Border.all(color: ds.colors.outlineVariant),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Text(
                'Publicações recentes',
                style: ds.typography.labelLarge.copyWith(
                  color: ds.colors.onSurface,
                ),
              ),
              SizedBox(height: ds.spacing.sm),
              card,
              SizedBox(height: ds.spacing.sm),
              Text(
                'Mostrando 1 de 12 itens',
                style: ds.typography.labelSmall.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        );
      case CardPresentationContext.checkout:
        return Container(
          padding: EdgeInsets.all(ds.spacing.md),
          decoration: BoxDecoration(
            color: ds.colors.surfaceVariant,
            borderRadius: ds.borderRadius.md,
            border: Border.all(color: ds.colors.outlineVariant),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Text(
                'Etapa 2 de 3 • Revise sua assinatura',
                style: ds.typography.labelMedium.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
              SizedBox(height: ds.spacing.sm),
              card,
            ],
          ),
        );
    }
  }

  @override
  String updatePreviewCode(
    List<AttributeModel> attributes, {
    int level = 1,
    String? newNameClass,
    required String selectedConstructor,
  }) {
    super.updatePreviewCode(
      attributes,
      level: level,
      newNameClass: newNameClass,
      selectedConstructor: selectedConstructor,
    );
    final isRaw = selectedConstructor == 'raw';
    final titleVal = _knob<String>('title');
    final subtitleVal = _knob<String>('subtitle');
    final bodyVal = _knob<String>('bodyText');
    final showImage = _knob<bool>('showImage') ?? false;
    final interactive = _knob<bool>('interactive') ?? false;
    final flatElevation = _knob<bool>('flatElevation') ?? false;
    final stylePreset =
        _knob<CardStylePreset>('stylePreset') ?? CardStylePreset.inherited;
    final semantics = _knob<String>('semanticsLabel');

    final lines = <String>[];
    final constructorHeader = isRaw ? 'TrCard.raw(' : 'TrCard(';
    lines.add(constructorHeader);

    if (!isRaw) {
      if (showImage) {
        lines.add('  image: const Placeholder(fallbackHeight: 112),');
      }
      if (titleVal != null && titleVal.isNotEmpty) {
        lines.add("  title: const Text('$titleVal'),");
      }
      if (subtitleVal != null && subtitleVal.isNotEmpty) {
        lines.add("  subtitle: const Text('$subtitleVal'),");
      }
    }

    if (interactive) {
      lines.add('  onTap: () {},');
    }
    if (flatElevation) {
      lines.add('  elevation: 0,');
    }
    if (stylePreset != CardStylePreset.inherited) {
      lines.add(
        '  style: TrCardStyle.inherit(TrTheme.of(context)), // preset: ${stylePreset.name}',
      );
    }
    if (semantics != null && semantics.isNotEmpty) {
      lines.add("  semanticsLabel: '$semantics',");
    }

    final effectiveBody = (bodyVal != null && bodyVal.isNotEmpty)
        ? bodyVal
        : (isRaw ? 'Conteúdo livre em TrCard.raw' : null);
    if (effectiveBody != null) {
      lines.add("  child: const Text('$effectiveBody'),");
    }

    lines.add(')');
    return lines.join('\n');
  }
}

class _ContextSelectorBar extends StatelessWidget {
  const _ContextSelectorBar({
    required this.selected,
    required this.onSelected,
    required this.ds,
  });

  final CardPresentationContext selected;
  final ValueChanged<CardPresentationContext> onSelected;
  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: ds.spacing.xs,
      runSpacing: ds.spacing.xs,
      children: CardPresentationContext.values.map((ctx) {
        final isSelected = ctx == selected;
        return GestureDetector(
          onTap: () => onSelected(ctx),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: ds.spacing.sm,
              vertical: ds.spacing.xxs,
            ),
            decoration: BoxDecoration(
              color: isSelected ? ds.colors.primary : ds.colors.surface,
              borderRadius: ds.borderRadius.full,
              border: Border.all(
                color: isSelected
                    ? ds.colors.primary
                    : ds.colors.outlineVariant,
              ),
            ),
            child: Text(
              ctx.label,
              style: ds.typography.labelSmall.copyWith(
                color: isSelected ? ds.colors.onPrimary : ds.colors.onSurface,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _PresetChip extends StatelessWidget {
  const _PresetChip({
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return InkWell(
      onTap: onTap,
      borderRadius: ds.borderRadius.full,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: ds.spacing.sm,
          vertical: ds.spacing.xxs,
        ),
        decoration: BoxDecoration(
          color: ds.colors.surface,
          borderRadius: ds.borderRadius.full,
          border: Border.all(color: ds.colors.outlineVariant),
        ),
        child: Text(
          label,
          style: ds.typography.labelSmall.copyWith(
            color: ds.colors.onSurface,
          ),
        ),
      ),
    );
  }
}
