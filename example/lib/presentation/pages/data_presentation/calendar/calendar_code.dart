import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrCalendar].
class CalendarCodePage extends StatelessWidget {
  /// Creates a [CalendarCodePage].
  const CalendarCodePage({super.key});

  static const String _singleSnippet = '''
final controller = TrCalendarController.date(
  initialMonth: TrLocalDate(2026, 6, 10),
  selectableDayPredicate: (date) => date.day != 20,
);

TrCalendar(controller: controller)''';

  static const String _rangeSnippet = '''
final rangeController = TrCalendarController.range(
  initialRange: TrDateRange(
    TrLocalDate(2026, 6, 10),
    TrLocalDate(2026, 6, 16),
  ),
);

TrCalendar(controller: rangeController)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrCalendar — Código',
      description: 'Exemplos copiáveis e referência completa de propriedades.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Seleção Única com Predicado',
            description: 'Utiliza TrLocalDate puro sem dependências externas.',
            child: _CopyableSnippet(code: _singleSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Seleção de Intervalo (TrDateRange)',
            description: 'Garante invariante start <= end automaticamente.',
            child: _CopyableSnippet(code: _rangeSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Parâmetros',
            description:
                'Contrato público de TrCalendar e TrCalendarController.',
            child: Column(
              children: const <Widget>[
                ParamRow(
                  param: 'controller',
                  type: 'TrCalendarController?',
                  defaultValue: 'interno',
                  description:
                      'Controla seleção (date/dates/range) e mês exibido.',
                ),
                ParamRow(
                  param: 'selectableDayPredicate',
                  type: 'bool Function(TrLocalDate)?',
                  description:
                      'Desabilita dias específicos quando retorna false.',
                ),
                ParamRow(
                  param: 'start / end',
                  type: 'TrLocalDate?',
                  description: 'Limites mínimo e máximo selecionáveis.',
                ),
                ParamRow(
                  param: 'style',
                  type: 'TrCalendarStyle?',
                  defaultValue: 'inherit(TrTheme)',
                  description:
                      'Override completo de cores, tipografia e raios.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CopyableSnippet extends StatelessWidget {
  const _CopyableSnippet({required this.code, required this.ds});

  final String code;
  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: ds.colors.surfaceContainerHighest,
        borderRadius: ds.borderRadius.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Align(
            alignment: Alignment.centerRight,
            child: TrIconButton(
              icon: TrIcons.copy,
              tooltip: 'Copiar snippet',
              size: 18,
              onPressed: () {
                Clipboard.setData(ClipboardData(text: code));
                ScaffoldMessenger.maybeOf(context)?.showSnackBar(
                  const SnackBar(content: Text('Código copiado!')),
                );
              },
            ),
          ),
          SelectableText(
            code,
            style: ds.typography.bodySmall.copyWith(fontFamily: 'monospace'),
          ),
        ],
      ),
    );
  }
}
