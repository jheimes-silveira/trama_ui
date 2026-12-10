import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';

/// Contextos reais de apresentação do [TrSkeleton] no preview interativo.
enum SkeletonPresentationContext {
  feed(
    label: 'Lista',
    caption: 'Simula carregamento de uma lista de pedidos com avatar e textos.',
  ),
  profile(
    label: 'Perfil',
    caption: 'Simula carregamento de cabeçalho de perfil com avatar e linhas.',
  ),
  productCard(
    label: 'Card',
    caption: 'Mantém proporções de imagem, título e preço durante o loading.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada do skeleton sobre superfície neutra.',
  );

  const SkeletonPresentationContext({
    required this.label,
    required this.caption,
  });

  /// Rótulo exibido no seletor de cenários.
  final String label;

  /// Legenda descritiva do cenário.
  final String caption;
}

class _SkeletonQuickPreset {
  const _SkeletonQuickPreset({
    required this.title,
    required this.enabled,
    required this.context,
  });

  final String title;
  final bool enabled;
  final SkeletonPresentationContext context;
}

const _quickPresets = <_SkeletonQuickPreset>[
  _SkeletonQuickPreset(
    title: 'Loading lista',
    enabled: true,
    context: SkeletonPresentationContext.feed,
  ),
  _SkeletonQuickPreset(
    title: 'Carregado lista',
    enabled: false,
    context: SkeletonPresentationContext.feed,
  ),
  _SkeletonQuickPreset(
    title: 'Loading card',
    enabled: true,
    context: SkeletonPresentationContext.productCard,
  ),
  _SkeletonQuickPreset(
    title: 'Perfil carregando',
    enabled: true,
    context: SkeletonPresentationContext.profile,
  ),
];

List<AttributeModel> _buildSkeletonAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description:
          'Quando verdadeiro, ativa o efeito pulsante do skeletonizer.',
      selectedValue: VariableOption(value: true),
    ),
  ];
}

/// Dados pré-processados para inicializar o Storybook do [TrSkeleton].
@immutable
class SkeletonStorybookPayload {
  /// Cria um [SkeletonStorybookPayload].
  const SkeletonStorybookPayload({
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
typedef SkeletonStorybookPayloadLoader =
    Future<SkeletonStorybookPayload> Function();

/// Carrega o payload do Storybook do [TrSkeleton].
@visibleForTesting
Future<SkeletonStorybookPayload> loadSkeletonStorybookPayload() async {
  return SkeletonStorybookPayload(
    lightTheme: TrTheme.light(),
    darkTheme: TrTheme.dark(),
    attributes: _buildSkeletonAttributes(),
  );
}

/// Aba Storybook interativa para o componente [TrSkeleton].
class SkeletonStorybookPage extends StatefulWidget {
  /// Cria uma [SkeletonStorybookPage].
  const SkeletonStorybookPage({
    super.key,
    @visibleForTesting this.payloadLoader,
  });

  /// Carregador opcional usado em testes para controlar o carregamento.
  @visibleForTesting
  final SkeletonStorybookPayloadLoader? payloadLoader;

  @override
  State<SkeletonStorybookPage> createState() => _SkeletonStorybookPageState();
}

class _SkeletonStorybookPageState extends State<SkeletonStorybookPage>
    with AutomaticKeepAliveClientMixin<SkeletonStorybookPage> {
  SkeletonStorybookPayload? _payload;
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
      final loader = widget.payloadLoader ?? loadSkeletonStorybookPayload;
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
      return const _SkeletonStorybookLoadingView();
    }

    if (_error != null) {
      return _SkeletonStorybookErrorView(
        onRetry: () => unawaited(_loadPayload()),
      );
    }

    return RepaintBoundary(
      key: const ValueKey<String>('skeleton-storybook-content'),
      child: _SkeletonStorybookContent(payload: _payload!),
    );
  }
}

class _SkeletonStorybookLoadingView extends StatelessWidget {
  const _SkeletonStorybookLoadingView();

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

class _SkeletonStorybookErrorView extends StatelessWidget {
  const _SkeletonStorybookErrorView({required this.onRetry});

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

class _SkeletonStorybookContent extends StatefulWidget {
  const _SkeletonStorybookContent({required this.payload});

  final SkeletonStorybookPayload payload;

