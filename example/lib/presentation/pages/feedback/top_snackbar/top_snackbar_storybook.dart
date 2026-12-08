// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';

const _topSnackbarMethodsAll = <String>[
  'showSuccess',
  'showInfo',
  'showError',
  'showCustom',
];

/// Contextos reais de apresentação do [TrTopSnackbar] no preview interativo.
enum TopSnackbarPresentationContext {
  profileForm(
    label: 'Perfil',
    caption:
        'Confirmação ou erro imediatamente após salvar alterações de cadastro.',
  ),
  reportsExport(
    label: 'Relatórios',
    caption:
        'Feedback informativo ao enfileirar exportação em segundo plano.',
  ),
  billingAlert(
    label: 'Financeiro',
    caption:
        'Alerta visual de vencimento ou pendência sobre o painel de cobranças.',
  ),
  standalone(
    label: 'Isolado',
    caption:
        'Visualização focada do banner e disparo direto no Overlay para inspeção.',
  );

  const TopSnackbarPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _TopSnackbarQuickPreset {
  const _TopSnackbarQuickPreset({
    required this.title,
    required this.methodName,
    required this.message,
    required this.durationSeconds,
    required this.position,
    required this.dismissType,
    required this.context,
  });

  final String title;
  final String methodName;
  final String message;
  final double durationSeconds;
  final SnackBarPosition position;
  final DismissType dismissType;
  final TopSnackbarPresentationContext context;
}

const _quickPresets = <_TopSnackbarQuickPreset>[
  _TopSnackbarQuickPreset(
    title: 'Sucesso ao salvar',
    methodName: 'showSuccess',
    message: 'Dados do perfil atualizados com sucesso.',
    durationSeconds: 3.0,
    position: SnackBarPosition.top,
    dismissType: DismissType.onTap,
    context: TopSnackbarPresentationContext.profileForm,
  ),
  _TopSnackbarQuickPreset(
    title: 'Exportação (Info)',
    methodName: 'showInfo',
    message: 'Relatório CSV em processamento. Avisaremos quando concluir.',
    durationSeconds: 3.0,
    position: SnackBarPosition.top,
    dismissType: DismissType.onTap,
    context: TopSnackbarPresentationContext.reportsExport,
  ),
  _TopSnackbarQuickPreset(
    title: 'Erro de rede',
    methodName: 'showError',
    message: 'Falha ao salvar alterações. Verifique sua conexão.',
    durationSeconds: 4.0,
    position: SnackBarPosition.top,
    dismissType: DismissType.onSwipe,
    context: TopSnackbarPresentationContext.profileForm,
  ),
  _TopSnackbarQuickPreset(
    title: 'Alerta customizado',
    methodName: 'showCustom',
    message: '3 faturas vencem hoje. Revise em Contas a Pagar.',
    durationSeconds: 3.5,
    position: SnackBarPosition.top,
    dismissType: DismissType.onTap,
    context: TopSnackbarPresentationContext.billingAlert,
  ),
  _TopSnackbarQuickPreset(
    title: 'Base + Arrastar',
    methodName: 'showInfo',
    message: 'Notificação exibida na base da tela.',
    durationSeconds: 3.0,
    position: SnackBarPosition.bottom,
    dismissType: DismissType.onSwipe,
    context: TopSnackbarPresentationContext.standalone,
  ),
];

/// Interactive Storybook page for [TrTopSnackbar].
class TopSnackbarStorybookPage extends StatefulWidget {
  /// Creates a [TopSnackbarStorybookPage].
  const TopSnackbarStorybookPage({super.key});

