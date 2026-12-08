import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';

/// Todos os construtores disponíveis em [TrAlert]:
/// - `''`: construtor padrão `TrAlert(...)`
/// - `'destructive'`: construtor nomeado `TrAlert.destructive(...)`
/// - `'warning'`: construtor nomeado `TrAlert.warning(...)`
/// - `'success'`: construtor nomeado `TrAlert.success(...)`
const _alertBuildersAll = <String>['', 'destructive', 'warning', 'success'];

/// Apenas o construtor padrão `TrAlert(...)`, único que recebe `variant`.
const _alertBuilderDefaultOnly = <String>[''];

/// Presets de ícone inicial para o slot [TrAlert.icon].
enum AlertIconPreset {
  /// Usa o ícone semântico padrão da variante (`icon: null`).
  semanticDefault,

  /// Ícone de notificação (`TrIcons.notifications`).
  notifications,

  /// Ícone de aviso (`TrIcons.warning`).
  warning,

  /// Ícone de informação (`TrIcons.info`).
  info,

  /// Ícone de confirmação (`TrIcons.checkCircle`).
  checkCircle,
}

/// Presets realistas de sobrescrita de [TrAlertStyle] derivados do [TrTheme].
enum AlertStylePreset {
  /// Usa [TrAlertStyle.inherit] (sem sobrescrita, `style: null`).
  inherited,

  /// Espaçamento interno reduzido e sem borda para cards densos.
  compact,

  /// Mantém o padding padrão, removendo a borda externa (`borderWidth: 0`).
  borderless,

  /// Borda reforçada (`2.0`) e ícone ampliado (`24.0`) para maior destaque.
  prominentBorder,

  /// Cantos mais arredondados (`theme.borderRadius.lg`).
  roundedLarge,
}

/// Contextos reais de apresentação do [TrAlert] no preview interativo.
enum AlertPresentationContext {
  checkoutForm(
    label: 'Checkout',
    caption:
        'Exibe validação ou recusa de pagamento no topo do fluxo de compra.',
  ),
  securitySettings(
    label: 'Segurança',
    caption:
        'Comunica alertas preventivos de certificado, sessão ou permissões.',
  ),
  operationsDashboard(
    label: 'Operações',
    caption:
        'Informa sincronizações concluídas ou janelas de manutenção no painel.',
  ),
  standalone(
    label: 'Isolado',
    caption:
        'Visualização focada do alerta sobre superfície neutra para inspeção.',
  );

