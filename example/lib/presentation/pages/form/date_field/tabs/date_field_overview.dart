import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Visão Geral da documentação de `TrDateField`.
final class DateFieldOverview extends ComponentOverviewTab<TrDateField> {
  /// Cria uma [DateFieldOverview].
  const DateFieldOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _DateFieldPlayground();

  @override
  List<DocumentationDoAndDont<TrDateField>> get usageDoAndDont => [
    DocumentationDoAndDont<TrDateField>(
      type: DoAndDontType.do_,
      title: 'Defina start e end para restringir datas válidas ao domínio',
      description:
          'Impede agendamentos no passado ou datas fora do período fiscal '
          'tanto na digitação quanto no TrCalendar.',
      example: DocumentationExample<TrDateField>(
        title: 'Período restrito a 2026',
        description: 'Datas fora do intervalo são bloqueadas e validadas.',
        componentBuilder: (context) => TrDateField(
          label: const Text('Data de vencimento'),
          initialDate: TrLocalDate(2026, 6, 15),
          start: TrLocalDate(2026, 1, 1),
          end: TrLocalDate(2026, 12, 31),
        ),
        contextBuilder: (context, component) =>
            SizedBox(width: 320, child: component),
      ),
    ),
    DocumentationDoAndDont<TrDateField>(
      type: DoAndDontType.do_,
      title: 'Ative clearable em filtros opcionais de relatórios',
      description:
          'Permite remover a data selecionada com um clique quando o filtro '
          'não é obrigatório.',
      example: DocumentationExample<TrDateField>(
        title: 'Filtro opcional com clearable',
        description: 'Exibe botão de limpar quando há data preenchida.',
        componentBuilder: (context) => TrDateField(
          label: const Text('Filtrar a partir de'),
          initialDate: TrLocalDate(2026, 5, 1),
          clearable: true,
        ),
        contextBuilder: (context, component) =>
            SizedBox(width: 320, child: component),
      ),
    ),
    DocumentationDoAndDont<TrDateField>(
      type: DoAndDontType.do_,
      title: 'Use selectableDayPredicate para bloquear finais de semana ou feriados',
      description:
          'Desabilita dias específicos diretamente no calendário sem precisar '
          'rejeitar a escolha apenas no envio do formulário.',
      code: '''
TrDateField(
  label: const Text('Data de entrega'),
  selectableDayPredicate: (date) =>
      date.weekday != DateTime.saturday && date.weekday != DateTime.sunday,
)''',
    ),
    DocumentationDoAndDont<TrDateField>(
      type: DoAndDontType.dont_,
      title: 'Não force formato fixo no hint ignorando a localização',
      description:
          'Quando hint é omitido, TrDateField usa automaticamente o padrão '
          'localizado (dd/MM/yyyy em pt_BR ou MM/dd/yyyy em en).',
      code: '''
// Evite sobrescrever hint com formato incompatível com o locale atual:
TrDateField(hint: '2026-12-31')''',
    ),
    DocumentationDoAndDont<TrDateField>(
      type: DoAndDontType.dont_,
      title: 'Não esqueça de chamar dispose em TrDateFieldController externo',
      description:
          'Quando você passa controller manualmente, o ciclo de vida pertence '
          'ao chamador.',
      code: '''
@override
void dispose() {
  _dateController.dispose();
  super.dispose();
}''',
    ),
    DocumentationDoAndDont<TrDateField>(
      type: DoAndDontType.dont_,
      title: 'Não use TrDateField para capturar apenas hora',
      description:
          'Para entrada de horário sem data, utilize TrTimeField ou '
          'TrTimePicker.',
      code: '''
// Para horários, use TrTimeField(label: Text('Horário')).''',
    ),
  ];

  @override
  List<DocumentationExample<TrDateField>> get realExamples => [
    DocumentationExample<TrDateField>(
      title: 'Agendamento de Consulta — Apenas Dias Úteis',
      description: 'Bloqueia sábados e domingos via selectableDayPredicate e limita o horizonte.',
      componentBuilder: (context) => TrDateField(
        label: const Text('Data da consulta'),
        description: const Text('Atendimento de segunda a sexta-feira.'),
        initialDate: TrLocalDate(2026, 6, 15),
        start: TrLocalDate(2026, 6, 1),
        end: TrLocalDate(2026, 12, 31),
        selectableDayPredicate: (date) =>
            date.weekday != DateTime.saturday &&
            date.weekday != DateTime.sunday,
      ),
      contextBuilder: (context, component) =>
          SizedBox(width: 340, child: component),
    ),
    DocumentationExample<TrDateField>(
      title: 'Cadastro de Cliente — Data de Nascimento',
      description: 'Permite digitação direta no teclado sem precisar navegar décadas no calendário.',
      componentBuilder: (context) => TrDateField(
        label: const Text('Data de nascimento'),
        description: const Text(
          'Digite dd/MM/yyyy ou selecione no calendário.',
        ),
        end: TrLocalDate(2026, 12, 31),
        clearable: true,
      ),
      contextBuilder: (context, component) =>
          SizedBox(width: 340, child: component),
    ),
    DocumentationExample<TrDateField>(
      title: 'Contrato Aprovado — Data em Modo Somente Leitura',
      description: 'Exibe a data registrada impedindo edição acidental via readOnly: true.',
      componentBuilder: (context) => TrDateField(
        label: const Text('Data de assinatura'),
        initialDate: TrLocalDate(2026, 3, 10),
        readOnly: true,
      ),
      contextBuilder: (context, component) =>
          SizedBox(width: 340, child: component),
    ),
  ];
}

class _DateFieldPlayground extends StatefulWidget {
  const _DateFieldPlayground();

  @override
  State<_DateFieldPlayground> createState() => _DateFieldPlaygroundState();
}

class _DateFieldPlaygroundState extends State<_DateFieldPlayground> {
  bool _clearable = true;
  bool _enabled = true;
  bool _readOnly = false;
  TrLocalDate? _selected = TrLocalDate(2026, 6, 15);

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: ds.spacing.xs,
          runSpacing: ds.spacing.xs,
          children: [
            FilterChip(
              label: const Text('clearable'),
              selected: _clearable,
              onSelected: (v) => setState(() => _clearable = v),
            ),
            FilterChip(
              label: const Text('enabled'),
              selected: _enabled,
              onSelected: (v) => setState(() => _enabled = v),
            ),
            FilterChip(
              label: const Text('readOnly'),
              selected: _readOnly,
              onSelected: (v) => setState(() => _readOnly = v),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.md),
        SizedBox(
          width: 340,
          child: TrDateField(
            label: const Text('Data de entrega'),
            initialDate: _selected,
            clearable: _clearable,
            enabled: _enabled,
            readOnly: _readOnly,
            onChanged: (value) => setState(() => _selected = value),
          ),
        ),
        SizedBox(height: ds.spacing.sm),
        Text(
          _selected == null
              ? 'Nenhuma data selecionada'
              : 'Data selecionada: ${_selected!.day.toString().padLeft(2, '0')}/${_selected!.month.toString().padLeft(2, '0')}/${_selected!.year}',
          style: ds.typography.bodySmall.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
