import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrTimeline].
class TimelineOverviewPage extends StatefulWidget {
  /// Creates a [TimelineOverviewPage].
  const TimelineOverviewPage({super.key});

  @override
  State<TimelineOverviewPage> createState() => _TimelineOverviewPageState();
}

class _TimelineOverviewPageState extends State<TimelineOverviewPage> {
  int _count = 4;
  bool _showDetails = true;

  List<TrTimelineItem> _items() {
    final all = <TrTimelineItem>[
      const TrTimelineItem(
        title: 'Documento recebido',
        timestamp: '14:32',
        subtitle: 'Nota Fiscal #12345',
        details: <String>['Emitente: Empresa ABC Ltda', 'Valor: R\$ 5.230,00'],
      ),
      const TrTimelineItem(
        title: 'Análise concluída',
        timestamp: '15:45',
        subtitle: 'OCR processado com sucesso',
        details: <String>['CNPJ: 12.345.678/0001-90', 'Confiança: 98%'],
      ),
      const TrTimelineItem(
        title: 'Validação iniciada',
        timestamp: '16:10',
        subtitle: 'Verificando dados cadastrais',
        details: <String>['Cliente: João Silva', 'Status: Em análise'],
      ),
      const TrTimelineItem(
        title: 'Aprovação pendente',
        timestamp: '17:00',
        subtitle: 'Aguardando confirmação',
        details: <String>['Revisor: Maria Santos', 'Prazo: 24h'],
      ),
      const TrTimelineItem(
        title: 'Alerta de inconsistência',
        timestamp: '17:30',
        subtitle: 'Dados divergentes detectados',
        details: <String>['Campo: Valor total', 'Diferença: R\$ 120,00'],
      ),
    ];
    return all.take(_count).toList();
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrTimeline',
      description:
          'Linha do tempo no estilo "delivery tracking" com conectores, '
          'indicador por evento e conteúdo em TrCard.',
      componentPath: 'lib/src/components/timeline/tr_timeline.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Ajuste a quantidade de eventos e a exibição dos detalhes.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: <Widget>[
                      for (final count in const <int>[2, 3, 4, 5])
                        TrButton(
                          label: '$count eventos',
                          variant: _count == count
                              ? TrButtonVariant.primary
                              : TrButtonVariant.outline,
                          onPressed: () => setState(() => _count = count),
                        ),
                      TrButton(
                        label: _showDetails
                            ? 'Detalhes: Ligados'
                            : 'Detalhes: Desligados',
                        variant: TrButtonVariant.outline,
                        onPressed: () =>
                            setState(() => _showDetails = !_showDetails),
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.md),
                  TrTimeline(
                    items: _showDetails
                        ? _items()
                        : _items()
                              .map(
                                (item) => TrTimelineItem(
                                  title: item.title,
                                  timestamp: item.timestamp,
                                  subtitle: item.subtitle,
                                  details: const <String>[],
                                ),
                              )
                              .toList(),
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Onde usar e onde não usar',
            description:
                'Diretrizes para históricos e acompanhamento de eventos.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use para históricos cronológicos de um registro',
                  description:
                      'Ideal para acompanhar o ciclo de vida de pedidos, documentos e processos.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Ordene do mais recente ou do mais antigo de forma consistente',
                  description:
                      'Mantenha a mesma direção cronológica em toda a aplicação.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Resuma detalhes em poucas linhas por evento',
                  description:
                      'details deve trazer informações curtas; para muito conteúdo, use um detalhe expansível.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use para listas sem ordem temporal',
                  description:
                      'Para conjuntos sem sequência, prefira listas de tiles.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não sobrecarregue com dezenas de eventos visíveis',
                  description:
                      'Considere paginação ou filtros quando houver muitos eventos.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
