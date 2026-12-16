import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrScheduler].
class TrSchedulerOverviewPage extends StatefulWidget {
  /// Creates a [TrSchedulerOverviewPage].
  const TrSchedulerOverviewPage({super.key});

  @override
  State<TrSchedulerOverviewPage> createState() =>
      _TrSchedulerOverviewPageState();
}

List<TrSchedulerEvent> _sampleEvents() {
  return <TrSchedulerEvent>[
    TrSchedulerEvent(
      start: DateTime.utc(2026, 6, 15, 9),
      end: DateTime.utc(2026, 6, 15, 10),
      title: 'Briefing do projeto',
    ),
    TrSchedulerEvent(
      start: DateTime.utc(2026, 6, 15, 11),
      end: DateTime.utc(2026, 6, 15, 12, 30),
      title: 'Consulta — Maria Silva',
    ),
    TrSchedulerEvent(
      start: DateTime.utc(2026, 6, 16, 14),
      end: DateTime.utc(2026, 6, 16, 15),
      title: 'Revisão de sprint',
    ),
    TrSchedulerEvent(
      start: DateTime.utc(2026, 6, 17, 10),
      end: DateTime.utc(2026, 6, 17, 11, 30),
      title: 'Design review',
    ),
    TrSchedulerEvent(
      start: DateTime.utc(2026, 6, 18),
      end: DateTime.utc(2026, 6, 19),
      title: 'Feriado municipal',
      isAllDay: true,
    ),
    TrSchedulerEvent(
      start: DateTime.utc(2026, 6, 19, 9, 30),
      end: DateTime.utc(2026, 6, 19, 10, 30),
      title: 'Aula de Flutter',
    ),
  ];
}

class _TrSchedulerOverviewPageState extends State<TrSchedulerOverviewPage> {
  late final TrSchedulerEventsController<TrSchedulerEvent> _eventsController =
      TrSchedulerEventsController<TrSchedulerEvent>(
        initialEvents: _sampleEvents(),
      );

  late final TrSchedulerController _controller = TrSchedulerController(
    viewConfiguration: const TrSchedulerMultiDayViewConfiguration(),
    initialDate: DateTime.utc(2026, 6, 15),
    today: DateTime.utc(2026, 6, 15),
  );

  late final TrSchedulerController _clinicController = TrSchedulerController(
    viewConfiguration: const TrSchedulerMultiDayViewConfiguration(),
    initialDate: DateTime.utc(2026, 6, 15),
    today: DateTime.utc(2026, 6, 15),
  );

  late final TrSchedulerEventsController<TrSchedulerEvent>
  _clinicEventsController = TrSchedulerEventsController<TrSchedulerEvent>(
    initialEvents: <TrSchedulerEvent>[
      TrSchedulerEvent(
        start: DateTime.utc(2026, 6, 15, 8),
        end: DateTime.utc(2026, 6, 15, 8, 30),
        title: 'Ana Paula — retorno',
      ),
      TrSchedulerEvent(
        start: DateTime.utc(2026, 6, 15, 9),
        end: DateTime.utc(2026, 6, 15, 10),
        title: 'Carlos Mendes — avaliação',
      ),
      TrSchedulerEvent(
        start: DateTime.utc(2026, 6, 16, 10),
        end: DateTime.utc(2026, 6, 16, 11),
        title: 'Juliana Rocha — sessão',
      ),
    ],
  );

  late final TrSchedulerController _projectController = TrSchedulerController(
    viewConfiguration: const TrSchedulerScheduleViewConfiguration(),
    initialDate: DateTime.utc(2026, 6, 15),
    today: DateTime.utc(2026, 6, 15),
  );

  late final TrSchedulerEventsController<TrSchedulerEvent>
  _projectEventsController = TrSchedulerEventsController<TrSchedulerEvent>(
    initialEvents: <TrSchedulerEvent>[
      TrSchedulerEvent(
        start: DateTime.utc(2026, 6, 15, 9),
        end: DateTime.utc(2026, 6, 15, 10),
        title: 'Daily do time',
      ),
      TrSchedulerEvent(
        start: DateTime.utc(2026, 6, 16, 14),
        end: DateTime.utc(2026, 6, 16, 15, 30),
        title: 'Planning da sprint 24',
      ),
      TrSchedulerEvent(
        start: DateTime.utc(2026, 6, 19, 16),
        end: DateTime.utc(2026, 6, 19, 17),
        title: 'Demo para stakeholders',
      ),
    ],
  );

