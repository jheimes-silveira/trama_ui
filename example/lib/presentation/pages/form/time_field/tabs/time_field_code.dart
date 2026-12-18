import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrTimeField`.
final class TimeFieldCode extends ComponentCodeTab<TrTimeField> {
  /// Cria uma [TimeFieldCode].
  const TimeFieldCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrTimeField(
  label: const Text('Horário'),
  initialTime: const TrLocalTime(9, 0),
  onChanged: (time) => setState(() => _selectedTime = time),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Agendamento com intervalos de 15 min e validação',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
TrTimeField(
  label: const Text('Início do expediente'),
  minuteInterval: 15,
  clearable: true,
  validator: (time) {
    if (time == null) return 'Informe o horário de início';
    if (time.hour < 6) return 'Expediente inicia após as 06:00';
    return null;
  },
  onChanged: (time) => setState(() => _startTime = time),
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrTimeField({controller, initialTime, hour24, ...})',
      whenToUse:
          'Entrada de horário com digitação e seletor popover integrado.',
      requiredParameters: [],
      differencesFromDefault: 'Construtor padrão.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'controller',
      type: 'TrTimeFieldController?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (interno)',
      description:
          'Controlador externo que gerencia o TrLocalTime selecionado.',
    ),
    DocumentationParameter(
      name: 'initialTime',
      type: 'TrLocalTime?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Horário inicial quando controller é omitido.',
    ),
    DocumentationParameter(
      name: 'hour24',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Usa formato 24h (true) ou 12h com AM/PM (false).',
    ),
    DocumentationParameter(
      name: 'hourInterval',
      type: 'int',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '1',
      description: 'Passo de horas encaminhado ao TrTimePicker.',
    ),
    DocumentationParameter(
      name: 'minuteInterval',
      type: 'int',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '1',
      description: 'Passo de minutos encaminhado ao TrTimePicker.',
    ),
    DocumentationParameter(
      name: 'label',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulo exibido acima do campo.',
    ),
    DocumentationParameter(
      name: 'description',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Texto auxiliar exibido abaixo do campo.',
    ),
    DocumentationParameter(
      name: 'hint',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (HH:mm ou hh:mm AM)',
      description: 'Placeholder exibido quando vazio.',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrTimeFieldStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrTimeFieldStyle.inherit(theme)',
      description: 'Tokens visuais do campo, popover e TrTimePicker.',
    ),
    DocumentationParameter(
      name: 'onChanged',
      type: 'ValueChanged<TrLocalTime?>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description:
          'Callback chamado quando um horário válido é selecionado ou limpo.',
    ),
    DocumentationParameter(
      name: 'validator',
      type: 'FormFieldValidator<TrLocalTime>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Validador adicional executado após o parsing de horário.',
    ),
    DocumentationParameter(
      name: 'enabled',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Define se o campo aceita interação.',
    ),
    DocumentationParameter(
      name: 'readOnly',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description: 'Bloqueia edição mantendo o campo visível.',
    ),
    DocumentationParameter(
      name: 'clearable',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description: 'Exibe botão para limpar o horário.',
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
  String get styleName => 'TrTimeFieldStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'textFieldStyle',
      type: 'TrTextFieldStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'TrTextFieldStyle.inherit(theme)',
      description: 'Estilo encaminhado ao TrTextField interno.',
    ),
    DocumentationParameter(
      name: 'timePickerStyle',
      type: 'TrTimePickerStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'TrTimePickerStyle.inherit(theme)',
      description: 'Estilo encaminhado ao TrTimePicker dentro do popover.',
    ),
    DocumentationParameter(
      name: 'popoverStyle',
      type: 'TrPopoverStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'TrPopoverStyle.inherit(theme)',
      description: 'Estilo da superfície do TrPopover.',
    ),
    DocumentationParameter(
      name: 'popoverWidth',
      type: 'double',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '240.0',
      description: 'Largura do popover que hospeda o TrTimePicker.',
    ),
  ];
}
