import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrSwitch`.
final class SwitchCode extends ComponentCodeTab<TrSwitch> {
  /// Cria uma [SwitchCode].
  const SwitchCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrSwitch(
  value: _darkMode,
  label: const Text('Modo escuro'),
  onChanged: (value) => setState(() => _darkMode = value),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Preferência com descrição e validação em Form',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
TrSwitchFormField(
  initialValue: _autoRenew,
  label: const Text('Renovação automática'),
  description: const Text('Evita interrupção do serviço ao fim do ciclo'),
  validator: (v) => v == true ? null : 'Necessário para o plano anual',
  onChanged: (v) => setState(() => _autoRenew = v),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Customização de estilo via TrSwitchStyle',
      kind: DocumentationSnippetKind.styling,
      code: '''
final ds = TrTheme.of(context);

TrSwitch(
  value: _enabled,
  label: const Text('Servidor ativo'),
  style: TrSwitchStyle.inherit(ds).copyWith(
    activeTrackColor: ds.colors.success,
    trackWidth: 48,
    trackHeight: 26,
    thumbSize: 22,
  ),
  onChanged: (v) => setState(() => _enabled = v),
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrSwitch({required value, ...})',
      whenToUse: 'Alternância binária de configurações com efeito imediato.',
      requiredParameters: ['value'],
      differencesFromDefault: 'Construtor padrão.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'value',
      type: 'bool',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description:
          'Define se o switch está ligado (true) ou desligado (false).',
    ),
    DocumentationParameter(
      name: 'onChanged',
      type: 'ValueChanged<bool>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Callback chamado com o novo estado quando alternado.',
    ),
    DocumentationParameter(
      name: 'enabled',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Define se o switch aceita interação.',
    ),
    DocumentationParameter(
      name: 'label',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulo exibido ao lado da trilha via TrLabel.',
    ),
    DocumentationParameter(
      name: 'description',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Texto auxiliar exibido abaixo de label.',
    ),
    DocumentationParameter(
      name: 'error',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Mensagem de erro exibida abaixo de description.',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrSwitchStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrSwitchStyle.inherit(theme)',
      description: 'Tokens visuais de trilha, polegar, rótulo e foco.',
    ),
    DocumentationParameter(
      name: 'focusNode',
      type: 'FocusNode?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'FocusNode externo opcional.',
    ),
    DocumentationParameter(
      name: 'autofocus',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description: 'Solicita foco automaticamente ao montar.',
    ),
    DocumentationParameter(
      name: 'semanticsLabel',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulo acessível anunciado por leitores de tela.',
    ),
  ];

  @override
  String get styleName => 'TrSwitchStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'activeTrackColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.primary',
      description: 'Cor da trilha quando ligado e habilitado.',
    ),
    DocumentationParameter(
      name: 'inactiveTrackColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.outline',
      description: 'Cor da trilha quando desligado e habilitado.',
    ),
    DocumentationParameter(
      name: 'disabledActiveTrackColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.disabled (45%)',
      description: 'Cor da trilha quando ligado e desabilitado.',
    ),
    DocumentationParameter(
      name: 'disabledInactiveTrackColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.surfaceContainerHighest',
      description: 'Cor da trilha quando desligado e desabilitado.',
    ),
    DocumentationParameter(
      name: 'thumbColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.surface',
      description: 'Cor do polegar quando habilitado.',
    ),
    DocumentationParameter(
      name: 'disabledThumbColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.surface (80%)',
      description: 'Cor do polegar quando desabilitado.',
    ),
    DocumentationParameter(
      name: 'labelStyle',
      type: 'TrLabelStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'TrLabelStyle.inherit(theme)',
      description: 'Estilo encaminhado ao TrLabel interno.',
    ),
    DocumentationParameter(
      name: 'tappableStyle',
      type: 'TrTappableStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'TrTappableStyle.inherit(theme)',
      description: 'Estilo de foco e cursor encaminhado ao TrTappable.',
    ),
    DocumentationParameter(
      name: 'trackWidth',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '44.0',
      description: 'Largura total da trilha em pixels lógicos.',
    ),
    DocumentationParameter(
      name: 'trackHeight',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '24.0',
      description: 'Altura total da trilha em pixels lógicos.',
    ),
    DocumentationParameter(
      name: 'thumbSize',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '20.0',
      description: 'Diâmetro do polegar deslizante.',
    ),
    DocumentationParameter(
      name: 'trackPadding',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '2.0',
      description: 'Margem interna entre a trilha e o polegar.',
    ),
    DocumentationParameter(
      name: 'animationDuration',
      type: 'Duration',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '160ms',
      description: 'Duração da animação de alternância.',
    ),
  ];
}