  late final TrSchedulerController _schoolController = TrSchedulerController(
    viewConfiguration: const TrSchedulerMonthViewConfiguration(),
    initialDate: DateTime.utc(2026, 6, 15),
    today: DateTime.utc(2026, 6, 15),
  );

  late final TrSchedulerEventsController<TrSchedulerEvent>
  _schoolEventsController = TrSchedulerEventsController<TrSchedulerEvent>(
    initialEvents: <TrSchedulerEvent>[
      TrSchedulerEvent(
        start: DateTime.utc(2026, 6, 15, 8),
        end: DateTime.utc(2026, 6, 15, 9),
        title: 'Matemática',
      ),
      TrSchedulerEvent(
        start: DateTime.utc(2026, 6, 17, 8),
        end: DateTime.utc(2026, 6, 17, 9),
        title: 'Português',
      ),
      TrSchedulerEvent(
        start: DateTime.utc(2026, 6, 19, 10),
        end: DateTime.utc(2026, 6, 19, 11),
        title: 'Ciências',
      ),
    ],
  );

  @override
  void dispose() {
    _eventsController.dispose();
    _controller.dispose();
    _clinicController.dispose();
    _clinicEventsController.dispose();
    _projectController.dispose();
    _projectEventsController.dispose();
    _schoolController.dispose();
    _schoolEventsController.dispose();
    super.dispose();
  }

  void _setView(TrSchedulerViewConfiguration config) {
    setState(() => _controller.viewConfiguration = config);
  }

