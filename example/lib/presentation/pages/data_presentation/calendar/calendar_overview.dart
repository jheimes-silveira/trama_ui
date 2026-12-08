import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrCalendar].
class CalendarOverviewPage extends StatefulWidget {
  /// Creates a [CalendarOverviewPage].
  const CalendarOverviewPage({super.key});

  @override
  State<CalendarOverviewPage> createState() => _CalendarOverviewPageState();
}

enum _CalendarMode { single, multiple, range }

class _CalendarOverviewPageState extends State<CalendarOverviewPage> {
  static final TrLocalDate _anchorDate = TrLocalDate(2026, 6, 10);

  _CalendarMode _mode = _CalendarMode.single;
  late TrCalendarController<dynamic> _controller;

  late final TrCalendarController<dynamic> _rangeExampleController =
      TrCalendarController.range(
        initialMonth: _anchorDate,
        initialRange: TrDateRange(
          TrLocalDate(2026, 6, 10),
          TrLocalDate(2026, 6, 16),
        ),
      );

  late final TrCalendarController<dynamic> _multipleExampleController =
      TrCalendarController.dates(
        initialMonth: _anchorDate,
        initialDates: <TrLocalDate>{
          TrLocalDate(2026, 6, 12),
          TrLocalDate(2026, 6, 18),
        },
      );

  @override
  void initState() {
    super.initState();
    _controller = _buildController(_mode);
  }

  @override
  void dispose() {
    _controller.dispose();
    _rangeExampleController.dispose();
    _multipleExampleController.dispose();
    super.dispose();
  }

  TrCalendarController<dynamic> _buildController(_CalendarMode mode) {
    return switch (mode) {
      _CalendarMode.single => TrCalendarController.date(
        initialMonth: _anchorDate,
        initialDate: TrLocalDate(2026, 6, 15),
      ),
      _CalendarMode.multiple => TrCalendarController.dates(
        initialMonth: _anchorDate,
        initialDates: <TrLocalDate>{
          TrLocalDate(2026, 6, 12),
          TrLocalDate(2026, 6, 18),
        },
      ),
      _CalendarMode.range => TrCalendarController.range(
        initialMonth: _anchorDate,
        initialRange: TrDateRange(
          TrLocalDate(2026, 6, 10),
          TrLocalDate(2026, 6, 16),
        ),
      ),
    };
  }

  void _switchMode(_CalendarMode mode) {
    if (_mode == mode) return;
    _controller.dispose();
    setState(() {
      _mode = mode;
      _controller = _buildController(mode);
    });
  }

  String _formatSelection() {
    return switch (_controller) {
      final TrSingleCalendarController c => c.value?.toIso8601String() ?? 'Nenhuma',
      final TrMultipleCalendarController c =>
        c.value.isEmpty
            ? 'Nenhuma'
            : c.value.map((d) => d.toIso8601String()).join(', '),
      final TrRangeCalendarController c => c.value?.toString() ?? 'Nenhum',
    };
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrCalendar',
      description:
          'Calendário mensal/anual sobre TrLocalDate, TrDateRange e TrLocalizations, suportando seleção única, múltipla e intervalo com navegação rápida de mês e ano.',
      componentPath: 'lib/src/components/calendar/tr_calendar.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Alterne entre os modos de seleção e toque no cabeçalho mês/ano para navegar rapidamente.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: <Widget>[
                      TrButton(
                        label: 'Única',
                        variant: _mode == _CalendarMode.single
                            ? TrButtonVariant.primary
                            : TrButtonVariant.outline,
                        onPressed: () => _switchMode(_CalendarMode.single),
                      ),
                      TrButton(
                        label: 'Múltipla',
                        variant: _mode == _CalendarMode.multiple
                            ? TrButtonVariant.primary
                            : TrButtonVariant.outline,
                        onPressed: () => _switchMode(_CalendarMode.multiple),
                      ),
                      TrButton(
                        label: 'Intervalo',
                        variant: _mode == _CalendarMode.range
                            ? TrButtonVariant.primary
                            : TrButtonVariant.outline,
                        onPressed: () => _switchMode(_CalendarMode.range),
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.md),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 360),
                    child: TrCalendar(
                      controller: _controller,
                      today: _anchorDate,
                    ),
                  ),
                  SizedBox(height: ds.spacing.md),
                  ListenableBuilder(
                    listenable: _controller,
                    builder: (context, _) {
                      return Text(
                        'Seleção atual: ${_formatSelection()}',
                        style: ds.typography.bodyMedium,
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Onde usar e onde não usar',
            description:
                'Diretrizes para seleção de datas únicas, múltiplas e por intervalo.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use modo intervalo para filtros de período',
                  description:
                      'Relatórios e filtros de data se beneficiam de TrCalendarController.range para selecionar início e fim.',
                  example: const Text(
                    'TrCalendarController.range(initialRange: TrDateRange(inicio, fim))',
                    style: TextStyle(fontFamily: 'monospace'),
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Forneça today para testes determinísticos',
                  description:
                      'Passe a data de referência para evitar dependência do relógio do dispositivo em testes e demonstrações.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Bloqueie datas indisponíveis com predicado',
                  description:
                      'selectableDayPredicate atualiza a semântica para enabled == false e impede a seleção.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não esqueça de liberar o controller externo',
                  description:
                      'Sempre chame controller.dispose() no State pai quando instanciar TrCalendarController manualmente.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use o calendário como entrada de texto de data',
                  description:
                      'Para digitação de data única, prefira TrDateField; o calendário é para exploração visual.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Exemplos em Situações Reais',
            description:
                'Cenários comuns de produção mostrando o TrCalendar em contexto.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                TrCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Agendamento de serviço',
                        style: ds.typography.titleSmall.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: ds.spacing.xxs),
                      Text(
                        'Seleção de uma data única para agendar.',
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                      SizedBox(height: ds.spacing.sm),
                      Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 320),
                          child: TrCalendar(today: _anchorDate),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                TrCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Período do relatório',
                        style: ds.typography.titleSmall.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: ds.spacing.xxs),
                      Text(
                        'Seleção de intervalo para filtros de período.',
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                      SizedBox(height: ds.spacing.sm),
                      Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 320),
                          child: TrCalendar(
                            controller: _rangeExampleController,
                            today: _anchorDate,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                TrCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Dias de folga',
                        style: ds.typography.titleSmall.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: ds.spacing.xxs),
                      Text(
                        'Seleção de múltiplas datas avulsas.',
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                      SizedBox(height: ds.spacing.sm),
                      Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 320),
                          child: TrCalendar(
                            controller: _multipleExampleController,
                            today: _anchorDate,
                          ),
                        ),
                      ),
                    ],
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
