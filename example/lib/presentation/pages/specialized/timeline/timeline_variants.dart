import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrTimeline].
class TimelineVariantsPage extends StatelessWidget {
  /// Creates a [TimelineVariantsPage].
  const TimelineVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrTimeline — Variantes',
      description:
          'Com/sem detalhes, subtítulo e cores de destaque por evento.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Apenas Título e Horário',
            description: 'Versão compacta para históricos simples.',
            child: TrCard(
              child: TrTimeline(
                items: const <TrTimelineItem>[
                  TrTimelineItem(
                    title: 'Pedido criado',
                    timestamp: '09:00',
                    details: <String>[],
                  ),
                  TrTimelineItem(
                    title: 'Pagamento confirmado',
                    timestamp: '09:30',
                    details: <String>[],
                  ),
                  TrTimelineItem(
                    title: 'Enviado',
                    timestamp: '14:00',
                    details: <String>[],
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Com Subtítulo e Detalhes',
            description: 'Eventos com contexto adicional em linhas.',
            child: TrCard(
              child: TrTimeline(
                items: const <TrTimelineItem>[
                  TrTimelineItem(
                    title: 'Documento recebido',
                    timestamp: '14:32',
                    subtitle: 'Nota Fiscal #12345',
                    details: <String>[
                      'Emitente: Empresa ABC',
                      'Valor: R\$ 5.230,00',
                    ],
                  ),
                  TrTimelineItem(
                    title: 'Análise concluída',
                    timestamp: '15:45',
                    subtitle: 'OCR processado',
                    details: <String>['Confiança: 98%'],
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Cores de Destaque',
            description:
                'accentColor destaca eventos de sucesso, alerta ou erro.',
            child: TrCard(
              child: TrTimeline(
                items: <TrTimelineItem>[
                  TrTimelineItem(
                    title: 'Sucesso',
                    timestamp: '10:00',
                    subtitle: 'Processamento concluído',
                    details: <String>[],
                    accentColor: ds.colors.success,
                  ),
                  TrTimelineItem(
                    title: 'Atenção',
                    timestamp: '10:15',
                    subtitle: 'Revisão necessária',
                    details: <String>[],
                    accentColor: ds.colors.warning,
                  ),
                  TrTimelineItem(
                    title: 'Erro',
                    timestamp: '10:30',
                    subtitle: 'Falha na validação',
                    details: <String>[],
                    accentColor: ds.colors.error,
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
