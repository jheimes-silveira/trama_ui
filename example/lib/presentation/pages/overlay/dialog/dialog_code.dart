import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for `TrDialog`.
class DialogCodePage extends StatelessWidget {
  /// Creates a [DialogCodePage].
  const DialogCodePage({super.key});

  static const String _basicSnippet = '''
await showTrDialog<bool>(
  context: context,
  builder: (dialogContext) => TrDialog(
    title: const Text('Confirmar ação'),
    body: const Text('Deseja prosseguir com o envio?'),
    actions: [
      TrButton(
        label: 'Cancelar',
        variant: TrButtonVariant.outline,
        onPressed: () => Navigator.of(dialogContext).pop(false),
      ),
      TrButton(
        label: 'Confirmar',
        onPressed: () => Navigator.of(dialogContext).pop(true),
      ),
    ],
  ),
);''';

  static const String _lockedSnippet = '''
await showTrDialog<void>(
  context: context,
  barrierDismissible: false,
  builder: (dialogContext) => TrDialog.vertical(
    title: const Text('Termo obrigatório'),
    body: const Text('Aceite os termos para continuar.'),
    actions: [
      TrButton(
        label: 'Aceitar e fechar',
        onPressed: () => Navigator.of(dialogContext).pop(),
      ),
    ],
  ),
);''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrDialog — Código',
      description: 'Exemplos copiáveis e referência de propriedades.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso com showTrDialog',
            description:
                'Abertura modal com retorno tipado e ações horizontais.',
            child: _DialogCodeSnippet(code: _basicSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Diálogo Não-Dismissível e Ações Verticais',
            description: 'Bloqueio de toque no scrim e tecla Escape.',
            child: _DialogCodeSnippet(code: _lockedSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Parâmetros',
            description: 'Contrato público de TrDialog e showTrDialog.',
            child: Column(
              children: const <Widget>[
                ParamRow(
                  param: 'title',
                  type: 'Widget?',
                  description: 'Título exibido no topo do diálogo.',
                ),
                ParamRow(
                  param: 'body',
                  type: 'Widget?',
                  description:
                      'Conteúdo descritivo principal com scroll automático.',
                ),
                ParamRow(
                  param: 'actions',
                  type: 'List<Widget>',
                  defaultValue: 'const []',
                  description: 'Botões de ação exibidos no rodapé do diálogo.',
                ),
                ParamRow(
                  param: 'direction',
                  type: 'Axis?',
                  defaultValue: 'Axis.horizontal',
                  description: 'Direção das ações (horizontal, vertical ou adaptativa quando null).',
                ),
                ParamRow(
                  param: 'barrierDismissible',
                  type: 'bool',
                  defaultValue: 'true',
                  description: 'Define se toque no scrim e tecla Escape fecham o diálogo.',
                ),
                ParamRow(
                  param: 'style',
                  type: 'TrDialogStyle?',
                  defaultValue: 'inherit(TrTheme)',
                  description: 'Override completo de cores, bordas, sombras e tipografia.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DialogCodeSnippet extends StatelessWidget {
  const _DialogCodeSnippet({required this.code, required this.ds});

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
