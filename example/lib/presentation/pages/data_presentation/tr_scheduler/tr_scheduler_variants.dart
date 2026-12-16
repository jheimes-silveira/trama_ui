import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrScheduler].
class TrSchedulerVariantsPage extends StatelessWidget {
  /// Creates a [TrSchedulerVariantsPage].
  const TrSchedulerVariantsPage({super.key});

  List<TrSchedulerEvent> get _events => <TrSchedulerEvent>[
    TrSchedulerEvent(
      start: DateTime.utc(2026, 6, 15, 9),
      end: DateTime.utc(2026, 6, 15, 10, 30),
      title: 'Reunião de alinhamento',
    ),
    TrSchedulerEvent(
      start: DateTime.utc(2026, 6, 15, 10),
      end: DateTime.utc(2026, 6, 15, 11),
      title: 'Chamada com cliente',
    ),
    TrSchedulerEvent(
      start: DateTime.utc(2026, 6, 16, 14),
      end: DateTime.utc(2026, 6, 16, 15),
      title: 'Sessão de foco',
    ),
    TrSchedulerEvent(
      start: DateTime.utc(2026, 6, 18),
      end: DateTime.utc(2026, 6, 19),
      title: 'Dia inteiro — inventário',
      isAllDay: true,
    ),
  ];

  TrSchedulerController _controller(TrSchedulerViewConfiguration config) {
    return TrSchedulerController(
      viewConfiguration: config,
      initialDate: DateTime.utc(2026, 6, 15),
      today: DateTime.utc(2026, 6, 15),
    );
  }

  Widget _demo(
    BuildContext context,
    String title,
    String subtitle,
    TrSchedulerViewConfiguration config, {
    TrSchedulerStyle? style,
  }) {
    final ds = TrTheme.of(context);
    final eventsController = TrSchedulerEventsController<TrSchedulerEvent>(
      initialEvents: _events,
    );
    final controller = _controller(config);
    return Padding(
      padding: EdgeInsets.only(bottom: ds.spacing.lg),
      child: TrCard(
        title: Text(title),
        subtitle: Text(subtitle),
        child: SizedBox(
          height: 360,
          child: TrScheduler(
            controller: controller,
            eventsController: eventsController,
            style: style,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final compactStyle = TrSchedulerStyle.inherit(ds)
        .copyWith(headerHeight: 44, eventBorderRadius: ds.borderRadius.xs);

    return DocumentationPage(
      title: 'TrScheduler — Variantes',
      description:
          'Cada visualização é uma TrSchedulerViewConfiguration: Dia, Semana (multi-dia), '
          'Mês e Agenda. A mesma dupla de controllers alimenta todas — troque apenas a configuração.',
      componentPath:
          'lib/src/components/scheduler/tr_scheduler_view_configuration.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Vista de Dia',
            description: 'Um único dia em grade horária — focado em operação de um dia (agenda de consultório, plantão).',
            child: _demo(
              context,
              'Dia — 15 de junho',
              'TrSchedulerDayViewConfiguration',
              const TrSchedulerDayViewConfiguration(),
            ),
          ),
          ComponentSection(
            title: 'Vista Semana (multi-dia)',
            description: 'Sete dias lado a lado com faixa de dia inteiro e linha do horário atual.',
            child: _demo(
              context,
              'Semana',
              'TrSchedulerMultiDayViewConfiguration(numberOfDays: 7)',
              const TrSchedulerMultiDayViewConfiguration(),
            ),
          ),
          ComponentSection(
            title: 'Vista de Mês',
            description: 'Grade mensal com mini-blocos; toque no dia para abrir o overlay "+N mais".',
            child: _demo(
              context,
              'Mês',
              'TrSchedulerMonthViewConfiguration',
              const TrSchedulerMonthViewConfiguration(),
            ),
          ),
          ComponentSection(
            title: 'Vista Agenda (schedule)',
            description: 'Lista cronológica agrupada por dia — melhor leitura em telas estreitas/mobile.',
            child: _demo(
              context,
              'Agenda',
              'TrSchedulerScheduleViewConfiguration',
              const TrSchedulerScheduleViewConfiguration(),
            ),
          ),
          ComponentSection(
            title: 'Estilo compacto via TrSchedulerStyle',
            description: 'TrSchedulerStyle.inherit(theme).copyWith(...) reduz o cabeçalho e o raio dos blocos.',
            child: _demo(
              context,
              'Semana compacta',
              'style: TrSchedulerStyle.inherit(theme).copyWith(headerHeight: 44)',
              const TrSchedulerMultiDayViewConfiguration(),
              style: compactStyle,
            ),
          ),
          ComponentSection(
            title: 'Catálogo de Variantes',
            description: 'Configurações e capacidades disponíveis.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const VariantList(
                  variants: <VariantItem>[
                    VariantItem(
                      name: 'Day',
                      description: 'Um dia, grade horária',
                    ),
                    VariantItem(
                      name: 'Week',
                      description: 'Multi-dia (padrão 7 dias)',
                    ),
                    VariantItem(
                      name: 'Month',
                      description: 'Grade mensal + overlay de dia',
                    ),
                    VariantItem(
                      name: 'Schedule',
                      description: 'Lista por dia (contínua/paginada)',
                    ),
                    VariantItem(
                      name: 'All-day',
                      description: 'Evento isAllDay na faixa superior',
                    ),
                    VariantItem(
                      name: 'Read-only',
                      description:
                          'interaction: TrSchedulerEventInteraction.readOnly()',
                    ),
                  ],
                ),
                SizedBox(height: ds.spacing.md),
                const StateList(
                  states: <StateItem>[
                    StateItem(
                      name: 'selected',
                      description: 'Evento tocado recebe borda de destaque (eventSelectedBorderColor).',
                    ),
                    StateItem(
                      name: 'dragging',
                      description: 'Pressão longa inicia o arraste; o bloco original fica translúcido.',
                    ),
                    StateItem(
                      name: 'today',
                      description: 'Dia atual com número em círculo primary e linha de "agora" na grade.',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
