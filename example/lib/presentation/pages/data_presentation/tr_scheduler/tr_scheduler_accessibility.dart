import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guidance for [TrScheduler].
class TrSchedulerAccessibilityPage extends StatelessWidget {
  /// Creates a [TrSchedulerAccessibilityPage].
  const TrSchedulerAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrScheduler — Acessibilidade',
      description:
          'O scheduler expõe o contêiner e cada bloco de evento como alvos semânticos '
          'nomeados, deriva todas as cores dos tokens do tema (claro/escuro com contraste AA) '
          'e mantém alvos de toque/redimensionamento utilizáveis em telas estreitas.',
      componentPath: 'lib/src/components/scheduler/tr_scheduler.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description: 'Conformidade por recurso do componente.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const UsageRule(
                  rule: '1.3.1 Informações e Relações',
                  description:
                      'O contêiner é anunciado como agenda (semanticsLabel) e cada bloco '
                      'como botão com título + intervalo de horários ("Consulta — 09:00 às 10:00"), '
                      'preservando a relação evento↔horário para leitores de tela.',
                ),
                const UsageRule(
                  rule: '4.1.2 Nome, Papel, Valor',
                  description:
                      'Blocos usam Semantics(button: true, label: ...) com nome completo do evento '
                      'e do horário; o evento selecionado é distinguível por borda primary além da cor.',
                ),
                const UsageRule(
                  rule: '1.4.3 Contraste Mínimo',
                  description:
                      'Textos de cabeçalho, horas e blocos derivam de onSurface/onPrimaryContainer '
                      'sobre surface/primaryContainer do TrTheme — legíveis nos temas claro e escuro '
                      'sem cores fixas.',
                ),
                const UsageRule(
                  rule: '1.4.11 Contraste Não Textual',
                  description:
                      'Linha do horário atual (timeIndicatorColor), círculo de hoje '
                      '(todayIndicatorColor) e borda do selecionado usam tokens com contraste '
                      'suficiente contra o fundo da grade.',
                ),
                const UsageRule(
                  rule: '2.5.8 Tamanho Mínimo do Alvo',
                  description:
                      'Blocos horários respeitam altura mínima de layout, a alça de redimensionar '
                      'tem 14px de altura sobre o bloco e a grade rola verticalmente em telas '
                      'estreitas sem truncar horários.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Acessibilidade específica do scheduler.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Informe semanticsLabel quando houver contexto',
                  description:
                      'Em telas com mais de uma agenda ou com título distante, nomeie o contêiner '
                      '(ex.: "Agenda da clínica"). Sem contexto próximo, o padrão "Agenda" basta.',
                  code:
                      "TrScheduler(\n"
                      "  semanticsLabel: 'Agenda da clínica',\n"
                      '  ...\n'
                      ')',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Dê títulos reais aos eventos',
                  description:
                      'Blocos sem título são anunciados apenas pelo horário. Prefira títulos curtos '
                      'e informativos ("Consulta — Ana Paula") a códigos ("Ev. 42").',
                  example: Container(
                    padding: EdgeInsets.all(ds.spacing.sm),
                    decoration: BoxDecoration(
                      color: ds.colors.primaryContainer,
                      borderRadius: ds.borderRadius.sm,
                    ),
                    child: Text(
                      'Consulta — Ana Paula · 09:00 – 10:00',
                      style: ds.typography.labelMedium.copyWith(
                        color: ds.colors.onPrimaryContainer,
                      ),
                    ),
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Ofereça alternativa não-gestual para remarcar',
                  description:
                      'Arrasto por pressão longa não é acessível por teclado/leitor de tela. '
                      'Mantenha uma edição por formulário (tap no evento → editar horário) como caminho equivalente.',
                  code:
                      'onEventTapped: (event) => showEditEventSheet(event),\n'
                      '// o sheet reutiliza eventsController.updateEvent(...)',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não dependa só da cor para distinguir eventos',
                  description:
                      'Cor distinta por tipo é útil, mas título + horário precisam bastar. '
                      'Evite legendas apenas por cor sem texto.',
                  code:
                      '// Evite evento sem título variando apenas color:\n'
                      'TrSchedulerEvent(start: s, end: e, color: color)',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não esconda o scheduler em altura minúscula',
                  description:
                      'Alturas abaixo de ~280px truncam a grade horária e alças. '
                      'Em mobile, prefira a vista Agenda (schedule) em vez de encolher a Semana.',
                  code:
                      '// Prefira em telas estreitas:\n'
                      'viewConfiguration: const TrSchedulerScheduleViewConfiguration()',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use eventBuilder sem Semantics',
                  description:
                      'Blocos customizados substituem o bloco padrão nomeado. '
                      'Envolva o conteúdo em Semantics(button: true, label: ...) no seu builder.',
                  code:
                      'eventBuilder: (context, event, selected) => Semantics(\n'
                      '  button: true,\n'
                      "  label: '\${event.title}',\n"
                      '  child: MyTile(event),\n'
                      ')',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
