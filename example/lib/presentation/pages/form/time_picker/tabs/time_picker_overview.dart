import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Visão Geral da documentação de `TrTimePicker`.
final class TimePickerOverview extends ComponentOverviewTab<TrTimePicker> {
  /// Cria uma [TimePickerOverview].
  const TimePickerOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _TimePickerPlayground();

  @override
  List<DocumentationDoAndDont<TrTimePicker>> get usageDoAndDont => [
    DocumentationDoAndDont<TrTimePicker>(
      type: DoAndDontType.do_,
      title: 'Use minuteInterval de 5, 15 ou 30 em fluxos de agendamento',
      description:
          'Reduz a rolagem nas roletas e restringe a escolha a horários '
          'comerciais válidos.',
      example: DocumentationExample<TrTimePicker>(
        title: 'Roletas com intervalo de 15 min',
        description: 'Minutos em 00, 15, 30 e 45.',
        componentBuilder: (context) =>
            TrTimePicker(minuteInterval: 15, onChanged: (_) {}),
        contextBuilder: (context, component) =>
            SizedBox(height: 160, child: component),
      ),
    ),
    DocumentationDoAndDont<TrTimePicker>(
      type: DoAndDontType.do_,
      title: 'Use TrTimePicker inline em bottom sheets ou modais dedicados',
      description:
          'Quando o usuário está em um fluxo focado de alarme ou agendamento, '
          'o seletor visível evita um toque extra.',
      example: DocumentationExample<TrTimePicker>(
        title: 'Seletor inline 24h',
        description: 'Exibição direta das roletas de hora e minuto.',
        componentBuilder: (context) =>
            TrTimePicker(hour24: true, onChanged: (_) {}),
        contextBuilder: (context, component) =>
            SizedBox(height: 160, child: component),
      ),
    ),
    DocumentationDoAndDont<TrTimePicker>(
      type: DoAndDontType.do_,
      title: 'Use TrTimePickerController para definir ou ler o horário externamente',
      description:
          'Permite sincronizar o seletor com botões de atalho como "Agora" ou '
          '"09:00".',
      code: '''
final controller = TrTimePickerController(
  initialTime: TrLocalTime(8, 0),
);
// Lembre-se de chamar controller.dispose() no State.dispose().''',
    ),
    DocumentationDoAndDont<TrTimePicker>(
      type: DoAndDontType.dont_,
      title: 'Não passe hourInterval <= 0 ou minuteInterval <= 0',
      description:
          'TrTimePicker dispara assert se qualquer intervalo não for positivo.',
      code: '''
// Incorreto: dispara assert
TrTimePicker(minuteInterval: 0)''',
    ),
    DocumentationDoAndDont<TrTimePicker>(
      type: DoAndDontType.dont_,
      title:
          'Não use TrTimePicker solto em formulários densos com vários campos',
      description:
          'Em formulários com múltiplos inputs, prefira TrTimeField que abre '
          'o TrTimePicker em popover sob demanda.',
      code: '''
// Em formulários longos, prefira TrTimeField.''',
    ),
    DocumentationDoAndDont<TrTimePicker>(
      type: DoAndDontType.dont_,
      title: 'Não esqueça de descartar TrTimePickerController externo',
      description:
          'Quando controller é criado fora do widget, o chamador é '
          'responsável por chamar dispose().',
      code: '''
@override
void dispose() {
  _pickerController.dispose();
  super.dispose();
}''',
    ),
  ];

  @override
  List<DocumentationExample<TrTimePicker>> get realExamples => [
    DocumentationExample<TrTimePicker>(
      title: 'Alarme — Seleção 24 Horas',
      description: 'Roletas de hora (00..23) e minuto (00..59).',
      componentBuilder: (context) =>
          TrTimePicker(hour24: true, onChanged: (_) {}),
      contextBuilder: (context, component) =>
          SizedBox(height: 160, child: component),
    ),
    DocumentationExample<TrTimePicker>(
      title: 'Agendamento — Passos de 15 Minutos',
      description: 'Restringe minutos a 00, 15, 30 e 45.',
      componentBuilder: (context) =>
          TrTimePicker(hour24: true, minuteInterval: 15, onChanged: (_) {}),
      contextBuilder: (context, component) =>
          SizedBox(height: 160, child: component),
    ),
    DocumentationExample<TrTimePicker>(
      title: 'Internacional — Formato 12 Horas (AM/PM)',
      description: 'Três roletas: hora (01..12), minuto e período AM/PM.',
      componentBuilder: (context) =>
          TrTimePicker(hour24: false, minuteInterval: 10, onChanged: (_) {}),
      contextBuilder: (context, component) =>
          SizedBox(height: 160, child: component),
    ),
  ];
}

class _TimePickerPlayground extends StatefulWidget {
  const _TimePickerPlayground();

  @override
  State<_TimePickerPlayground> createState() => _TimePickerPlaygroundState();
}

class _TimePickerPlaygroundState extends State<_TimePickerPlayground> {
  TrLocalTime _selected = TrLocalTime(0, 0);
  bool _hour24 = true;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final formatted =
        '${_selected.hour.toString().padLeft(2, '0')}:'
        '${_selected.minute.toString().padLeft(2, '0')}';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            ChoiceChip(
              label: const Text('24h'),
              selected: _hour24,
              onSelected: (_) => setState(() => _hour24 = true),
            ),
            SizedBox(width: ds.spacing.xs),
            ChoiceChip(
              label: const Text('12h (AM/PM)'),
              selected: !_hour24,
              onSelected: (_) => setState(() => _hour24 = false),
            ),
            const Spacer(),
            Text(
              'Selecionado: $formatted',
              style: ds.typography.labelLarge.copyWith(
                color: ds.colors.onSurface,
              ),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.sm),
        SizedBox(
          height: 170,
          child: TrTimePicker(
            hour24: _hour24,
            minuteInterval: 5,
            onChanged: (next) => setState(() => _selected = next),
          ),
        ),
      ],
    );
  }
}