  Widget _viewChip(TrTheme ds, String label, bool active, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: ds.spacing.sm,
          vertical: ds.spacing.xxs,
        ),
        decoration: BoxDecoration(
          color: active ? ds.colors.primaryContainer : ds.colors.surface,
          borderRadius: ds.borderRadius.sm,
          border: Border.all(
            color: active ? ds.colors.primary : ds.colors.outlineVariant,
          ),
        ),
        child: Text(
          label,
          style: ds.typography.labelSmall.copyWith(
            color: active
                ? ds.colors.onPrimaryContainer
                : ds.colors.onSurfaceVariant,
            fontWeight: active ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final viewType = _controller.viewConfiguration.viewType;

    return DocumentationPage(
      title: 'TrScheduler',
      description:
          'Calendário avançado com vistas de Dia, Semana (multi-dia), Mês e Agenda, '
          'eventos arrastáveis/redimensionáveis e tema integrado ao TrTheme. '
          'Use TrSchedulerController para navegar/trocar a vista e '
          'TrSchedulerEventsController para fornecer os eventos — o visual deriva '
          'integralmente dos tokens do tema (claro/escuro).',
      componentPath: 'lib/src/components/scheduler/tr_scheduler.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Alterne entre Dia, Semana, Mês e Agenda, navegue com Anterior/Próximo '
                'e arraste um evento (pressão longa) para outro dia. Toque em um horário '
                'vazio para verificar o callback onSlotTapped.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.xs,
                    runSpacing: ds.spacing.xs,
                    children: <Widget>[
                      _viewChip(
                        ds,
                        'Dia',
                        viewType == TrSchedulerViewType.day,
                        () => _setView(const TrSchedulerDayViewConfiguration()),
                      ),
                      _viewChip(
                        ds,
                        'Semana',
                        viewType == TrSchedulerViewType.multiDay,
                        () => _setView(
                          const TrSchedulerMultiDayViewConfiguration(),
                        ),
                      ),
                      _viewChip(
                        ds,
                        'Mês',
                        viewType == TrSchedulerViewType.month,
                        () =>
                            _setView(const TrSchedulerMonthViewConfiguration()),
                      ),
                      _viewChip(
                        ds,
                        'Agenda',
                        viewType == TrSchedulerViewType.schedule,
                        () => _setView(
                          const TrSchedulerScheduleViewConfiguration(),
                        ),
                      ),
                      _viewChip(ds, '‹ Anterior', false, () {
                        _controller.jumpToPreviousPage();
                        setState(() {});
                      }),
                      _viewChip(ds, 'Próximo ›', false, () {
                        _controller.jumpToNextPage();
                        setState(() {});
                      }),
                    ],
                  ),
                  SizedBox(height: ds.spacing.md),
                  SizedBox(
                    height: 520,
                    child: TrScheduler(
                      controller: _controller,
                      eventsController: _eventsController,
                      onEventTapped: (event) => _controller.selectEvent(event),
                      onSlotTapped: (_) {},
                    ),
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Onde usar e onde não usar',
            description: 'Diretrizes práticas de aplicação do TrScheduler.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use para agendas com horários (clínicas, reservas, aulas)',
                  description:
                      'A vista Semana/Dia mostra grade horária com duração real dos eventos — '
                      'ideal quando o horário importa, não apenas a data.',
                  code:
                      'TrScheduler(\n'
                      '  controller: controller,\n'
                      '  eventsController: eventsController,\n'
                      ')',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Controle a vista pelo TrSchedulerController',
                  description:
                      'Troque viewConfiguration para ir de Semana para Mês/Agenda mantendo a '
                      'data âncora, e navegue com jumpToNextPage()/jumpToDate().',
                  code:
                      'controller.viewConfiguration =\n'
                      '    const TrSchedulerMonthViewConfiguration();\n'
                      'controller.jumpToNextPage();',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title:
                      'Personalize pelo tema principal, não por cores soltas',
                  description:
                      'Ajuste TrSchedulerTheme em TrTheme.light(schedulerTheme: ...) ou '
                      'TrSchedulerStyle.inherit(theme).copyWith(...) para herdar claro/escuro automaticamente.',
                  code:
                      'theme: TrTheme.light(\n'
                      '  schedulerTheme: TrSchedulerTheme.fromTrTheme(theme)\n'
                      '      .copyWith(hourHeight: 64),\n'
                      ')',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: "Não use para selecionar uma única data",
                  description:
                      'Para escolher dia/mês/intervalo sem horários, TrCalendar é mais leve '
                      'e acessível. O Scheduler foi pensado para eventos com hora.',
                  code:
                      '// Prefira:\nTrCalendar(controller: calendarController)',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não crie dois schedulers disputando o mesmo controller sem querer',
                  description:
                      'Vários TrScheduler podem compartilhar um controller, mas o último montado '
                      'passa a refletir a navegação. Use controllers separados por tela independente.',
                  code:
                      '// Evite:\n'
                      'TrScheduler(controller: shared, ...)\n'
                      'TrScheduler(controller: shared, ...)',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não misture DateTime local com UTC sem converter',
                  description:
                      'Os horários são interpretados em UTC. Crie eventos com DateTime.utc(...) '
                      'para o bloco cair no dia/hora esperados em qualquer fuso.',
                  code:
                      '// Correto:\n'
                      'TrSchedulerEvent(\n'
                      '  start: DateTime.utc(2026, 6, 15, 9),\n'
                      '  end: DateTime.utc(2026, 6, 15, 10),\n'
                      ')',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Exemplos em Situações Reais',
            description:
                'O mesmo componente em três contextos de produto: agenda clínica (Semana), '
                'ritual de projeto (Agenda) e grade escolar (Mês).',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                TrCard(
                  title: const Text('Agenda da clínica — Semana'),
                  subtitle: const Text(
                    'Consultas com horário fixo; arraste para remarcar.',
                  ),
                  child: SizedBox(
                    height: 340,
                    child: TrScheduler(
                      controller: _clinicController,
                      eventsController: _clinicEventsController,
                    ),
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                TrCard(
                  title: const Text('Rituais do time — Agenda'),
                  subtitle: const Text(
                    'Daily, planning e demo em lista cronológica por dia.',
                  ),
                  child: SizedBox(
                    height: 340,
                    child: TrScheduler(
                      controller: _projectController,
                      eventsController: _projectEventsController,
                    ),
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                TrCard(
                  title: const Text('Grade escolar — Mês'),
                  subtitle: const Text(
                    'Visão mensal das aulas; toque no dia para abrir a lista.',
                  ),
                  child: SizedBox(
                    height: 340,
                    child: TrScheduler(
                      controller: _schoolController,
                      eventsController: _schoolEventsController,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
