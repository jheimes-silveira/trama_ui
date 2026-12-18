import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrDateField`.
final class DateFieldCode extends ComponentCodeTab<TrDateField> {
  /// Cria uma [DateFieldCode].
  const DateFieldCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrDateField(
  label: const Text('Data de vencimento'),
  initialDate: const TrLocalDate(2026, 6, 15),
  onChanged: (date) => debugPrint('Selecionada: \$date'),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Agendamento com intervalo e validação em Form',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
TrDateField(
  label: const Text('Data da entrega'),
  description: const Text('Disponível apenas em dias úteis.'),
  start: const TrLocalDate(2026, 1, 1),
  end: const TrLocalDate(2026, 12, 31),
  clearable: true,
  selectableDayPredicate: (date) =>
      date.weekday != DateTime.saturday && date.weekday != DateTime.sunday,
  validator: (value) => value == null ? 'Informe a data da entrega.' : null,
  onChanged: (value) => setState(() => _deliveryDate = value),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Customização de estilo via TrDateFieldStyle',
      kind: DocumentationSnippetKind.styling,
      code: '''
final ds = TrTheme.of(context);

TrDateField(
  label: const Text('Data'),
  style: TrDateFieldStyle.inherit(ds).copyWith(popoverWidth: 340),
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrDateField({controller, initialDate, start, end, ...})',
      whenToUse:
          'Entrada de data com digitação localizada e calendário em popover.',
      requiredParameters: [],
      differencesFromDefault: 'Construtor padrão.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'controller',
      type: 'TrDateFieldController?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (interno)',
      description:
          'Controlador externo opcional para ler/alterar a TrLocalDate.',
    ),
    DocumentationParameter(
      name: 'initialDate',
      type: 'TrLocalDate?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Data inicial usada quando controller é omitido.',
    ),
    DocumentationParameter(
      name: 'start',
      type: 'TrLocalDate?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Data mínima selecionável (inclusiva).',
    ),
    DocumentationParameter(
      name: 'end',
      type: 'TrLocalDate?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Data máxima selecionável (inclusiva).',
    ),
    DocumentationParameter(
      name: 'today',
      type: 'TrLocalDate?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Data de referência destacada no TrCalendar.',
    ),
    DocumentationParameter(
      name: 'selectableDayPredicate',
      type: 'TrCalendarDayPredicate?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Predicado para habilitar ou desabilitar dias específicos.',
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
      defaultValue: 'null (padrão localizado)',
      description: 'Placeholder exibido quando vazio.',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrDateFieldStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrDateFieldStyle.inherit(theme)',
      description: 'Tokens visuais do campo, calendário e popover.',
    ),
    DocumentationParameter(
      name: 'onChanged',
      type: 'ValueChanged<TrLocalDate?>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Chamado quando uma data válida é selecionada ou limpa.',
    ),
    DocumentationParameter(
      name: 'validator',
      type: 'FormFieldValidator<TrLocalDate>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Validador adicional executado após validação interna de formato/intervalo.',
    ),
    DocumentationParameter(
      name: 'onSaved',
      type: 'FormFieldSetter<TrLocalDate>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Callback ao salvar o Form pai.',
    ),
    DocumentationParameter(
      name: 'autovalidateMode',
      type: 'AutovalidateMode?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Modo de autovalidação do FormField interno.',
    ),
    DocumentationParameter(
      name: 'enabled',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Controla se o campo aceita interação.',
    ),
    DocumentationParameter(
      name: 'readOnly',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description: 'Bloqueia edição mantendo aparência de leitura.',
    ),
    DocumentationParameter(
      name: 'clearable',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description: 'Exibe botão para limpar a data preenchida.',
    ),
    DocumentationParameter(
      name: 'semanticsLabel',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulo semântico acessível do campo.',
    ),
  ];

  @override
  String get styleName => 'TrDateFieldStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'textFieldStyle',
      type: 'TrTextFieldStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'TrTextFieldStyle.inherit(theme)',
      description: 'Estilo repassado ao TrTextField subjacente.',
    ),
    DocumentationParameter(
      name: 'calendarStyle',
      type: 'TrCalendarStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'TrCalendarStyle.inherit(theme)',
      description: 'Estilo repassado ao TrCalendar dentro do popover.',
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
      defaultValue: '320',
      description: 'Largura em pixels lógicos do popover do calendário.',
    ),
  ];
}
