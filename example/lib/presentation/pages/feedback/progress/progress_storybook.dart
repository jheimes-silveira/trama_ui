import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';

/// Todos os construtores disponíveis em [TrProgress]:
/// - `''`: construtor padrão `TrProgress(...)`
/// - `'linear'`: construtor nomeado `TrProgress.linear(...)`
/// - `'circular'`: construtor nomeado `TrProgress.circular(...)`
const _progressBuildersAll = <String>['', 'linear', 'circular'];

/// Apenas o construtor padrão `TrProgress(...)`, único que recebe `variant`.
const _progressBuilderDefaultOnly = <String>[''];

/// Construtores que aceitam `size` e `strokeWidth`.
const _progressBuildersCircular = <String>['', 'circular'];

/// Presets realistas de sobrescrita de [TrProgressStyle] derivados do [TrTheme].
enum ProgressStylePreset {
  /// Usa [TrProgressStyle.inherit] (sem sobrescrita, `style: null`).
  inherited,

  /// Cor semântica de sucesso (`ds.colors.success`).
  success,

  /// Cor semântica de aviso (`ds.colors.warning`) para cotas e limites.
  warning,

  /// Cor semântica de erro (`ds.colors.error`) para alertas críticos.
  error,

  /// Barra espessa (`height: 12`) com bordas sutis (`borderRadius.xs`).
  thickSharp,
}

/// Contextos reais de apresentação do [TrProgress] no preview interativo.
enum ProgressPresentationContext {
  fileUpload(
    label: 'Upload',
    caption: 'Comunica o envio de arquivos e anexos em tempo real.',
  ),
  storageQuota(
    label: 'Cota',
    caption: 'Mostra consumo de armazenamento ou limites do plano.',
  ),
  backgroundSync(
    label: 'Sincronização',
    caption: 'Indica processamento contínuo ou sincronização em segundo plano.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada do indicador sobre superfície neutra.',
  );

