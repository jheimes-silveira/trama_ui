import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for `TrPersistentSheet`.
class PersistentSheetCodePage extends StatelessWidget {
  /// Creates a [PersistentSheetCodePage].
  const PersistentSheetCodePage({super.key});

  static const String _declarativeSnippet = '''
final controller = TrPersistentSheetController(initialOpen: true);

TrScaffold(
  body: Center(
    child: TrButton(
      label: 'Ação no Body',
      onPressed: () {}, // Continua clicável com o sheet aberto
    ),
  ),
  bottomSheet: TrPersistentSheet(
    controller: controller,
    builder: (context, ctrl) => Row(
      children: [
        const Expanded(child: Text('Filtros ativos')),
        TrButton(label: 'Fechar', onPressed: ctrl.close),
      ],
    ),
  ),
);''';

  static const String _imperativeSnippet = '''
final controller = showTrPersistentSheet(
  context: context,
  builder: (context, ctrl) => Text('Painel persistente'),
);

// Idempotente: chamar close() mais de uma vez é seguro.
controller.close();
controller.close();''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrPersistentSheet — Código',
      description: 'Exemplos copiáveis e referência de propriedades.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Integrado ao TrScaffold.bottomSheet',
            description: 'Uso declarativo com TrPersistentSheetController.',
            child: _PersistentSheetCodeSnippet(
              code: _declarativeSnippet,
              ds: ds,
            ),
          ),
          ComponentSection(
            title: 'Abertura Imperativa e Fechamento Idempotente',
            description:
                'Retorna TrPersistentSheetController para controle externo.',
            child: _PersistentSheetCodeSnippet(
              code: _imperativeSnippet,
              ds: ds,
            ),
          ),
          ComponentSection(
            title: 'Parâmetros',
            description: 'Contrato público de TrPersistentSheet e Controller.',
            child: Column(
              children: const <Widget>[
                ParamRow(
                  param: 'controller',
                  type: 'TrPersistentSheetController?',
                  description:
                      'Controla open(), close() idempotente e toggle().',
                ),
                ParamRow(
                  param: 'child / builder',
                  type: 'Widget? / TrPersistentSheetBuilder?',
                  isRequired: true,
                  description: 'Conteúdo interno do painel persistente.',
                ),
                ParamRow(
                  param: 'side',
                  type: 'TrSheetSide',
                  defaultValue: 'bottom',
                  description: 'Borda de ancoragem quando usado no modo imperativo/stack.',
                ),
                ParamRow(
                  param: 'draggable',
                  type: 'bool',
                  defaultValue: 'true',
                  description:
                      'Permite recolher o painel por gesto de arraste.',
                ),
                ParamRow(
                  param: 'style',
                  type: 'TrPersistentSheetStyle?',
                  defaultValue: 'inherit(TrTheme)',
                  description: 'Override de cores, bordas, sombras e duração.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PersistentSheetCodeSnippet extends StatelessWidget {
  const _PersistentSheetCodeSnippet({required this.code, required this.ds});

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
