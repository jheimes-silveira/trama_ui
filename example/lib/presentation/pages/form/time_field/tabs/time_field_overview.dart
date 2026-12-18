import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Visão Geral da documentação de `TrTimeField`.
final class TimeFieldOverview extends ComponentOverviewTab<TrTimeField> {
  /// Cria uma [TimeFieldOverview].
  const TimeFieldOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _TimeFieldPlayground();

  @override
  List<DocumentationDoAndDont<TrTimeField>> get usageDoAndDont => [
    DocumentationDoAndDont<TrTimeField>(
      type: DoAndDontType.do_,
      title: 'Use hour24: true para públicos no Brasil e Europa',
      description:
          'O formato 24h (HH:mm) evita ambiguidades entre AM e PM em '
          'agendamentos e escalas.',
      example: DocumentationExample<TrTimeField>(
        title: 'Horário 24h',
        description: 'Formato padrão HH:mm.',
        componentBuilder: (context) => TrTimeField(
          label: const Text('Início da reunião'),
          initialTime: TrLocalTime(14, 30),
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationDoAndDont<TrTimeField>(
      type: DoAndDontType.do_,
      title: 'Ajuste minuteInterval para agendamentos em blocos fixos',
      description:
          'Definir minuteInterval: 15 ou 30 acelera a seleção no popover de '
          'roletas.',
      example: DocumentationExample<TrTimeField>(
        title: 'Intervalo de 15 minutos',
        description: 'Ideal para consultas e reservas.',
        componentBuilder: (context) => TrTimeField(
          label: const Text('Horário da consulta'),
          initialTime: TrLocalTime(9, 15),
          minuteInterval: 15,
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationDoAndDont<TrTimeField>(
      type: DoAndDontType.do_,
      title: 'Habilite clearable quando o horário for opcional',
      description:
          'Permite remover o horário escolhido sem precisar apagar o texto '
          'manualmente.',
      code: '''
TrTimeField(
  label: const Text('Horário limite (opcional)'),
  clearable: true,
  onChanged: (time) => setState(() => _deadline = time),
)''',
    ),
    DocumentationDoAndDont<TrTimeField>(
      type: DoAndDontType.dont_,
      title: 'Não use TrTimeField para selecionar datas completas',
      description:
          'Para dia/mês/ano, utilize TrDateField em conjunto com TrTimeField.',
      code: '''
// Use TrDateField para datas e TrTimeField apenas para horários.''',
    ),
    DocumentationDoAndDont<TrTimeField>(
      type: DoAndDontType.dont_,
      title: 'Não esqueça de descartar TrTimeFieldController externo',
      description:
          'Controladores criados fora do widget precisam ter dispose() chamado '
          'no State.dispose().',
      code: '''
@override
void dispose() {
  _timeController.dispose();
  super.dispose();
}''',
    ),
    DocumentationDoAndDont<TrTimeField>(
      type: DoAndDontType.dont_,
      title: 'Não use hint incompatível com hour24',
      description:
          'Se hour24: false, evite hint "14:00"; deixe o padrão localizado ou '
          'use "02:00 PM".',
      code: '''
// Correto para 12h:
TrTimeField(hour24: false, hint: '09:30 AM')''',
    ),
  ];

  @override
  List<DocumentationExample<TrTimeField>> get realExamples => [
    DocumentationExample<TrTimeField>(
      title: 'Agendamento — Horário de Abertura da Loja',
      description: 'Formato 24h com passos de 30 minutos.',
      componentBuilder: (context) => TrTimeField(
        label: const Text('Horário de abertura'),
        initialTime: TrLocalTime(8, 30),
        minuteInterval: 30,
        onChanged: (_) {},
      ),
    ),
    DocumentationExample<TrTimeField>(
      title: 'Internacional — Formato 12 Horas (AM/PM)',
      description: 'hour24: false exibindo período AM/PM.',
      componentBuilder: (context) => TrTimeField(
        label: const Text('Check-in (12h)'),
        hour24: false,
        initialTime: TrLocalTime(15, 0),
        onChanged: (_) {},
      ),
    ),
    DocumentationExample<TrTimeField>(
      title: 'Backup — Horário Opcional com Limpeza',
      description: 'Campo limpável para agendamento opcional.',
      componentBuilder: (context) => TrTimeField(
        label: const Text('Janela de manutenção'),
        description: const Text('Deixe vazio para executar manualmente'),
        clearable: true,
        onChanged: (_) {},
      ),
    ),
  ];
}

class _TimeFieldPlayground extends StatefulWidget {
  const _TimeFieldPlayground();

  @override
  State<_TimeFieldPlayground> createState() => _TimeFieldPlaygroundState();
}

class _TimeFieldPlaygroundState extends State<_TimeFieldPlayground> {
  TrLocalTime? _time = TrLocalTime(10, 30);

  @override
  Widget build(BuildContext context) {
    final formatted = _time == null
        ? 'nenhum'
        : '${_time!.hour.toString().padLeft(2, '0')}:'
              '${_time!.minute.toString().padLeft(2, '0')}';

    return TrTimeField(
      label: const Text('Horário da reunião'),
      description: Text('Valor atual: $formatted'),
      initialTime: _time,
      minuteInterval: 15,
      clearable: true,
      onChanged: (next) => setState(() => _time = next),
    );
  }
}
