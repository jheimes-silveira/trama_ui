import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrAccordion].
class AccordionCodePage extends StatelessWidget {
  /// Creates an [AccordionCodePage].
  const AccordionCodePage({super.key});

  static const String _basicSnippet = '''
final controller = TrAccordionController.radio(initialExpanded: 0);

TrAccordion(
  controller: controller,
  children: const [
    TrAccordionItem(
      title: Text('Pergunta 1'),
      child: Text('Resposta 1'),
    ),
    TrAccordionItem(
      title: Text('Pergunta 2'),
      child: Text('Resposta 2'),
    ),
  ],
)''';

  static const String _boundedSnippet = '''
final controller = TrAccordionController(
  min: 1,
  max: 2,
  initialExpanded: const {0},
);''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrAccordion — Código',
      description: 'Exemplos copiáveis e contrato público de TrAccordion.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico (Modo Radio)',
            description:
                'Acordeão com no máximo um item aberto simultaneamente.',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Limites Mínimo e Máximo',
            description: 'Restrinja quantas seções podem permanecer abertas.',
            child: _CopyableSnippet(code: _boundedSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Parâmetros',
            description:
                'Contrato público de TrAccordion e TrAccordionController.',
            child: Column(
              children: const <Widget>[
                ParamRow(
                  param: 'children',
                  type: 'List<TrAccordionItem>',
                  isRequired: true,
                  description: 'Lista ordenada de itens expansíveis.',
                ),
                ParamRow(
                  param: 'controller',
                  type: 'TrAccordionController?',
                  defaultValue: 'interno',
                  description:
                      'Gerencia índices expandidos e restrições min/max.',
                ),
                ParamRow(
                  param: 'style',
                  type: 'TrAccordionStyle?',
                  defaultValue: 'inherit(TrTheme)',
                  description:
                      'Customização de tipografia, espaçamentos e divisores.',
                ),
                ParamRow(
                  param: 'onExpandedChanged',
                  type: 'ValueChanged<Set<int>>?',
                  description:
                      'Notificado sempre que o conjunto expandido muda.',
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
