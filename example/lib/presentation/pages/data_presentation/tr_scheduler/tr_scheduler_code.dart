import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code snippets and API reference for [TrScheduler].
class TrSchedulerCodePage extends StatelessWidget {
  /// Creates a [TrSchedulerCodePage].
  const TrSchedulerCodePage({super.key});

  Widget _snippet(BuildContext context, String code) {
    final ds = TrTheme.of(context);
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: ds.colors.surfaceContainerHighest,
        borderRadius: ds.borderRadius.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: SelectableText(
                  code,
                  style: ds.typography.bodySmall.copyWith(
                    fontFamily: 'monospace',
                    color: ds.colors.onSurface,
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.copy, size: 18),
                tooltip: 'Copiar código',
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: code));
                  ScaffoldMessenger.maybeOf(context)?.showSnackBar(
                    const SnackBar(content: Text('Código copiado.')),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrScheduler — Código',
      description:
          'Copie e adapte: modelo mínimo com controllers, uso em situação real com toolbar '
          'de navegação e personalização via TrSchedulerTheme/TrSchedulerStyle.',
      componentPath: 'lib/src/components/scheduler/tr_scheduler.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso básico',
            description:
                'Controllers + widget em uma tela com altura limitada.',
            child: _snippet(
              context,
              "import 'package:trama_ui/trama_ui.dart';\n\n"
              'final eventsController = TrSchedulerEventsController(\n'
              '  initialEvents: [\n'
              '    TrSchedulerEvent(\n'
              '      start: DateTime.utc(2026, 6, 15, 9),\n'
              '      end: DateTime.utc(2026, 6, 15, 10),\n'
              "      title: 'Daily',\n"
              '    ),\n'
              '  ],\n'
              ');\n'
              'final controller = TrSchedulerController(\n'
              '  viewConfiguration: const TrSchedulerMultiDayViewConfiguration(),\n'
              '  initialDate: DateTime.utc(2026, 6, 15),\n'
              ');\n\n'
              'SizedBox(\n'
              '  height: 520,\n'
              '  child: TrScheduler(\n'
              '    controller: controller,\n'
              '    eventsController: eventsController,\n'
              '    onEventTapped: controller.selectEvent,\n'
              '  ),\n'
              ')\n',
            ),
          ),
          ComponentSection(
            title: 'Uso em situação real — toolbar de navegação',
            description: 'Barra superior própria (Anterior/Hoje/Próximo + seletor de vista) controlando o scheduler.',
            child: _snippet(
              context,
              'Column(\n'
              '  children: [\n'
              '    Row(children: [\n'
              "      TextButton(onPressed: controller.jumpToPreviousPage, child: const Text('Anterior')),\n"
              "      TextButton(onPressed: () => controller.jumpToDate(DateTime.utc(2026, 6, 15)), child: const Text('Hoje')),\n"
              "      TextButton(onPressed: controller.jumpToNextPage, child: const Text('Próximo')),\n"
              '      const Spacer(),\n'
              '      SegmentedButton<TrSchedulerViewConfiguration>(\n'
              '        segments: const [\n'
              "          ButtonSegment(value: TrSchedulerDayViewConfiguration(), label: Text('Dia')),\n"
              "          ButtonSegment(value: TrSchedulerMultiDayViewConfiguration(), label: Text('Semana')),\n"
              "          ButtonSegment(value: TrSchedulerMonthViewConfiguration(), label: Text('Mês')),\n"
              "          ButtonSegment(value: TrSchedulerScheduleViewConfiguration(), label: Text('Agenda')),\n"
              '        ],\n'
              '        selected: {controller.viewConfiguration},\n'
              '        onSelectionChanged: (s) => controller.viewConfiguration = s.first,\n'
              '      ),\n'
              '    ]),\n'
              '    Expanded(child: TrScheduler(controller: controller, eventsController: eventsController)),\n'
              '  ],\n'
              ')\n',
            ),
          ),
          ComponentSection(
            title: 'Uso avançado — tema e bloco personalizado',
            description:
                'Tema registrado no TrTheme principal e eventBuilder para blocos próprios. '
                'Acessibilidade via semanticsLabel.',
            child: _snippet(
              context,
              '// main.dart — tema principal com scheduler customizado\n'
              'MaterialApp(\n'
              '  theme: TrTheme.light(\n'
              '    schedulerTheme: TrSchedulerTheme.fromTrTheme(TrTheme.light().extension<TrTheme>()!)\n'
              "        .copyWith(style: TrSchedulerStyle.inherit(theme).copyWith(hourHeight: 64)),\n"
              '  ),\n'
              ')\n\n'
              '// Na tela — bloco próprio + acessibilidade\n'
              'TrScheduler(\n'
              '  controller: controller,\n'
              '  eventsController: eventsController,\n'
              '  semanticsLabel: \'Agenda da semana\',\n'
              '  eventBuilder: (context, event, isSelected) => Container(\n'
              '    color: isSelected ? Colors.indigo : Colors.indigo.shade100,\n'
              "    child: Text(event.title),\n"
              '  ),\n'
              '  onSlotTapped: (dateTime) { /* abrir formulário de novo evento */ },\n'
              '  onEventRescheduled: (event) { /* persistir novo horário */ },\n'
              ')\n',
            ),
          ),
          ComponentSection(
            title: 'Parâmetros de TrScheduler',
            description: 'API pública do widget principal.',
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                ParamRow(
                  param: 'controller',
                  type: 'TrSchedulerController',
                  isRequired: true,
                  description:
                      'Navegação, vista atual, seleção e overlay de dia.',
                ),
                ParamRow(
                  param: 'eventsController',
                  type: 'TrSchedulerEventsController<TrSchedulerEvent>',
                  isRequired: true,
                  description:
                      'Fonte de eventos; o widget reconstrói a cada mutação.',
                ),
                ParamRow(
                  param: 'style',
                  type: 'TrSchedulerStyle?',
                  description:
                      'Sobrescrita pontual de estilo (prioridade máxima).',
                ),
                ParamRow(
                  param: 'theme',
                  type: 'TrSchedulerTheme?',
                  description: 'Sobrescrita do tema do scheduler (prioridade sobre a extensão do ThemeData).',
                ),
                ParamRow(
                  param: 'eventBuilder',
                  type: 'TrSchedulerEventWidgetBuilder?',
                  description: 'Construtor de bloco personalizado para grade horária e agenda.',
                ),
                ParamRow(
                  param: 'onEventTapped',
                  type: 'TrSchedulerEventCallback?',
                  description: 'Chamado ao tocar em um evento (após selectEvent interno).',
                ),
                ParamRow(
                  param: 'onEventRescheduled',
                  type: 'TrSchedulerEventCallback?',
                  description:
                      'Chamado após arrastar o evento para outro horário/dia.',
                ),
                ParamRow(
                  param: 'onEventResized',
                  type: 'TrSchedulerEventCallback?',
                  description:
                      'Chamado após redimensionar pelas bordas do bloco.',
                ),
                ParamRow(
                  param: 'onSlotTapped',
                  type: 'TrSchedulerSlotTapCallback?',
                  description: 'Chamado ao tocar em horário/dia vazio (slot de criação).',
                ),
                ParamRow(
                  param: 'allowReorder',
                  type: 'bool',
                  defaultValue: 'true',
                  description: 'Habilita arrastar/redimensionar (respeita interaction do evento).',
                ),
                ParamRow(
                  param: 'scrollController',
                  type: 'ScrollController?',
                  description: 'Scroll externo opcional da grade/agenda.',
                ),
                ParamRow(
                  param: 'semanticsLabel',
                  type: 'String?',
                  defaultValue: "'Agenda'",
                  description: 'Rótulo acessível do contêiner do scheduler.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Propriedades de TrSchedulerStyle',
            description: 'Tokens customizáveis via TrSchedulerStyle.inherit(theme).copyWith(...).',
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                ParamRow(
                  param: 'backgroundColor / headerBackgroundColor',
                  type: 'Color',
                  description:
                      'Fundos da grade e do cabeçalho (surface do tema).',
                ),
                ParamRow(
                  param: 'gridLineColor',
                  type: 'Color',
                  description:
                      'Linhas de hora e divisores de dia (outlineVariant).',
                ),
                ParamRow(
                  param: 'todayIndicatorColor',
                  type: 'Color',
                  description:
                      'Círculo do dia atual no cabeçalho/mês (primary).',
                ),
                ParamRow(
                  param: 'timeIndicatorColor',
                  type: 'Color',
                  description:
                      'Linha do horário atual na grade horária (error).',
                ),
                ParamRow(
                  param: 'eventBackgroundColor',
                  type: 'Color',
                  description: 'Cor padrão dos blocos sem color própria (primaryContainer).',
                ),
                ParamRow(
                  param: 'eventSelectedBorderColor',
                  type: 'Color',
                  description: 'Borda do evento selecionado (primary).',
                ),
                ParamRow(
                  param: 'eventBorderRadius / eventPadding',
                  type: 'BorderRadiusGeometry / EdgeInsetsGeometry',
                  description: 'Geometria e respiro interno dos blocos (borderRadius.sm / spacing).',
                ),
                ParamRow(
                  param: 'headerHeight / timeGutterWidth',
                  type: 'double',
                  defaultValue: '56.0 / 52.0',
                  description: 'Altura do cabeçalho de dias e largura da coluna de horas.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