  const ProgressPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _ProgressQuickPreset {
  const _ProgressQuickPreset({
    required this.title,
    required this.constructorName,
    required this.variant,
    required this.indeterminate,
    required this.value,
    required this.size,
    required this.strokeWidth,
    required this.stylePreset,
    required this.semanticsLabel,
    required this.context,
  });

  final String title;
  final String constructorName;
  final TrProgressVariant variant;
  final bool indeterminate;
  final double value;
  final double? size;
  final double? strokeWidth;
  final ProgressStylePreset stylePreset;
  final String? semanticsLabel;
  final ProgressPresentationContext context;
}

const _quickPresets = <_ProgressQuickPreset>[
  _ProgressQuickPreset(
    title: 'Upload em 65%',
    constructorName: 'linear',
    variant: TrProgressVariant.linear,
    indeterminate: false,
    value: 0.65,
    size: 36,
    strokeWidth: 3.5,
    stylePreset: ProgressStylePreset.inherited,
    semanticsLabel: 'Upload do documento em 65%',
    context: ProgressPresentationContext.fileUpload,
  ),
  _ProgressQuickPreset(
    title: 'Cota quase cheia',
    constructorName: 'linear',
    variant: TrProgressVariant.linear,
    indeterminate: false,
    value: 0.90,
    size: 36,
    strokeWidth: 3.5,
    stylePreset: ProgressStylePreset.warning,
    semanticsLabel: 'Uso de armazenamento em 90%',
    context: ProgressPresentationContext.storageQuota,
  ),
  _ProgressQuickPreset(
    title: 'Meta concluída',
    constructorName: 'circular',
    variant: TrProgressVariant.circular,
    indeterminate: false,
    value: 1.0,
    size: 44,
    strokeWidth: 4.5,
    stylePreset: ProgressStylePreset.success,
    semanticsLabel: 'Configuração concluída',
    context: ProgressPresentationContext.standalone,
  ),
  _ProgressQuickPreset(
    title: 'Sincronizando (linear)',
    constructorName: 'linear',
    variant: TrProgressVariant.linear,
    indeterminate: true,
    value: 0.5,
    size: 36,
    strokeWidth: 3.5,
    stylePreset: ProgressStylePreset.inherited,
    semanticsLabel: 'Sincronizando registros com o servidor',
    context: ProgressPresentationContext.backgroundSync,
  ),
  _ProgressQuickPreset(
    title: 'Carregando (circular)',
    constructorName: 'circular',
    variant: TrProgressVariant.circular,
    indeterminate: true,
    value: 0.5,
    size: 32,
    strokeWidth: 3.0,
    stylePreset: ProgressStylePreset.inherited,
    semanticsLabel: 'Carregando dados',
    context: ProgressPresentationContext.backgroundSync,
  ),
];

List<AttributeModel> _buildProgressAttributes() {
  return <AttributeModel>[
    AttributeModel.enumType(
      name: 'variant',
      description:
          'Formato de renderização no construtor padrão TrProgress(...).',
      selectedValue: TrProgressVariant.linear,
      values: TrProgressVariant.values,
      builders: _progressBuilderDefaultOnly,
    ),
    AttributeModel(
      name: 'indeterminate',
      type: 'bool',
      description: 'Quando verdadeiro, envia value: null para ativar o modo indeterminado.',
      selectedValue: VariableOption(value: false),
      builders: _progressBuildersAll,
    ),
    AttributeModel(
      name: 'value',
      type: 'double',
      description:
          'Fração de progresso em [0.0, 1.0] (ignorada quando indeterminado).',
      selectedValue: VariableOption(value: 0.65),
      builders: _progressBuildersAll,
    ),
    AttributeModel(
      name: 'size',
      type: 'double',
      description: 'Diâmetro em pixels na variante circular (null usa style.circularSize).',
      selectedValue: VariableOption(value: 36.0),
      builders: _progressBuildersCircular,
    ),
    AttributeModel(
      name: 'strokeWidth',
      type: 'double',
      description: 'Espessura do traço na variante circular (null usa style.strokeWidth).',
      selectedValue: VariableOption(value: 3.5),
      builders: _progressBuildersCircular,
    ),
    AttributeModel.enumType(
      name: 'stylePreset',
      description: 'Sobrescrita opcional de TrProgressStyle derivada dos tokens de TrTheme.',
      selectedValue: ProgressStylePreset.inherited,
      values: ProgressStylePreset.values,
      builders: _progressBuildersAll,
    ),
    AttributeModel.string(
      name: 'semanticsLabel',
      description:
          'Rótulo acessível anunciado junto ao percentual em leitores de tela.',
      selectedValue: 'Upload do documento',
      canBeNull: true,
      builders: _progressBuildersAll,
    ),
  ];
}

/// Dados pré-processados em uma nova isolate para inicializar o Storybook
/// do [TrProgress] sem bloquear a thread principal de interface.
@immutable
class ProgressStorybookPayload {
  /// Cria um [ProgressStorybookPayload].
  const ProgressStorybookPayload({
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
typedef ProgressStorybookPayloadLoader =
    Future<ProgressStorybookPayload> Function();

({ThemeData lightTheme, ThemeData darkTheme})? _cachedThemes;
Future<({ThemeData lightTheme, ThemeData darkTheme})>? _inFlightThemesLoad;

/// Limpa o cache em memória do payload do Storybook (apenas para testes).
@visibleForTesting
void resetProgressStorybookPayloadCache() {
  _cachedThemes = null;
  _inFlightThemesLoad = null;
}

({ThemeData lightTheme, ThemeData darkTheme}) _prepareProgressThemes(void _) {
  return (lightTheme: TrTheme.light(), darkTheme: TrTheme.dark());
}

/// Carrega [ProgressStorybookPayload] em uma isolate separada via [compute].
@visibleForTesting
Future<ProgressStorybookPayload> loadProgressStorybookPayload() async {
  final cached = _cachedThemes;
  if (cached != null) {
    return ProgressStorybookPayload(
      lightTheme: cached.lightTheme,
      darkTheme: cached.darkTheme,
      attributes: _buildProgressAttributes(),
    );
  }

  final pending = _inFlightThemesLoad ??=
      compute<void, ({ThemeData lightTheme, ThemeData darkTheme})>(
        _prepareProgressThemes,
        null,
      );

  try {
    final themes = await pending;
    _cachedThemes = themes;
    return ProgressStorybookPayload(
      lightTheme: themes.lightTheme,
      darkTheme: themes.darkTheme,
      attributes: _buildProgressAttributes(),
    );
  } finally {
    if (identical(_inFlightThemesLoad, pending)) {
      _inFlightThemesLoad = null;
    }
  }
}

/// Aba Storybook interativa para o componente [TrProgress].
class ProgressStorybookPage extends StatefulWidget {
  /// Cria uma [ProgressStorybookPage].
  const ProgressStorybookPage({
    super.key,
    @visibleForTesting this.payloadLoader,
  });

  /// Carregador opcional usado em testes para controlar o ciclo de loading.
  @visibleForTesting
  final ProgressStorybookPayloadLoader? payloadLoader;

  @override
  State<ProgressStorybookPage> createState() => _ProgressStorybookPageState();
}

class _ProgressStorybookPageState extends State<ProgressStorybookPage>
    with AutomaticKeepAliveClientMixin<ProgressStorybookPage> {
  ProgressStorybookPayload? _payload;
  Object? _error;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    unawaited(_loadPayload());
  }

  Future<void> _loadPayload() async {
    setState(() {
      _error = null;
    });

    try {
      final loader = widget.payloadLoader ?? loadProgressStorybookPayload;
      final loaded = await loader();
      if (!mounted) {
        return;
      }
      setState(() {
        _payload = loaded;
      });
    } catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _error = error;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    if (_payload == null && _error == null) {
      return const _ProgressStorybookLoadingView();
    }

    if (_error != null) {
      return _ProgressStorybookErrorView(
        onRetry: () => unawaited(_loadPayload()),
      );
    }

    return _ProgressStorybookContent(payload: _payload!);
  }
}

class _ProgressStorybookLoadingView extends StatelessWidget {
  const _ProgressStorybookLoadingView();

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return ColoredBox(
      color: ds.colors.background,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            CircularProgressIndicator(color: ds.colors.primary),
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

class _ProgressStorybookErrorView extends StatelessWidget {
  const _ProgressStorybookErrorView({required this.onRetry});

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

class _ProgressStorybookContent extends StatefulWidget {
  const _ProgressStorybookContent({required this.payload});

  final ProgressStorybookPayload payload;

  @override
  Storybook<_ProgressStorybookContent> createState() =>
      _ProgressStorybookContentState();
}

class _ProgressStorybookContentState
    extends Storybook<_ProgressStorybookContent>
    with TrStorybookThemeMixin<_ProgressStorybookContent> {
  ThemeData? _previewTheme;

  final ValueNotifier<ProgressPresentationContext> _presentationContext =
      ValueNotifier<ProgressPresentationContext>(
        ProgressPresentationContext.fileUpload,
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
  String get title => 'TrProgress';

  @override
  String get description =>
      'Indicador de progresso linear ou circular nos modos determinado e '
      'indeterminado, com suporte a temas claro/escuro e acessibilidade WCAG.';

  @override
  String get nameObjectInDisplay => 'TrProgress';

  @override
  OnBuildExtraAttributesConfigCustom? get extraAttributesConfigCustom =>
      _buildExtraConfig;

  @override
  void onUpdateTheme(MultipleThemeSettings multipleThemeSettings) {
    setState(() {
      _previewTheme = null;
    });
  }

  TrProgressStyle? _resolveStyle(TrTheme ds, ProgressStylePreset preset) {
    return switch (preset) {
      ProgressStylePreset.inherited => null,
      ProgressStylePreset.success => TrProgressStyle.inherit(
        ds,
      ).copyWith(fillColor: ds.colors.success),
      ProgressStylePreset.warning => TrProgressStyle.inherit(
        ds,
      ).copyWith(fillColor: ds.colors.warning),
      ProgressStylePreset.error => TrProgressStyle.inherit(
        ds,
      ).copyWith(fillColor: ds.colors.error),
      ProgressStylePreset.thickSharp => TrProgressStyle.inherit(
        ds,
      ).copyWith(height: 12, borderRadius: ds.borderRadius.xs),
    };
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

  void _applyPreset(_ProgressQuickPreset preset) {
    selectedConstructor = preset.constructorName;
    _setAttribute('variant', preset.variant);
    _setAttribute('indeterminate', preset.indeterminate);
    _setAttribute('value', preset.value);
    _setAttribute('size', preset.size);
    _setAttribute('strokeWidth', preset.strokeWidth);
    _setAttribute('stylePreset', preset.stylePreset);
    _setAttribute('semanticsLabel', preset.semanticsLabel);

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
        SizedBox(height: ds.spacing.xs),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: _quickPresets.map((preset) {
            return InkWell(
              onTap: () => _applyPreset(preset),
              borderRadius: ds.borderRadius.sm,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ds.spacing.sm,
                  vertical: ds.spacing.xs,
                ),
                decoration: BoxDecoration(
                  color: ds.colors.surfaceContainerHighest,
                  borderRadius: ds.borderRadius.sm,
                  border: Border.all(color: ds.colors.outlineVariant),
                ),
                child: Text(
                  preset.title,
                  style: ds.typography.labelSmall.copyWith(
                    color: ds.colors.onSurface,
                  ),
                ),
              ),
            );
          }).toList(),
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
        builder: (themedContext) {
          final ds = TrTheme.of(themedContext);

          final variant =
              _knob<TrProgressVariant>('variant') ?? TrProgressVariant.linear;
          final indeterminate = _knob<bool>('indeterminate') ?? false;
          final rawValue = _knob<double>('value') ?? 0.65;
          final effectiveValue = indeterminate
              ? null
              : rawValue.clamp(0.0, 1.0);
          final rawSize = _knob<double>('size');
          final safeSize = (rawSize != null && rawSize > 0) ? rawSize : null;
          final rawStroke = _knob<double>('strokeWidth');
          final safeStroke = (rawStroke != null && rawStroke > 0)
              ? rawStroke
              : null;
          final stylePreset =
              _knob<ProgressStylePreset>('stylePreset') ??
              ProgressStylePreset.inherited;
          final semanticsLabel = _knob<String>('semanticsLabel');

          final style = _resolveStyle(ds, stylePreset);

          final Widget progressWidget = switch (selectedConstructor) {
            'linear' => TrProgress.linear(
              value: effectiveValue,
              style: style,
              semanticsLabel: semanticsLabel,
            ),
            'circular' => TrProgress.circular(
              value: effectiveValue,
              size: safeSize,
              strokeWidth: safeStroke,
              style: style,
              semanticsLabel: semanticsLabel,
            ),
            _ => TrProgress(
              value: effectiveValue,
              variant: variant,
              size: safeSize,
              strokeWidth: safeStroke,
              style: style,
              semanticsLabel: semanticsLabel,
            ),
          };

          final percentText = effectiveValue != null
              ? '${(effectiveValue * 100).round()}%'
              : 'Em andamento';

          return Scaffold(
            backgroundColor: ds.colors.background,
            body: Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(ds.spacing.md),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 440),
                  child: ValueListenableBuilder<ProgressPresentationContext>(
                    valueListenable: _presentationContext,
                    builder: (context, activeContext, _) {
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          Wrap(
                            spacing: ds.spacing.xs,
                            runSpacing: ds.spacing.xs,
                            alignment: WrapAlignment.center,
                            children: ProgressPresentationContext.values.map((
                              ctx,
                            ) {
                              final isSelected = ctx == activeContext;
                              return TrButton(
                                label: ctx.label,
                                variant: isSelected
                                    ? TrButtonVariant.primary
                                    : TrButtonVariant.outline,
                                onPressed: () =>
                                    _presentationContext.value = ctx,
                              );
                            }).toList(),
                          ),
                          SizedBox(height: ds.spacing.sm),
                          Text(
                            activeContext.caption,
                            style: ds.typography.bodySmall.copyWith(
                              color: ds.colors.onSurfaceVariant,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: ds.spacing.md),
                          _buildContextPreview(
                            ds: ds,
                            activeContext: activeContext,
                            progressWidget: progressWidget,
                            percentText: percentText,
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildContextPreview({
    required TrTheme ds,
    required ProgressPresentationContext activeContext,
    required Widget progressWidget,
    required String percentText,
  }) {
    return switch (activeContext) {
      ProgressPresentationContext.fileUpload => TrCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                TrIcon(TrIcons.upload, size: 18, color: ds.colors.primary),
                SizedBox(width: ds.spacing.xs),
                Expanded(
                  child: Text(
                    'relatorio_mensal.pdf',
                    style: ds.typography.titleSmall.copyWith(
                      color: ds.colors.onSurface,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(width: ds.spacing.sm),
                Text(
                  percentText,
                  style: ds.typography.labelMedium.copyWith(
                    color: ds.colors.primary,
                  ),
                ),
              ],
            ),
            SizedBox(height: ds.spacing.sm),
            Center(child: progressWidget),
          ],
        ),
      ),
      ProgressPresentationContext.storageQuota => TrCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    'Armazenamento do workspace',
                    style: ds.typography.titleSmall.copyWith(
                      color: ds.colors.onSurface,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(width: ds.spacing.sm),
                Text(
                  percentText,
                  style: ds.typography.labelSmall.copyWith(
                    color: ds.colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            SizedBox(height: ds.spacing.sm),
            Center(child: progressWidget),
            SizedBox(height: ds.spacing.xs),
            Text(
              'Plano Enterprise • Renovação dia 01',
              style: ds.typography.bodySmall.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
      ProgressPresentationContext.backgroundSync => TrCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'Sincronizando lançamentos financeiros',
              style: ds.typography.titleSmall.copyWith(
                color: ds.colors.onSurface,
              ),
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: ds.spacing.xs),
            Text(
              'Status: $percentText',
              style: ds.typography.bodySmall.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
            SizedBox(height: ds.spacing.sm),
            Center(child: progressWidget),
          ],
        ),
      ),
      ProgressPresentationContext.standalone => Container(
        padding: EdgeInsets.all(ds.spacing.xl),
        decoration: BoxDecoration(
          color: ds.colors.surface,
          borderRadius: ds.borderRadius.md,
          border: Border.all(color: ds.colors.outlineVariant),
        ),
        child: Center(child: progressWidget),
      ),
    };
  }
}