  const AlertPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _AlertQuickPreset {
  const _AlertQuickPreset({
    required this.title,
    required this.constructorName,
    required this.variant,
    required this.alertTitle,
    required this.alertSubtitle,
    required this.iconPreset,
    required this.stylePreset,
    required this.semanticsLabel,
    required this.context,
  });

  final String title;
  final String constructorName;
  final TrAlertVariant variant;
  final String alertTitle;
  final String? alertSubtitle;
  final AlertIconPreset iconPreset;
  final AlertStylePreset stylePreset;
  final String? semanticsLabel;
  final AlertPresentationContext context;
}

const _quickPresets = <_AlertQuickPreset>[
  _AlertQuickPreset(
    title: 'Erro de pagamento',
    constructorName: 'destructive',
    variant: TrAlertVariant.destructive,
    alertTitle: 'Pagamento não autorizado',
    alertSubtitle:
        'A operadora recusou o cartão final 4821. Tente outro meio de pagamento.',
    iconPreset: AlertIconPreset.semanticDefault,
    stylePreset: AlertStylePreset.inherited,
    semanticsLabel: 'Erro: pagamento não autorizado no cartão final 4821.',
    context: AlertPresentationContext.checkoutForm,
  ),
  _AlertQuickPreset(
    title: 'Certificado expirando',
    constructorName: 'warning',
    variant: TrAlertVariant.warning,
    alertTitle: 'Certificado digital próximo do vencimento',
    alertSubtitle:
        'Envie o novo arquivo .pfx em até 5 dias úteis para evitar bloqueio fiscal.',
    iconPreset: AlertIconPreset.warning,
    stylePreset: AlertStylePreset.inherited,
    semanticsLabel: null,
    context: AlertPresentationContext.securitySettings,
  ),
  _AlertQuickPreset(
    title: 'Sincronização concluída',
    constructorName: 'success',
    variant: TrAlertVariant.success,
    alertTitle: 'Integração sincronizada com sucesso',
    alertSubtitle: '142 pedidos foram importados e conciliados sem divergências.',
    iconPreset: AlertIconPreset.semanticDefault,
    stylePreset: AlertStylePreset.inherited,
    semanticsLabel: null,
    context: AlertPresentationContext.operationsDashboard,
  ),
  _AlertQuickPreset(
    title: 'Manutenção programada',
    constructorName: '',
    variant: TrAlertVariant.default_,
    alertTitle: 'Janela de manutenção no domingo',
    alertSubtitle:
        'Das 02h às 04h (BRT), relatórios em lote podem apresentar fila temporária.',
    iconPreset: AlertIconPreset.notifications,
    stylePreset: AlertStylePreset.roundedLarge,
    semanticsLabel: null,
    context: AlertPresentationContext.operationsDashboard,
  ),
  _AlertQuickPreset(
    title: 'Compacto sem borda',
    constructorName: '',
    variant: TrAlertVariant.default_,
    alertTitle: 'Alterações salvas automaticamente',
    alertSubtitle: null,
    iconPreset: AlertIconPreset.checkCircle,
    stylePreset: AlertStylePreset.compact,
    semanticsLabel: null,
    context: AlertPresentationContext.standalone,
  ),
];

/// Constrói a lista de atributos editáveis do Storybook do [TrAlert].
List<AttributeModel> _buildAlertAttributes() {
  return [
    AttributeModel.string(
      name: 'title',
      description: 'Título principal exibido no alerta.',
      selectedValue: 'Pagamento não autorizado',
      builders: _alertBuildersAll,
    ),
    AttributeModel.string(
      name: 'subtitle',
      description: 'Texto complementar opcional exibido abaixo do título.',
      selectedValue:
          'A operadora recusou o cartão final 4821. Verifique o limite ou tente Pix.',
      canBeNull: true,
      builders: _alertBuildersAll,
    ),
    AttributeModel.enumType(
      name: 'variant',
      description: 'Variante semântica no construtor padrão TrAlert(...).',
      selectedValue: TrAlertVariant.destructive,
      values: TrAlertVariant.values,
      builders: _alertBuilderDefaultOnly,
    ),
    AttributeModel.enumType(
      name: 'iconPreset',
      description: 'Sobrescrita opcional do ícone inicial (slot icon).',
      selectedValue: AlertIconPreset.semanticDefault,
      values: AlertIconPreset.values,
      builders: _alertBuildersAll,
    ),
    AttributeModel.enumType(
      name: 'stylePreset',
      description:
          'Sobrescrita opcional de TrAlertStyle derivada dos tokens de TrTheme.',
      selectedValue: AlertStylePreset.inherited,
      values: AlertStylePreset.values,
      builders: _alertBuildersAll,
    ),
    AttributeModel.string(
      name: 'semanticsLabel',
      description:
          'Rótulo explícito opcional para anúncio em Semantics(liveRegion: true).',
      selectedValue: null,
      canBeNull: true,
      builders: _alertBuildersAll,
    ),
  ];
}

/// Dados pré-processados em uma nova isolate para inicializar o Storybook
/// do [TrAlert] sem bloquear a thread principal de interface.
@immutable
class AlertStorybookPayload {
  /// Cria um [AlertStorybookPayload].
  const AlertStorybookPayload({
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
typedef AlertStorybookPayloadLoader = Future<AlertStorybookPayload> Function();

({ThemeData lightTheme, ThemeData darkTheme})? _cachedThemes;
Future<({ThemeData lightTheme, ThemeData darkTheme})>? _inFlightThemesLoad;

/// Limpa o cache em memória do payload do Storybook (apenas para testes).
@visibleForTesting
void resetAlertStorybookPayloadCache() {
  _cachedThemes = null;
  _inFlightThemesLoad = null;
}

({ThemeData lightTheme, ThemeData darkTheme}) _prepareAlertThemes(void _) {
  return (lightTheme: TrTheme.light(), darkTheme: TrTheme.dark());
}

/// Carrega [AlertStorybookPayload] em uma isolate separada via [compute].
@visibleForTesting
Future<AlertStorybookPayload> loadAlertStorybookPayload() async {
  final cached = _cachedThemes;
  if (cached != null) {
    return AlertStorybookPayload(
      lightTheme: cached.lightTheme,
      darkTheme: cached.darkTheme,
      attributes: _buildAlertAttributes(),
    );
  }

  final pending = _inFlightThemesLoad ??= compute<
    void,
    ({ThemeData lightTheme, ThemeData darkTheme})
  >(_prepareAlertThemes, null);

  try {
    final themes = await pending;
    _cachedThemes = themes;
    return AlertStorybookPayload(
      lightTheme: themes.lightTheme,
      darkTheme: themes.darkTheme,
      attributes: _buildAlertAttributes(),
    );
  } finally {
    if (identical(_inFlightThemesLoad, pending)) {
      _inFlightThemesLoad = null;
    }
  }
}

/// Aba Storybook interativa para o componente [TrAlert].
class AlertStorybookPage extends StatefulWidget {
  /// Cria uma [AlertStorybookPage].
  const AlertStorybookPage({
    super.key,
    @visibleForTesting this.payloadLoader,
  });

  /// Carregador opcional usado em testes para controlar o ciclo de loading.
  @visibleForTesting
  final AlertStorybookPayloadLoader? payloadLoader;

  @override
  State<AlertStorybookPage> createState() => _AlertStorybookPageState();
}

class _AlertStorybookPageState extends State<AlertStorybookPage>
    with AutomaticKeepAliveClientMixin<AlertStorybookPage> {
  AlertStorybookPayload? _payload;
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

  Future<void> _loadPayload() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final loader = widget.payloadLoader ?? loadAlertStorybookPayload;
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

    if (_isLoading) {
      return const _AlertStorybookLoadingView();
    }

    if (_error != null || _payload == null) {
      return _AlertStorybookErrorView(
        onRetry: () => unawaited(_loadPayload()),
      );
    }

    return _AlertStorybookContent(payload: _payload!);
  }
}

class _AlertStorybookLoadingView extends StatelessWidget {
  const _AlertStorybookLoadingView();

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return ColoredBox(
      color: ds.colors.background,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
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

class _AlertStorybookErrorView extends StatelessWidget {
  const _AlertStorybookErrorView({required this.onRetry});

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

class _AlertStorybookContent extends StatefulWidget {
  const _AlertStorybookContent({required this.payload});

  final AlertStorybookPayload payload;

  @override
  Storybook<_AlertStorybookContent> createState() =>
      _AlertStorybookContentState();
}

class _AlertStorybookContentState extends Storybook<_AlertStorybookContent>
    with TrStorybookThemeMixin<_AlertStorybookContent> {
  ThemeData? _previewTheme;

  final ValueNotifier<AlertPresentationContext> _presentationContext =
      ValueNotifier<AlertPresentationContext>(
        AlertPresentationContext.checkoutForm,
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
  String get title => 'TrAlert';

  @override
  String get description =>
      'Banner de feedback contextual com variantes semânticas, ícones TrIcons '
      'e anúncio automático via Semantics(liveRegion: true).';

  @override
  String get nameObjectInDisplay => 'TrAlert';

  @override
  OnBuildExtraAttributesConfigCustom? get extraAttributesConfigCustom =>
      _buildExtraConfig;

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
        SizedBox(height: ds.spacing.xs),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final preset in _quickPresets)
              _StorybookPresetChip(
                label: preset.title,
                onTap: () => _applyPreset(preset),
              ),
          ],
        ),
      ],
    );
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

  void _applyPreset(_AlertQuickPreset preset) {
    selectedConstructor = preset.constructorName;
    _setAttribute('title', preset.alertTitle);
    _setAttribute('subtitle', preset.alertSubtitle);
    _setAttribute('variant', preset.variant);
    _setAttribute('iconPreset', preset.iconPreset);
    _setAttribute('stylePreset', preset.stylePreset);
    _setAttribute('semanticsLabel', preset.semanticsLabel);

    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  @override
  void onUpdateTheme(MultipleThemeSettings multipleThemeSettings) {
    setState(() {
      _previewTheme = multipleThemeSettings.selectedThemes.currentTheme();
    });
  }

  TrAlertVariant _effectiveVariant() {
    return switch (selectedConstructor) {
      'destructive' => TrAlertVariant.destructive,
      'warning' => TrAlertVariant.warning,
      'success' => TrAlertVariant.success,
      _ => _knob<TrAlertVariant>('variant') ?? TrAlertVariant.default_,
    };
  }

  Widget? _resolveIcon(AlertIconPreset preset) {
    return switch (preset) {
      AlertIconPreset.semanticDefault => null,
      AlertIconPreset.notifications => const TrIcon(TrIcons.notifications),
      AlertIconPreset.warning => const TrIcon(TrIcons.warning),
      AlertIconPreset.info => const TrIcon(TrIcons.info),
      AlertIconPreset.checkCircle => const TrIcon(TrIcons.checkCircle),
    };
  }

  TrAlertStyle? _resolveStyle(
    TrTheme ds,
    TrAlertVariant variant,
    AlertStylePreset preset,
  ) {
    final base = TrAlertStyle.inherit(ds, variant: variant);
    return switch (preset) {
      AlertStylePreset.inherited => null,
      AlertStylePreset.compact => base.copyWith(
        borderWidth: 0,
        padding: EdgeInsets.symmetric(
          horizontal: ds.spacing.sm,
          vertical: ds.spacing.xs,
        ),
      ),
      AlertStylePreset.borderless => base.copyWith(borderWidth: 0),
      AlertStylePreset.prominentBorder => base.copyWith(
        borderWidth: 2.0,
        iconSize: 24.0,
      ),
      AlertStylePreset.roundedLarge => base.copyWith(
        borderRadius: ds.borderRadius.lg,
      ),
    };
  }

  Widget _buildTargetAlert(TrTheme ds) {
    final titleText = _knob<String>('title') ?? '';
    final subtitleText = _knob<String>('subtitle');
    final variant = _effectiveVariant();
    final iconPreset =
        _knob<AlertIconPreset>('iconPreset') ?? AlertIconPreset.semanticDefault;
    final stylePreset =
        _knob<AlertStylePreset>('stylePreset') ?? AlertStylePreset.inherited;
    final semanticsLabel = _knob<String>('semanticsLabel');

    final icon = _resolveIcon(iconPreset);
    final style = _resolveStyle(ds, variant, stylePreset);
    final subtitleWidget = (subtitleText != null && subtitleText.isNotEmpty)
        ? Text(subtitleText)
        : null;
    final effectiveSemantics =
        (semanticsLabel != null && semanticsLabel.trim().isNotEmpty)
        ? semanticsLabel
        : null;

    return switch (selectedConstructor) {
      'destructive' => TrAlert.destructive(
        title: Text(titleText),
        subtitle: subtitleWidget,
        icon: icon,
        style: style,
        semanticsLabel: effectiveSemantics,
      ),
      'warning' => TrAlert.warning(
        title: Text(titleText),
        subtitle: subtitleWidget,
        icon: icon,
        style: style,
        semanticsLabel: effectiveSemantics,
      ),
      'success' => TrAlert.success(
        title: Text(titleText),
        subtitle: subtitleWidget,
        icon: icon,
        style: style,
        semanticsLabel: effectiveSemantics,
      ),
      _ => TrAlert(
        variant: variant,
        title: Text(titleText),
        subtitle: subtitleWidget,
        icon: icon,
        style: style,
        semanticsLabel: effectiveSemantics,
      ),
    };
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    final effectiveTheme = _previewTheme ?? Theme.of(context);

    return Theme(
      data: effectiveTheme,
      child: Builder(
        builder: (themedContext) {
          final ds = TrTheme.of(themedContext);
          final targetAlert = _buildTargetAlert(ds);

          return Scaffold(
            backgroundColor: ds.colors.background,
            body: Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(ds.spacing.lg),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 460),
                  child: ValueListenableBuilder<AlertPresentationContext>(
                    valueListenable: _presentationContext,
                    builder: (context, activeContext, _) {
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _PresentationContextSelector(
                            ds: ds,
                            active: activeContext,
                            onSelected: (next) =>
                                _presentationContext.value = next,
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
                          _buildContextFrame(ds, activeContext, targetAlert),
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

  Widget _buildContextFrame(
    TrTheme ds,
    AlertPresentationContext activeContext,
    Widget targetAlert,
  ) {
    return switch (activeContext) {
      AlertPresentationContext.checkoutForm => TrCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Checkout — Pagamento',
                    style: ds.typography.titleSmall.copyWith(
                      color: ds.colors.onSurface,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(
                  'R\$ 489,90',
                  style: ds.typography.titleSmall.copyWith(
                    color: ds.colors.primary,
                  ),
                ),
              ],
            ),
            SizedBox(height: ds.spacing.md),
            targetAlert,
            SizedBox(height: ds.spacing.md),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Cartão •••• 4821',
                    style: ds.typography.bodySmall.copyWith(
                      color: ds.colors.onSurfaceVariant,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(
                  'Alterar',
                  style: ds.typography.labelMedium.copyWith(
                    color: ds.colors.primary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      AlertPresentationContext.securitySettings => TrCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Segurança e Emissão Fiscal',
              style: ds.typography.titleSmall.copyWith(
                color: ds.colors.onSurface,
              ),
            ),
            SizedBox(height: ds.spacing.md),
            targetAlert,
            SizedBox(height: ds.spacing.md),
            Text(
              'Certificado A1 • CNPJ 12.345.678/0001-90',
              style: ds.typography.bodySmall.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
      AlertPresentationContext.operationsDashboard => TrCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Painel de Operações',
                    style: ds.typography.titleSmall.copyWith(
                      color: ds.colors.onSurface,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(
                  'Atualizado agora',
                  style: ds.typography.bodySmall.copyWith(
                    color: ds.colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            SizedBox(height: ds.spacing.md),
            targetAlert,
          ],
        ),
      ),
      AlertPresentationContext.standalone => targetAlert,
    };
  }
}

class _PresentationContextSelector extends StatelessWidget {
  const _PresentationContextSelector({
    required this.ds,
    required this.active,
    required this.onSelected,
  });

  final TrTheme ds;
  final AlertPresentationContext active;
  final ValueChanged<AlertPresentationContext> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: ds.spacing.xs,
      runSpacing: ds.spacing.xs,
      children: [
        for (final item in AlertPresentationContext.values)
          ChoiceChip(
            label: Text(item.label),
            selected: item == active,
            onSelected: (_) => onSelected(item),
          ),
      ],
    );
  }
}

class _StorybookPresetChip extends StatelessWidget {
  const _StorybookPresetChip({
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
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: ds.colors.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(16),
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
