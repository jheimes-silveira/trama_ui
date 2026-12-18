import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrTimePicker`.
final class TimePickerCode extends ComponentCodeTab<TrTimePicker> {
  /// Cria uma [TimePickerCode].
  const TimePickerCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

SizedBox(
  height: 180,
  child: TrTimePicker(
    hour24: true,
    onChanged: (time) => setState(() => _time = time),
  ),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Controlador externo com intervalo de 15 minutos',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
final _controller = TrTimePickerController(
  initialTime: const TrLocalTime(9, 30),
);

SizedBox(
  height: 180,
  child: TrTimePicker(
    controller: _controller,
    minuteInterval: 15,
    onChanged: (time) => setState(() => _appointmentTime = time),
  ),
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrTimePicker({controller, hour24, minuteInterval, ...})',
      whenToUse:
          'Seletor inline de horário com roletas de hora, minuto e AM/PM.',
      requiredParameters: [],
      differencesFromDefault: 'Construtor padrão.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'controller',
      type: 'TrTimePickerController?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (interno)',
      description:
          'Controlador externo que gerencia o TrLocalTime selecionado.',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrTimePickerStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrTimePickerStyle.inherit(theme)',
      description:
          'Tokens visuais de preenchimento, separador e TrPickerStyle.',
    ),
    DocumentationParameter(
      name: 'hour24',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Usa formato 24h (00..23) ou 12h (01..12 + AM/PM).',
    ),
    DocumentationParameter(
      name: 'hourInterval',
      type: 'int',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '1',
      description: 'Passo positivo entre horas selecionáveis (> 0).',
    ),
    DocumentationParameter(
      name: 'minuteInterval',
      type: 'int',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '1',
      description: 'Passo positivo entre minutos selecionáveis (> 0).',
    ),
    DocumentationParameter(
      name: 'onChanged',
      type: 'ValueChanged<TrLocalTime>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Callback chamado sempre que o horário selecionado muda.',
    ),
    DocumentationParameter(
      name: 'enabled',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Define se as roletas aceitam interação.',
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
  String get styleName => 'TrTimePickerStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'pickerStyle',
      type: 'TrPickerStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'TrPickerStyle.inherit(theme)',
      description: 'Estilo encaminhado às roletas do TrPicker interno.',
    ),
    DocumentationParameter(
      name: 'padding',
      type: 'EdgeInsetsGeometry',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'EdgeInsets.all(spacing.sm)',
      description: 'Preenchimento externo ao redor das roletas.',
    ),
    DocumentationParameter(
      name: 'separatorTextStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'typography.titleMedium (onSurfaceVariant)',
      description: 'Estilo de texto do separador de horário (:).',
    ),
  ];
}
