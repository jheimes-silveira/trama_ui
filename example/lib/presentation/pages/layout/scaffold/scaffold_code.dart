import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrScaffold].
class ScaffoldCodePage extends StatelessWidget {
  /// Creates a [ScaffoldCodePage].
  const ScaffoldCodePage({super.key});

  static const String _basicSnippet = '''
TrScaffold(
  header: const Text('Cabeçalho'),
  sidebar: const SizedBox(width: 220, child: Text('Menu')),
  footer: const Text('Rodapé'),
  childPad: true,
  child: const Text('Conteúdo principal'),
)''';

  static const String _bottomBarSnippet = '''
final controller = TrScrollController();

TrScaffold(
  controller: controller,
  body: ListView(children: const [Text('Formulário')]),
  fixedBottomBar: TrFixedBottomBar(
    style: TrFixedBottomBarStyle.row,
    textNegative: 'Cancelar',
    onPressedNegative: () {},
    textPositive: 'Salvar',
    isLoadingPositive: isSaving,
    onPressedPositive: onSave,
  ),
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrScaffold — Código',
      description: 'Exemplos copiáveis e referência de propriedades.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Composição com Slots Estruturais',
            description: 'Combine header, sidebar, footer e childPad.',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Com TrScrollController e TrFixedBottomBar',
            description: 'Preserva API de scroll sincronizado e ações fixas.',
            child: _CopyableSnippet(code: _bottomBarSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Parâmetros',
            description: 'Contrato público de TrScaffold e TrScaffoldStyle.',
            child: Column(
              children: const <Widget>[
                ParamRow(
                  param: 'body / child',
                  type: 'Widget?',
                  isRequired: true,
                  description:
                      'Conteúdo principal da tela (ao menos um obrigatório).',
                ),
                ParamRow(
                  param: 'header',
                  type: 'Widget?',
                  description: 'Slot superior acima do conteúdo.',
                ),
                ParamRow(
                  param: 'sidebar',
                  type: 'Widget?',
                  description:
                      'Painel lateral persistente ao lado da área principal.',
                ),
                ParamRow(
                  param: 'footer',
                  type: 'Widget?',
                  description: 'Slot inferior estrutural abaixo do conteúdo.',
                ),
                ParamRow(
                  param: 'fixedBottomBar',
                  type: 'TrFixedBottomBar?',
                  description:
                      'Barra de ações fixa acima da bottomNavigationBar.',
                ),
                ParamRow(
                  param: 'style',
                  type: 'TrScaffoldStyle?',
                  defaultValue: 'inherit(TrTheme)',
                  description: 'Cores de fundo, sidebar e padding de conteúdo.',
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
