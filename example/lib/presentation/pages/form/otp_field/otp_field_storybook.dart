import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _otpBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrOtpField] no preview interativo.
enum OtpFieldPresentationContext {
  verification(
    label: 'Verificação',
    caption: 'Código de 6 dígitos enviado por e-mail para validar o acesso.',
  ),
  pin(
    label: 'PIN',
    caption: 'PIN curto de 4 dígitos para desbloqueio rápido.',
  ),
  masked(
    label: 'Código oculto',
    caption: 'Código sensível com os dígitos obscurecidos.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada do campo sobre superfície neutra.',
  );

  const OtpFieldPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _OtpFieldQuickPreset {
  const _OtpFieldQuickPreset({
    required this.title,
    required this.length,
    required this.obscureText,
    required this.enabled,
    required this.context,
  });

  final String title;
  final int length;
  final bool obscureText;
  final bool enabled;
  final OtpFieldPresentationContext context;
}

const _quickPresets = <_OtpFieldQuickPreset>[
  _OtpFieldQuickPreset(
    title: '6 dígitos',
    length: 6,
    obscureText: false,
    enabled: true,
    context: OtpFieldPresentationContext.verification,
  ),
  _OtpFieldQuickPreset(
    title: 'PIN 4',
    length: 4,
    obscureText: false,
    enabled: true,
    context: OtpFieldPresentationContext.pin,
  ),
  _OtpFieldQuickPreset(
    title: 'Oculto',
    length: 6,
    obscureText: true,
    enabled: true,
    context: OtpFieldPresentationContext.masked,
  ),
  _OtpFieldQuickPreset(
    title: 'Desabilitado',
    length: 6,
    obscureText: false,
    enabled: false,
    context: OtpFieldPresentationContext.standalone,
  ),
];

List<AttributeModel> _buildOtpFieldAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'obscureText',
      type: 'bool',
      description: 'Oculta os dígitos digitados.',
      selectedValue: VariableOption(value: false),
      builders: _otpBuildersAll,
    ),
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Habilita ou desabilita o campo.',
      selectedValue: VariableOption(value: true),
      builders: _otpBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrOtpField].
class OtpFieldStorybookPage extends StatefulWidget {
  /// Cria uma [OtpFieldStorybookPage].
  const OtpFieldStorybookPage({super.key});

  @override
  Storybook<OtpFieldStorybookPage> createState() =>
      _OtpFieldStorybookPageState();
}

class _OtpFieldStorybookPageState extends Storybook<OtpFieldStorybookPage>
    with TrStorybookThemeMixin<OtpFieldStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<OtpFieldPresentationContext> _presentationContext =
      ValueNotifier<OtpFieldPresentationContext>(
        OtpFieldPresentationContext.verification,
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
  late final List<AttributeModel> attributes = _buildOtpFieldAttributes();

  @override
  String get title => 'TrOtpField';

  @override
  String get description =>
      'Campo segmentado para códigos OTP com distribuição automática ao colar '
      'e navegação por teclado. Alterne contextos reais e inspecione estados.';

  @override
  String get nameObjectInDisplay => 'TrOtpField';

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
    attr.selectedValue = VariableOption(value: value);
  }

  void _applyQuickPreset(_OtpFieldQuickPreset preset) {
    _setAttribute('obscureText', preset.obscureText);
    _setAttribute('enabled', preset.enabled);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica comprimentos, obscurecimento e habilitação.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  Widget _buildStage(TrTheme ds, OtpFieldPresentationContext context) {
    final length = context == OtpFieldPresentationContext.pin ? 4 : 6;
    return StorybookSurfaceCard(
      child: TrOtpField(
        length: length,
        obscureText: _knob<bool>('obscureText') ?? false,
        enabled: _knob<bool>('enabled') ?? true,
        label: const Text('Código de verificação'),
        description: const Text('Enviamos um código para seu e-mail.'),
        onCompleted: (_) {},
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<OtpFieldPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: OtpFieldPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) => _buildStage(TrTheme.of(context), scenario),
    );
  }
}
