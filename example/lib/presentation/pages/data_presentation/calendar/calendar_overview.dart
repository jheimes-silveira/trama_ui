import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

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

  @override
  void initState() {
    super.initState();
    _controller = _buildController(_mode);
  }

  @override
  void dispose() {
    _controller.dispose();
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
          'CalendÃ¡rio mensal/anual sobre TrLocalDate, TrDateRange e TrLocalizations, suportando seleÃ§Ã£o Ãºnica, mÃºltipla e intervalo com navegaÃ§Ã£o rÃ¡pida de mÃªs e ano.',
      componentPath: 'lib/src/components/calendar/tr_calendar.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Alterne entre os modos de seleÃ§Ã£o e toque no cabeÃ§alho mÃªs/ano para navegar rapidamente.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: <Widget>[
                      TrButton(
                        label: 'Ãšnica',
                        variant: _mode == _CalendarMode.single
                            ? TrButtonVariant.primary
                            : TrButtonVariant.outline,
                        onPressed: () => _switchMode(_CalendarMode.single),
                      ),
                      TrButton(
                        label: 'MÃºltipla',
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
                        'SeleÃ§Ã£o atual: ${_formatSelection()}',
                        style: ds.typography.bodyMedium,
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
