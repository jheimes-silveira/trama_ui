import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrLineCalendar].
class LineCalendarOverviewPage extends StatefulWidget {
  /// Creates a [LineCalendarOverviewPage].
  const LineCalendarOverviewPage({super.key});

  @override
  State<LineCalendarOverviewPage> createState() =>
      _LineCalendarOverviewPageState();
}

class _LineCalendarOverviewPageState extends State<LineCalendarOverviewPage> {
  static final TrLocalDate _anchorDate = TrLocalDate(2026, 6, 10);

  late final TrLineCalendarController _controller = TrLineCalendarController(
    initialDate: TrLocalDate(2026, 6, 15),
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrLineCalendar',
      description:
          'Faixa horizontal lazy (ListView.builder) para seleção rápida de datas TrLocalDate com rótulos localizados e suporte a bloqueio por predicado.',
      componentPath: 'lib/src/components/line_calendar/tr_line_calendar.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Role horizontalmente e toque em um dia para atualizar o controller.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  TrLineCalendar(
                    controller: _controller,
                    initialScroll: _anchorDate,
                    today: _anchorDate,
                  ),
                  SizedBox(height: ds.spacing.md),
                  ListenableBuilder(
                    listenable: _controller,
                    builder: (context, _) {
                      return Text(
                        'Data selecionada: ${_controller.value?.toIso8601String() ?? 'Nenhuma'}',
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
                'Diretrizes para seleção rápida de datas em faixas horizontais.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use para escolher um dia próximo rapidamente',
                  description:
                      'Agendamentos, entregas e reservas se beneficiam da faixa horizontal com rolagem lazy.',
                  example: TrLineCalendar(
                    initialScroll: _anchorDate,
                    today: _anchorDate,
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Forneça today para destacar a data atual',
                  description:
                      'A borda de destaque ajuda o usuário a se orientar; em testes, fixe a data para determinismo.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Bloqueie datas indisponíveis com predicado',
                  description:
                      'selectableDayPredicate marca os dias como disabled e impede a seleção.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use para seleção de intervalos longos',
                  description:
                      'Para períodos extensos ou múltiplas datas, prefira o TrCalendar mensal.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não remova a rolagem lazy em listas longas',
                  description:
                      'A faixa usa ListView.builder com itemExtent fixo; renderizar tudo de uma vez prejudica a performance.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Exemplos em Situações Reais',
            description:
                'Cenários comuns de produção mostrando o TrLineCalendar em contexto.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                TrCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Data de entrega',
                        style: ds.typography.titleSmall.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: ds.spacing.xxs),
                      Text(
                        'Escolha um dia para receber o pedido.',
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                      SizedBox(height: ds.spacing.sm),
                      TrLineCalendar(
                        controller: _controller,
                        initialScroll: _anchorDate,
                        today: _anchorDate,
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
                        'Vagas disponíveis',
                        style: ds.typography.titleSmall.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: ds.spacing.xxs),
                      Text(
                        'Fins de semana indisponíveis para agendamento.',
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                      SizedBox(height: ds.spacing.sm),
                      TrLineCalendar(
                        initialScroll: _anchorDate,
                        today: _anchorDate,
                        selectableDayPredicate: (date) =>
                            date.weekday != DateTime.saturday &&
                            date.weekday != DateTime.sunday,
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
                        'Agendamento de serviço',
                        style: ds.typography.titleSmall.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: ds.spacing.xxs),
                      Text(
                        'Selecione um horário de atendimento.',
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                      SizedBox(height: ds.spacing.sm),
                      TrLineCalendar(
                        initialScroll: _anchorDate,
                        today: _anchorDate,
                        semanticsLabel: 'Datas de atendimento disponíveis',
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