  @override
  Storybook<_SkeletonStorybookContent> createState() =>
      _SkeletonStorybookContentState();
}

class _SkeletonStorybookContentState
    extends Storybook<_SkeletonStorybookContent>
    with TrStorybookThemeMixin<_SkeletonStorybookContent> {
  ThemeData? _previewTheme;

  final ValueNotifier<SkeletonPresentationContext> _presentationContext =
      ValueNotifier<SkeletonPresentationContext>(
        SkeletonPresentationContext.feed,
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
  String get title => 'TrSkeleton';

  @override
  String get description =>
      'Wrapper de skeletonizer para estados de loading que preservam o '
      'layout. Alterne enabled e contextos reais de interface para '
      'inspecionar o componente em uso.';

  @override
  String get nameObjectInDisplay => 'TrSkeleton';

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

  void _applyQuickPreset(_SkeletonQuickPreset preset) {
    _setAttribute('enabled', preset.enabled);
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
          'Aplica combinações reais de estado e contexto.',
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
    SkeletonPresentationContext activeContext,
  ) {
    return Wrap(
      spacing: ds.spacing.xs,
      runSpacing: ds.spacing.xs,
      children: <Widget>[
        for (final scenario in SkeletonPresentationContext.values)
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

  Widget _buildFeedContent(TrTheme ds, bool enabled) {
    return TrSkeleton(
      enabled: enabled,
      child: Column(
        children: List<Widget>.generate(
          3,
          (index) => Padding(
            padding: EdgeInsets.only(bottom: ds.spacing.sm),
            child: Row(
              children: <Widget>[
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: ds.colors.surfaceContainerHighest,
                    borderRadius: ds.borderRadius.sm,
                  ),
                ),
                SizedBox(width: ds.spacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Container(
                        width: 120,
                        height: 16,
                        color: ds.colors.surfaceVariant,
                      ),
                      SizedBox(height: ds.spacing.xs),
                      Container(
                        width: 80,
                        height: 12,
                        color: ds.colors.surfaceVariant,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileContent(TrTheme ds, bool enabled) {
    return TrSkeleton(
      enabled: enabled,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: ds.colors.surfaceContainerHighest,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: ds.spacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Container(
                      width: 140,
                      height: 18,
                      color: ds.colors.surfaceVariant,
                    ),
                    SizedBox(height: ds.spacing.xs),
                    Container(
                      width: 100,
                      height: 14,
                      color: ds.colors.surfaceVariant,
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: ds.spacing.md),
          Container(
            width: double.infinity,
            height: 16,
            color: ds.colors.surfaceVariant,
          ),
        ],
      ),
    );
  }

  Widget _buildCardContent(TrTheme ds, bool enabled) {
    return TrSkeleton(
      enabled: enabled,
      child: TrCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              height: 100,
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(ds.spacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Container(
                    width: 100,
                    height: 16,
                    color: ds.colors.surfaceVariant,
                  ),
                  SizedBox(height: ds.spacing.sm),
                  Container(
                    width: 60,
                    height: 14,
                    color: ds.colors.surfaceVariant,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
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

  @override
  Widget buildComponentWidget(BuildContext context) {
    final effectiveTheme = _previewTheme ?? Theme.of(context);

    return Theme(
      data: effectiveTheme,
      child: Builder(
        builder: (previewContext) {
          final ds = TrTheme.of(previewContext);
          final enabled = _knob<bool>('enabled') ?? true;

          return Scaffold(
            backgroundColor: ds.colors.background,
            body: ValueListenableBuilder<SkeletonPresentationContext>(
              valueListenable: _presentationContext,
              builder: (context, scenario, _) {
                final stage = switch (scenario) {
                  SkeletonPresentationContext.feed => _buildSurfaceCard(
                    ds,
                    child: _buildFeedContent(ds, enabled),
                  ),
                  SkeletonPresentationContext.profile => _buildSurfaceCard(
                    ds,
                    child: _buildProfileContent(ds, enabled),
                  ),
                  SkeletonPresentationContext.productCard => _buildSurfaceCard(
                    ds,
                    child: _buildCardContent(ds, enabled),
                  ),
                  SkeletonPresentationContext.standalone => _buildSurfaceCard(
                    ds,
                    child: _buildFeedContent(ds, enabled),
                  ),
                };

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
