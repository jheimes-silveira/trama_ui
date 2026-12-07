import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrCalendar].
class CalendarVariantsPage extends StatefulWidget {
  /// Creates a [CalendarVariantsPage].
  const CalendarVariantsPage({super.key});

  @override
  State<CalendarVariantsPage> createState() => _CalendarVariantsPageState();
}

class _CalendarVariantsPageState extends State<CalendarVariantsPage> {
  late final TrSingleCalendarController _restrictedController =
      TrCalendarController.date(
        initialMonth: TrLocalDate(2026, 6, 10),
        start: TrLocalDate(2026, 6, 5),
        end: TrLocalDate(2026, 6, 25),
        selectableDayPredicate: (date) => date.day != 20 && date.weekday != 7,
      );

  @override
  void dispose() {
    _restrictedController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrCalendar â€” Variantes',
      description:
          'Bloqueios por start/end e selectableDayPredicate, alÃ©m dos trÃªs controllers nativos.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Com Limites e Predicado de Dias Bloqueados',
            description:
                'Intervalo [05..25/06/2026], domingos e dia 20 bloqueados via selectableDayPredicate.',
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 360),
              child: TrCalendar(
                controller: _restrictedController,
                today: TrLocalDate(2026, 6, 10),
              ),
            ),
          ),
          SizedBox(height: ds.spacing.md),
          const ComponentSection(
            title: 'Controllers DisponÃ­veis',
            description: 'FÃ¡bricas tipadas em TrCalendarController.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'TrCalendarController.date',
                  description: 'SeleÃ§Ã£o Ãºnica retornando TrLocalDate?.',
                ),
                VariantItem(
                  name: 'TrCalendarController.dates',
                  description: 'SeleÃ§Ã£o mÃºltipla retornando Set<TrLocalDate>.',
                ),
                VariantItem(
                  name: 'TrCalendarController.range',
                  description: 'SeleÃ§Ã£o de intervalo retornando TrDateRange?.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
