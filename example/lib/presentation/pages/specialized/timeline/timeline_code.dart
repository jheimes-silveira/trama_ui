import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrTimeline].
class TimelineCodePage extends StatelessWidget {
  /// Creates a [TimelineCodePage].
  const TimelineCodePage({super.key});

  static const String _basicSnippet = '''
TrTimeline(
  items: const [
    TrTimelineItem(
      title: 'Documento recebido',
      timestamp: '14:32',
      subtitle: 'Nota Fiscal #12345',
      details: ['Emitente: Empresa ABC', 'Valor: R\$ 5.230,00'],
    ),
    TrTimelineItem(
      title: 'Análise concluída',
      timestamp: '15:45',
      accentColor: Color(0xFF2E7D32),
    ),
  ],
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrTimeline — Código',
      description: 'Exemplo copiável e referência de propriedades.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico',
            description: 'Lista de eventos em ordem cronológica.',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          const ComponentSection(
            title: 'Parâmetros de TrTimeline',
            description: 'Contrato público da timeline.',
            child: Column(
              children: <Widget>[
                ParamRow(
                  param: 'items',
                  type: 'List<TrTimelineItem>',
                  isRequired: true,
                  description: 'Eventos exibidos na linha do tempo.',
                ),
                ParamRow(
                  param: 'padding',
                  type: 'EdgeInsetsGeometry',
                  defaultValue: 'EdgeInsets.zero',
                  description: 'Espaçamento externo da timeline.',
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Parâmetros de TrTimelineItem',
            description: 'Modelo de cada evento.',
            child: Column(
              children: <Widget>[
                ParamRow(
                  param: 'title',
                  type: 'String',
                  isRequired: true,
                  description: 'Título do evento.',
                ),
                ParamRow(
                  param: 'timestamp',
                  type: 'String',
                  isRequired: true,
                  description: 'Horário/data exibido no topo à direita.',
                ),
                ParamRow(
                  param: 'subtitle',
                  type: 'String?',
                  description: 'Linha secundária opcional.',
                ),
                ParamRow(
                  param: 'details',
                  type: 'List<String>',
                  defaultValue: '[]',
                  description: 'Linhas de detalhe do evento.',
                ),
                ParamRow(
                  param: 'accentColor',
                  type: 'Color?',
                  description: 'Cor de destaque do indicador/título.',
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
