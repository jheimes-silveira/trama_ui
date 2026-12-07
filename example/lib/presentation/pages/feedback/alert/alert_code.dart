import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrAlert].
class AlertCodePage extends StatelessWidget {
  /// Creates an [AlertCodePage].
  const AlertCodePage({super.key});

  static const String _basicSnippet = '''
const TrAlert(
  title: Text('Informação'),
  subtitle: Text('Os dados foram atualizados recentemente.'),
)''';

  static const String _variantsSnippet = '''
const TrAlert.destructive(
  title: Text('Erro ao salvar'),
  subtitle: Text('Verifique sua conexão e tente novamente.'),
)

const TrAlert.warning(
  title: Text('Atenção'),
  subtitle: Text('Sua sessão expira em 5 minutos.'),
)

const TrAlert.success(
  title: Text('Pedido aprovado'),
  subtitle: Text('Nota fiscal emitida com sucesso.'),
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrAlert — Código',
      description: 'Exemplos copiáveis e referência completa de propriedades.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico',
            description: 'Alerta padrão com título e subtítulo opcional.',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Construtores Nomeados Semânticos',
            description: 'Atalhos para destructive, warning e success.',
            child: _CopyableSnippet(code: _variantsSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Parâmetros',
            description: 'Contrato público de TrAlert e TrAlertStyle.',
            child: Column(
              children: const <Widget>[
                ParamRow(
                  param: 'title',
                  type: 'Widget',
                  isRequired: true,
                  description: 'Título principal do alerta.',
                ),
                ParamRow(
                  param: 'subtitle',
                  type: 'Widget?',
                  description: 'Texto complementar exibido abaixo do título.',
                ),
                ParamRow(
                  param: 'variant',
                  type: 'TrAlertVariant',
                  defaultValue: 'default_',
                  description: 'Variante semântica (default_, destructive, warning, success).',
                ),
                ParamRow(
                  param: 'icon',
                  type: 'Widget?',
                  defaultValue: 'TrIcons.*',
                  description: 'Ícone opcional sobrescrevendo o padrão da variante.',
                ),
                ParamRow(
                  param: 'style',
                  type: 'TrAlertStyle?',
                  defaultValue: 'inherit(TrTheme)',
                  description: 'Override completo de cores, borda, tipografia e padding.',
                ),
                ParamRow(
                  param: 'semanticsLabel',
                  type: 'String?',
                  description: 'Rótulo explícito para anúncio em liveRegion.',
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
