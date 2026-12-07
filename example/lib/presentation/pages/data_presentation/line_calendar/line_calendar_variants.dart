import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrLineCalendar].
class LineCalendarVariantsPage extends StatefulWidget {
  /// Creates a [LineCalendarVariantsPage].
  const LineCalendarVariantsPage({super.key});

  @override
  State<LineCalendarVariantsPage> createState() =>
      _LineCalendarVariantsPageState();
}

class _LineCalendarVariantsPageState extends State<LineCalendarVariantsPage> {
  late final TrLineCalendarController _restrictedController =
      TrLineCalendarController(
        selectableDayPredicate: (date) => date.day != 20,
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
      title: 'TrLineCalendar â€” Variantes',
      description:
          'Bloqueio de datas especÃ­ficas por selectableDayPredicate e customizaÃ§Ã£o dimensional.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Com Dia 20 Bloqueado por Predicado',
            description:
                'Datas onde selectableDayPredicate retorna false ficam desabilitadas e ignoram toques.',
            child: TrCard(
              child: TrLineCalendar(
                controller: _restrictedController,
                initialScroll: TrLocalDate(2026, 6, 10),
                today: TrLocalDate(2026, 6, 10),
                style: TrLineCalendarStyle.inherit(ds).copyWith(
                  itemWidth: 56,
                  itemHeight: 74,
                ),
              ),
            ),
          ),
          const ComponentSection(
            title: 'Estados de CÃ©lula',
            description: 'Estados visuais suportados na faixa horizontal.',
            child: StateList(
              states: <StateItem>[
                StateItem(
                  name: 'default / today',
                  description: 'Borda outlineVariant ou borda todayIndicatorColor para hoje.',
                ),
                StateItem(
                  name: 'selected',
                  description: 'Fundo TrColors.primary e texto onPrimary.',
                ),
                StateItem(
                  name: 'disabled',
                  description: 'Fundo surfaceVariant, texto disabled e Semantics enabled == false.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
