import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for `TrToast` and `showTrToast`.
class ToastCodePage extends StatelessWidget {
  /// Creates a [ToastCodePage].
  const ToastCodePage({super.key});

  static const String _basicSnippet = '''
showTrToast(
  context: context,
  variant: TrToastVariant.success,
  title: const Text('Alterações salvas'),
  description: const Text('O registro foi atualizado.'),
  duration: const Duration(seconds: 3),
);''';

  static const String _toasterSnippet = '''
TrToaster(
  alignment: Alignment.topCenter,
  child: Builder(
    builder: (ctx) => TrButton(
      label: 'Notificar',
      onPressed: () => showTrToast(
        context: ctx,
        title: const Text('Primeiro aviso'),
        showCloseButton: true,
      ),
    ),
  ),
);''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrToast — Código',
      description: 'Exemplos copiáveis e referência de API.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Disparo Rápido com showTrToast',
            description: 'Funciona dentro de um TrToaster ou diretamente sobre o Overlay raiz.',
            child: _ToastCodeSnippet(code: _basicSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Configurando Alinhamento com TrToaster',
            description: 'Centraliza alinhamento e limite de empilhamento para a árvore.',
            child: _ToastCodeSnippet(code: _toasterSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Parâmetros',
            description: 'Contrato público de showTrToast e TrToast.',
            child: Column(
              children: const <Widget>[
                ParamRow(
                  param: 'title',
                  type: 'Widget',
                  isRequired: true,
                  description: 'Título principal da notificação.',
                ),
                ParamRow(
                  param: 'description',
                  type: 'Widget?',
                  description: 'Texto complementar opcional.',
                ),
                ParamRow(
                  param: 'variant',
                  type: 'TrToastVariant',
                  defaultValue: 'default_',
                  description: 'Variante visual (default_, success, warning, destructive).',
                ),
                ParamRow(
                  param: 'duration',
                  type: 'Duration?',
                  defaultValue: '4s',
                  description:
                      'Tempo até o auto-dismiss; null mantém persistente.',
                ),
                ParamRow(
                  param: 'swipeToDismiss',
                  type: 'bool',
                  defaultValue: 'true',
                  description:
                      'Habilita gesto horizontal de arraste para fechar.',
                ),
                ParamRow(
                  param: 'alignment',
                  type: 'AlignmentGeometry?',
                  defaultValue: 'bottomEnd',
                  description: 'Posição dos toasts empilhados na viewport.',
                ),
                ParamRow(
                  param: 'style',
                  type: 'TrToastStyle?',
                  defaultValue: 'inherit(TrTheme)',
                  description: 'Override de cores, margens, sombras e duração.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ToastCodeSnippet extends StatelessWidget {
  const _ToastCodeSnippet({required this.code, required this.ds});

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