  @override
  Storybook<TopSnackbarStorybookPage> createState() =>
      _TopSnackbarStorybookPageState();
}

class _TopSnackbarStorybookPageState extends Storybook<TopSnackbarStorybookPage>
    with TrStorybookThemeMixin<TopSnackbarStorybookPage> {
  final ValueNotifier<TopSnackbarPresentationContext> _presentationContext =
      ValueNotifier<TopSnackbarPresentationContext>(
        TopSnackbarPresentationContext.profileForm,
      );

  @override
  String get title => 'TrTopSnackbar';

  @override
  String get description =>
      'Notificações transitórias via Overlay (showSuccess, showInfo, showError e showCustom).';

  @override
  String get nameObjectInDisplay => 'TrTopSnackbar';

  @override
  OnBuildExtraAttributesConfigCustom? get extraAttributesConfigCustom =>
      _buildExtraConfig;

  @override
  List<AttributeModel> attributes = <AttributeModel>[
    AttributeModel.string(
      name: 'message',
      description: 'Mensagem exibida no snackbar (máx. 3 linhas).',
      selectedValue: 'Dados do perfil atualizados com sucesso.',
      builders: _topSnackbarMethodsAll,
    ),
    AttributeModel.rangeDoubleInterval(
      name: 'displayDurationSeconds',
      description: 'Duração em segundos antes de desaparecer automaticamente.',
      begin: 1.5,
      end: 6.0,
      selectedValue: 3.0,
      builders: _topSnackbarMethodsAll,
    ),
    AttributeModel.enumType(
      name: 'snackBarPosition',
      description: 'Posição na tela (topo ou base).',
      values: SnackBarPosition.values,
      selectedValue: SnackBarPosition.top,
      builders: _topSnackbarMethodsAll,
    ),
    AttributeModel.enumType(
      name: 'dismissType',
      description: 'Gesto para dispensar o snackbar.',
      values: DismissType.values,
      selectedValue: DismissType.onTap,
      builders: _topSnackbarMethodsAll,
    ),
  ];

  @override
  void initState() {
    selectedConstructor = 'showSuccess';
    super.initState();
  }

  @override
  void dispose() {
    _presentationContext.dispose();
    super.dispose();
  }

  T? _knob<T>(String name) => getWhereAttribut(name) as T?;

  void _setAttribute(String name, dynamic value) {
    final attr = attributes.firstWhere((AttributeModel a) => a.name == name);
    if (value == null) {
      attr.selectedValue = VariableOption(value: null);
    } else if (value is Enum) {
      attr.selectedValue = VariableOption(
        value: value,
        textInDisplay: '$value',
      );
    } else if (value is String) {
      attr.selectedValue = VariableOption(
        value: value,
        textInDisplay: "'$value'",
      );
    } else {
      attr.selectedValue = VariableOption(
        value: value,
        textInDisplay: '$value',
      );
    }
  }

  void _applyPreset(_TopSnackbarQuickPreset preset) {
    selectedConstructor = preset.methodName;
    _setAttribute('message', preset.message);
    _setAttribute('displayDurationSeconds', preset.durationSeconds);
    _setAttribute('snackBarPosition', preset.position);
    _setAttribute('dismissType', preset.dismissType);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  void _dispatchSnackbar(BuildContext context) {
    final ds = TrTheme.of(context);
    final method = selectedConstructor.isEmpty
        ? 'showSuccess'
        : selectedConstructor;
    final message = _knob<String>('message') ?? '';
    final durationSeconds = _knob<double>('displayDurationSeconds') ?? 3.0;
    final position =
        _knob<SnackBarPosition>('snackBarPosition') ?? SnackBarPosition.top;
    final dismissType = _knob<DismissType>('dismissType') ?? DismissType.onTap;
    final duration = Duration(milliseconds: (durationSeconds * 1000).round());

    switch (method) {
      case 'showInfo':
        TrTopSnackbar.showInfo(
          context,
          message,
          displayDuration: duration,
          snackBarPosition: position,
          dismissType: dismissType,
        );
      case 'showError':
        TrTopSnackbar.showError(
          context,
          message,
          displayDuration: duration,
          snackBarPosition: position,
          dismissType: dismissType,
        );
      case 'showCustom':
        TrTopSnackbar.showCustom(
          context,
          Material(
            color: Colors.transparent,
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.warningContainer,
                borderRadius: ds.borderRadius.md,
              ),
              child: Row(
                children: <Widget>[
                  TrIcon(
                    TrIcons.warning,
                    color: ds.colors.onWarningContainer,
                  ),
                  SizedBox(width: ds.spacing.sm),
                  Expanded(
                    child: Text(
                      message.isEmpty ? 'Alerta customizado' : message,
                      style: ds.typography.bodyMedium.copyWith(
                        color: ds.colors.onWarningContainer,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          displayDuration: duration,
          snackBarPosition: position,
          dismissType: dismissType,
        );
      case 'showSuccess':
      default:
        TrTopSnackbar.showSuccess(
          context,
          message,
          displayDuration: duration,
          snackBarPosition: position,
          dismissType: dismissType,
        );
    }
  }

  Widget _buildExtraConfig(BuildContext context) {
    final ds = TrTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          'Cenários prontos',
          style: ds.typography.labelMedium.copyWith(
            fontWeight: FontWeight.w600,
            color: ds.colors.onSurface,
          ),
        ),
        SizedBox(height: ds.spacing.xs),
        Wrap(
          spacing: ds.spacing.xs,
          runSpacing: ds.spacing.xs,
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
    final ds = TrTheme.of(context);
    final method = selectedConstructor.isEmpty
        ? 'showSuccess'
        : selectedConstructor;
    final message = _knob<String>('message') ?? '';

    final (Color bg, Color fg, TrIconData icon) = switch (method) {
      'showInfo' => (
        ds.colors.secondaryContainer,
        ds.colors.onSecondaryContainer,
        TrIcons.info,
      ),
      'showError' => (ds.colors.error, ds.colors.onError, TrIcons.error),
      'showCustom' => (
        ds.colors.warningContainer,
        ds.colors.onWarningContainer,
        TrIcons.warning,
      ),
      _ => (ds.colors.primary, ds.colors.onPrimary, TrIcons.checkCircle),
    };

    return Scaffold(
      backgroundColor: ds.colors.background,
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(ds.spacing.md),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: ValueListenableBuilder<TopSnackbarPresentationContext>(
              valueListenable: _presentationContext,
              builder: (context, activeContext, _) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Wrap(
                      spacing: ds.spacing.xs,
                      runSpacing: ds.spacing.xs,
                      children: TopSnackbarPresentationContext.values.map((ctx) {
                        final selected = ctx == activeContext;
                        return TrButton(
                          label: ctx.label,
                          variant: selected
                              ? TrButtonVariant.primary
                              : TrButtonVariant.outline,
                          onPressed: () => _presentationContext.value = ctx,
                        );
                      }).toList(),
                    ),
                    SizedBox(height: ds.spacing.xs),
                    Text(
                      activeContext.caption,
                      style: ds.typography.bodySmall.copyWith(
                        color: ds.colors.onSurfaceVariant,
                      ),
                    ),
                    SizedBox(height: ds.spacing.md),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(ds.spacing.md),
                      decoration: BoxDecoration(
                        color: bg,
                        borderRadius: ds.borderRadius.md,
                      ),
                      child: Row(
                        children: <Widget>[
                          TrIcon(icon, color: fg, size: 22),
                          SizedBox(width: ds.spacing.sm),
                          Expanded(
                            child: Text(
                              message.isEmpty ? '(mensagem vazia)' : message,
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              style: ds.typography.bodyLarge.copyWith(
                                color: fg,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: ds.spacing.md),
                    TrCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            switch (activeContext) {
                              TopSnackbarPresentationContext.profileForm =>
                                'Configurações de Perfil',
                              TopSnackbarPresentationContext.reportsExport =>
                                'Exportação de Relatórios',
                              TopSnackbarPresentationContext.billingAlert =>
                                'Painel de Cobranças',
                              TopSnackbarPresentationContext.standalone =>
                                'Disparo Isolado',
                            },
                            style: ds.typography.titleSmall.copyWith(
                              color: ds.colors.onSurface,
                            ),
                          ),
                          SizedBox(height: ds.spacing.xs),
                          Text(
                            'Clique abaixo para disparar TrTopSnackbar.$method no Overlay real.',
                            style: ds.typography.bodySmall.copyWith(
                              color: ds.colors.onSurfaceVariant,
                            ),
                          ),
                          SizedBox(height: ds.spacing.md),
                          TrButton(
                            label: 'Disparar $method',
                            onPressed: () => _dispatchSnackbar(context),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
