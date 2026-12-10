import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrLineCalendar].
class LineCalendarCodePage extends StatelessWidget {
  /// Creates a [LineCalendarCodePage].
  const LineCalendarCodePage({super.key});

  static const String _basicSnippet = '''
final controller = TrLineCalendarController(
  selectableDayPredicate: (date) => date.day != 20,
);

TrLineCalendar(
  controller: controller,
  initialScroll: TrLocalDate(2026, 6, 10),
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrLineCalendar — Código',
      description: 'Exemplos copiáveis e referência completa de propriedades.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico',
            description: 'Scroll horizontal virtualizado com ListView.builder.',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Parâmetros',
            description:
                'Contrato público de TrLineCalendar e TrLineCalendarStyle.',
            child: Column(
              children: const <Widget>[
                ParamRow(
                  param: 'controller',
                  type: 'TrLineCalendarController?',
                  defaultValue: 'interno',
                  description: 'Gerencia a data TrLocalDate? selecionada.',
                ),
                ParamRow(
                  param: 'initialScroll',
                  type: 'TrLocalDate?',
                  description: 'Data inicialmente alinhada na área visível.',
                ),
                ParamRow(
                  param: 'start / end',
                  type: 'TrLocalDate?',
                  description: 'Limites inferior e superior da faixa de datas.',
                ),
                ParamRow(
                  param: 'selectableDayPredicate',
                  type: 'bool Function(TrLocalDate)?',
                  description: 'Bloqueia seleção de datas que retornam false.',
                ),
                ParamRow(
                  param: 'style',
                  type: 'TrLineCalendarStyle?',
                  defaultValue: 'inherit(TrTheme)',
                  description:
                      'Customização de largura, altura, espaçamento e cores.',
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
