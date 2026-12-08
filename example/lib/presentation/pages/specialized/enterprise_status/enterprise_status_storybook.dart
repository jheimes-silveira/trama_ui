import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _statusBuildersAll = <String>[''];

/// Contextos reais de apresentação do status de enterprise no preview.
enum EnterpriseStatusPresentationContext {
  settings(
    label: 'Escritório',
    caption: 'Badge ao lado do nome do escritório.',
  ),
  capacity(
    label: 'Plano',
    caption: 'Badge junto do uso do plano.',
  ),
  blocked(
    label: 'Bloqueio',
    caption: 'Badge com banner de bloqueio ativo.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Badge sobre superfície neutra para inspeção.',
  );

  const EnterpriseStatusPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _EnterpriseStatusQuickPreset {
  const _EnterpriseStatusQuickPreset({
    required this.title,
    required this.status,
    required this.size,
    required this.showLockIcon,
    required this.context,
  });

  final String title;
  final TrEnterpriseStatus status;
  final TrEnterpriseStatusBadgeSize size;
  final bool showLockIcon;
  final EnterpriseStatusPresentationContext context;
}

const _quickPresets = <_EnterpriseStatusQuickPreset>[
  _EnterpriseStatusQuickPreset(
    title: 'Ativa',
    status: TrEnterpriseStatus.active,
    size: TrEnterpriseStatusBadgeSize.medium,
    showLockIcon: true,
    context: EnterpriseStatusPresentationContext.settings,
  ),
  _EnterpriseStatusQuickPreset(
    title: 'Trial',
    status: TrEnterpriseStatus.trial,
    size: TrEnterpriseStatusBadgeSize.small,
    showLockIcon: true,
    context: EnterpriseStatusPresentationContext.capacity,
  ),
  _EnterpriseStatusQuickPreset(
    title: 'Suspenso',
    status: TrEnterpriseStatus.suspended,
    size: TrEnterpriseStatusBadgeSize.medium,
    showLockIcon: true,
    context: EnterpriseStatusPresentationContext.blocked,
  ),
  _EnterpriseStatusQuickPreset(
    title: 'Cancelada',
    status: TrEnterpriseStatus.cancelled,
    size: TrEnterpriseStatusBadgeSize.large,
    showLockIcon: true,
    context: EnterpriseStatusPresentationContext.blocked,
  ),
];

List<AttributeModel> _buildEnterpriseStatusAttributes() {
  return <AttributeModel>[
    AttributeModel.enumType(
      name: 'status',
      description: 'Status do ciclo de vida do escritório.',
      selectedValue: TrEnterpriseStatus.active,
      values: TrEnterpriseStatus.values,
      builders: _statusBuildersAll,
    ),
    AttributeModel.enumType(
      name: 'size',
      description: 'Tamanho do badge.',
      selectedValue: TrEnterpriseStatusBadgeSize.medium,
      values: TrEnterpriseStatusBadgeSize.values,
      builders: _statusBuildersAll,
    ),
    AttributeModel(
      name: 'showLockIcon',
      type: 'bool',
      description: 'Exibe ícone de alerta/bloqueio.',
      selectedValue: VariableOption(value: true),
      builders: _statusBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para os indicadores de status de enterprise.
class EnterpriseStatusStorybookPage extends StatefulWidget {
  /// Cria uma [EnterpriseStatusStorybookPage].
  const EnterpriseStatusStorybookPage({super.key});

  @override
  Storybook<EnterpriseStatusStorybookPage> createState() =>
      _EnterpriseStatusStorybookPageState();
}

class _EnterpriseStatusStorybookPageState
    extends Storybook<EnterpriseStatusStorybookPage>
    with TrStorybookThemeMixin<EnterpriseStatusStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<EnterpriseStatusPresentationContext>
      _presentationContext =
      ValueNotifier<EnterpriseStatusPresentationContext>(
        EnterpriseStatusPresentationContext.settings,
      );

  @override
  void initState() {
    super.initState();
    multipleThemeSettings = MultipleThemeSettings(
      selectableThemes: <ThemeSettings>[
        ThemeSettings(
          title: 'Trama UI (claro / escuro)',
          light: TrTheme.light(),
          dark: TrTheme.dark(),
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
  late final List<AttributeModel> attributes =
      _buildEnterpriseStatusAttributes();

  @override
  String get title => 'Enterprise Status';

  @override
  String get description =>
      'Indicadores do ciclo de vida de um escritório: badge de status, '
      'capacidade do plano e banners de bloqueio.';

  @override
  String get nameObjectInDisplay => 'TrEnterpriseStatusBadge';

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
    if (value is Enum) {
      attr.selectedValue = VariableOption(
        value: value,
        textInDisplay: '$value',
        textInSelectedOptions: value.name,
      );
    } else {
      attr.selectedValue = VariableOption(value: value);
    }
  }

  void _applyQuickPreset(_EnterpriseStatusQuickPreset preset) {
    _setAttribute('status', preset.status);
    _setAttribute('size', preset.size);
    _setAttribute('showLockIcon', preset.showLockIcon);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica status reais de escritório e seus bloqueios.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  TrEnterpriseStatusBadge _badge() {
    final status = _knob<TrEnterpriseStatus>('status') ??
        TrEnterpriseStatus.active;
    final size = _knob<TrEnterpriseStatusBadgeSize>('size') ??
        TrEnterpriseStatusBadgeSize.medium;
    final showLockIcon = _knob<bool>('showLockIcon') ?? true;
    return TrEnterpriseStatusBadge(
      status: status,
      size: size,
      showLockIcon: showLockIcon,
    );
  }

  Widget _buildStage(TrTheme ds, EnterpriseStatusPresentationContext context) {
    final badge = _badge();

    final Widget body = switch (context) {
      EnterpriseStatusPresentationContext.settings => Row(
        children: <Widget>[
          Expanded(
            child: Text(
              'Escritório Contábil Alfa',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: ds.typography.titleSmall.copyWith(
                color: ds.colors.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          SizedBox(width: ds.spacing.sm),
          badge,
        ],
      ),
      EnterpriseStatusPresentationContext.capacity => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  'Uso do Plano',
                  style: ds.typography.titleSmall.copyWith(
                    color: ds.colors.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              badge,
            ],
          ),
          SizedBox(height: ds.spacing.md),
          const TrCapacityProgressBar(
            title: 'Clientes',
            current: 420,
            max: 500,
            suffix: 'clientes',
          ),
        ],
      ),
      EnterpriseStatusPresentationContext.blocked => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          badge,
          SizedBox(height: ds.spacing.md),
          TrBlockedEnterpriseBanner(
            isFullyBlocked:
                (_knob<TrEnterpriseStatus>('status') ??
                    TrEnterpriseStatus.active) ==
                TrEnterpriseStatus.cancelled,
          ),
        ],
      ),
      EnterpriseStatusPresentationContext.standalone => Center(child: badge),
    };

    return StorybookSurfaceCard(child: body);
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<EnterpriseStatusPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: EnterpriseStatusPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) => _buildStage(TrTheme.of(context), scenario),
    );
  }
}
