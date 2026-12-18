import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _otpFieldBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrOtpField`.
final class OtpFieldStorybook extends ComponentStorybookTab<TrOtpField> {
  /// Cria uma [OtpFieldStorybook].
  const OtpFieldStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrOtpField>> get contexts => [
    DocumentationStorybookContext<TrOtpField>(
      id: 'login-2fa',
      label: 'Login 2FA',
      caption: 'Verificação em duas etapas em cartão de autenticação.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
    DocumentationStorybookContext<TrOtpField>(
      id: 'payment-pin',
      label: 'Autorização de Pagamento',
      caption: 'Confirmação de PIN curto antes de concluir transferência.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
    DocumentationStorybookContext<TrOtpField>(
      id: 'account-recovery',
      label: 'Recuperação de Conta',
      caption: 'Validação de código recebido por e-mail.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: '6 dígitos padrão',
      description: 'Código 2FA numérico de 6 espaços.',
    ),
    DocumentationStorybookScenario(
      name: 'PIN 4 dígitos',
      description: 'PIN mascarado com obscureText ativo.',
    ),
    DocumentationStorybookScenario(
      name: 'Com erro',
      description: 'Estado de validação com código inválido.',
    ),
    DocumentationStorybookScenario(
      name: 'Desabilitado',
      description: 'Espaços bloqueados para entrada.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrOtpField> spec,
  ) {
    return _OtpFieldStorybookView(spec: spec);
  }
}

class _OtpFieldStorybookView extends StatefulWidget {
  const _OtpFieldStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrOtpField> spec;

  @override
  Storybook<_OtpFieldStorybookView> createState() =>
      _OtpFieldStorybookViewState();
}

class _OtpFieldStorybookViewState extends Storybook<_OtpFieldStorybookView>
    with TrStorybookThemeMixin<_OtpFieldStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrOtpField>>
  _presentationContext = ValueNotifier(widget.spec.contexts.first);

  @override
  void initState() {
    super.initState();
    multipleThemeSettings = MultipleThemeSettings(
      selectableThemes: <ThemeSettings>[
        ThemeSettings(
          title: 'Trama UI (claro / escuro)',
          light: trStorybookFmTheme(TrTheme.light()),
          dark: trStorybookFmTheme(TrTheme.dark()),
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
  late final List<AttributeModel> attributes = <AttributeModel>[
    AttributeModel(
      name: 'length',
      type: 'int',
      description: 'Quantidade de espaços OTP.',
      selectedValue: VariableOption(value: 6),
      builders: _otpFieldBuildersAll,
    ),
    AttributeModel(
      name: 'obscureText',
      type: 'bool',
      description: 'Oculta os dígitos digitados.',
      selectedValue: VariableOption(value: false),
      builders: _otpFieldBuildersAll,
    ),
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Habilita ou desabilita a digitação.',
      selectedValue: VariableOption(value: true),
      builders: _otpFieldBuildersAll,
    ),
    AttributeModel(
      name: 'showError',
      type: 'bool',
      description: 'Exibe mensagem de erro de validação.',
      selectedValue: VariableOption(value: false),
      builders: _otpFieldBuildersAll,
    ),
  ];

  @override
  String get title => 'TrOtpField';

  @override
  String get description =>
      'Campo segmentado de senha de uso único (OTP) com suporte a colagem e teclado.';

  @override
  String get nameObjectInDisplay => 'TrOtpField';

  @override
  OnBuildExtraAttributesConfigCustom? get extraAttributesConfigCustom =>
      _buildExtraConfig;

  @override
  void onUpdateTheme(MultipleThemeSettings multipleThemeSettings) {
    setState(() => _previewTheme = null);
  }

  void _setAttribute(String name, dynamic value) {
    final attr = attributes.firstWhere((item) => item.name == name);
    attr.selectedValue = VariableOption(value: value);
  }

  void _applyScenario(int index) {
    switch (index) {
      case 0:
        _setAttribute('length', 6);
        _setAttribute('obscureText', false);
        _setAttribute('enabled', true);
        _setAttribute('showError', false);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('length', 4);
        _setAttribute('obscureText', true);
        _setAttribute('enabled', true);
        _setAttribute('showError', false);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('length', 6);
        _setAttribute('obscureText', false);
        _setAttribute('enabled', true);
        _setAttribute('showError', true);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('length', 6);
        _setAttribute('obscureText', false);
        _setAttribute('enabled', false);
        _setAttribute('showError', false);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrOtpField.',
      presets: <StorybookQuickPreset>[
        for (var i = 0; i < widget.spec.scenarios.length; i++)
          StorybookQuickPreset(
            label: widget.spec.scenarios[i].name,
            onTap: () => _applyScenario(i),
          ),
      ],
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    final length = (_knob<int>('length') ?? 6).clamp(1, 8);
    final obscureText = _knob<bool>('obscureText') ?? false;
    final enabled = _knob<bool>('enabled') ?? true;
    final showError = _knob<bool>('showError') ?? false;

    return StorybookPreviewScaffold<DocumentationStorybookContext<TrOtpField>>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = TrOtpField(
          length: length,
          obscureText: obscureText,
          enabled: enabled,
          label: const Text('Código de verificação'),
          description: const Text('Digite ou cole o código recebido.'),
          error: showError
              ? const Text('Código inválido. Tente novamente.')
              : null,
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
