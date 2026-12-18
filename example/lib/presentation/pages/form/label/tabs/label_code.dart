import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrLabel`.
final class LabelCode extends ComponentCodeTab<TrLabel> {
  /// Cria uma [LabelCode].
  const LabelCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

const TrLabel(
  label: Text('E-mail'),
  description: Text('Nunca compartilhamos seu endereço.'),
  child: TrTextField(hint: 'voce@empresa.com'),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Controle customizado horizontal com erro',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
TrLabel(
  axis: TrLabelAxis.horizontal,
  label: const Text('Aceitar política de retenção'),
  description: const Text('Logs são mantidos por 90 dias.'),
  error: _showError ? const Text('Confirmação obrigatória.') : null,
  child: TrCheckbox(
    value: _accepted,
    onChanged: (v) => setState(() => _accepted = v),
  ),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Customização de estilo via TrLabelStyle',
      kind: DocumentationSnippetKind.styling,
      code: '''
final ds = TrTheme.of(context);

TrLabel(
  label: const Text('Título customizado'),
  style: TrLabelStyle.inherit(ds).copyWith(
    childSpacing: ds.spacing.md,
    labelSpacing: ds.spacing.xs,
  ),
  child: const TrTextField(hint: 'Digite aqui'),
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrLabel({required child, axis, state, label, ...})',
      whenToUse:
          'Envolver controles de formulário com rótulo, descrição e erro.',
      requiredParameters: ['child'],
      differencesFromDefault: 'Construtor padrão.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'child',
      type: 'Widget',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description: 'Controle de formulário envolvido pelo rótulo.',
    ),
    DocumentationParameter(
      name: 'axis',
      type: 'TrLabelAxis',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'TrLabelAxis.vertical',
      description: 'Orientação do layout (vertical ou horizontal).',
    ),
    DocumentationParameter(
      name: 'state',
      type: 'TrLabelState',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'TrLabelState.normal',
      description: 'Estado visual (normal, error ou disabled).',
    ),
    DocumentationParameter(
      name: 'label',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulo principal que descreve o controle.',
    ),
    DocumentationParameter(
      name: 'description',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Texto auxiliar secundário de apoio.',
    ),
    DocumentationParameter(
      name: 'error',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Mensagem de erro de validação renderizada com liveRegion.',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrLabelStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrLabelStyle.inherit(theme)',
      description: 'Tokens tipográficos e de espaçamento do rótulo.',
    ),
    DocumentationParameter(
      name: 'expands',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description:
          'Expande o contêiner para preencher a largura horizontal disponível.',
    ),
  ];

  @override
  String get styleName => 'TrLabelStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'labelTextStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'typography.labelLarge (onSurface, w600)',
      description: 'Estilo do rótulo no estado normal.',
    ),
    DocumentationParameter(
      name: 'descriptionTextStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'typography.bodySmall (onSurfaceVariant)',
      description: 'Estilo da descrição no estado normal.',
    ),
    DocumentationParameter(
      name: 'errorTextStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'typography.bodySmall (error, w500)',
      description: 'Estilo da mensagem de erro e da cor do rótulo em erro.',
    ),
    DocumentationParameter(
      name: 'disabledLabelTextStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'typography.labelLarge (disabled, w600)',
      description: 'Estilo do rótulo no estado desabilitado.',
    ),
    DocumentationParameter(
      name: 'disabledDescriptionTextStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'typography.bodySmall (disabled)',
      description: 'Estilo da descrição no estado desabilitado.',
    ),
    DocumentationParameter(
      name: 'labelSpacing',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '4.0 (spacing.xs)',
      description: 'Espaço vertical entre rótulo, descrição e erro.',
    ),
    DocumentationParameter(
      name: 'childSpacing',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '8.0 (spacing.sm)',
      description: 'Espaço vertical entre rótulo e child no eixo vertical.',
    ),
    DocumentationParameter(
      name: 'horizontalSpacing',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '12.0 (spacing.sm + xs)',
      description: 'Espaço horizontal entre child e textos no eixo horizontal.',
    ),
  ];

  @override
  List<DocumentationEnumReference> get enums => [
    DocumentationEnumReference(
      name: 'TrLabelAxis',
      values: const [
        DocumentationEnumValue(
          name: 'TrLabelAxis.vertical',
          description: 'Rótulo acima do controle, descrição e erro abaixo.',
        ),
        DocumentationEnumValue(
          name: 'TrLabelAxis.horizontal',
          description:
              'Controle ao lado da coluna de rótulo, descrição e erro.',
        ),
      ],
    ),
    DocumentationEnumReference(
      name: 'TrLabelState',
      values: const [
        DocumentationEnumValue(
          name: 'TrLabelState.normal',
          description: 'Estado interativo padrão.',
        ),
        DocumentationEnumValue(
          name: 'TrLabelState.error',
          description: 'Destaca rótulo e exibe mensagem de erro.',
        ),
        DocumentationEnumValue(
          name: 'TrLabelState.disabled',
          description: 'Esmaece textos e suprime exibição de erro.',
        ),
      ],
    ),
  ];
}
