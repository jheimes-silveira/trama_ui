import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrItemGroup].
class ItemGroupCodePage extends StatelessWidget {
  /// Creates an [ItemGroupCodePage].
  const ItemGroupCodePage({super.key});

  static const String _basicSnippet = '''
TrItemGroup(
  label: const Text('Configurações'),
  children: [
    TrItem(title: const Text('Perfil'), onPress: () {}),
    TrItem(title: const Text('Notificações'), onPress: () {}),
    TrItem(title: const Text('Segurança'), onPress: () {}),
  ],
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrItemGroup — Código',
      description: 'Exemplos copiáveis e referência completa de propriedades.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico',
            description: 'Agrupamento declarativo com divisores automáticos.',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Parâmetros',
            description: 'Contrato público de TrItemGroup e TrItemGroupStyle.',
            child: Column(
              children: const <Widget>[
                ParamRow(
                  param: 'children',
                  type: 'List<Widget>',
                  isRequired: true,
                  description: 'Itens renderizados dentro do grupo.',
                ),
                ParamRow(
                  param: 'label',
                  type: 'Widget?',
                  description: 'Cabeçalho opcional acima do container.',
                ),
                ParamRow(
                  param: 'description',
                  type: 'Widget?',
                  description: 'Texto auxiliar opcional abaixo do container.',
                ),
                ParamRow(
                  param: 'showDividers',
                  type: 'bool',
                  defaultValue: 'true',
                  description: 'Controla inserção automática de N-1 TrDivider.',
                ),
                ParamRow(
                  param: 'maxHeight',
                  type: 'double?',
                  description: 'Ativa rolagem lazy com altura máxima limitada.',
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
