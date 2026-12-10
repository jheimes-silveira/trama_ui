import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrItem].
class ItemCodePage extends StatelessWidget {
  /// Creates an [ItemCodePage].
  const ItemCodePage({super.key});

  static const String _basicSnippet = '''
TrItem(
  prefix: TrIcon(TrIcons.user),
  title: const Text('Perfil'),
  subtitle: const Text('Dados cadastrais e preferências'),
  suffix: TrIcon(TrIcons.chevronRight),
  onPress: () {},
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrItem — Código',
      description: 'Exemplos copiáveis e referência de propriedades.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico',
            description: 'Composição flexível com slots semânticos.',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Parâmetros',
            description: 'Contrato público de TrItem e TrItemStyle.',
            child: Column(
              children: const <Widget>[
                ParamRow(
                  param: 'title',
                  type: 'Widget',
                  isRequired: true,
                  description: 'Conteúdo principal do item.',
                ),
                ParamRow(
                  param: 'subtitle',
                  type: 'Widget?',
                  description: 'Linha secundária abaixo de title.',
                ),
                ParamRow(
                  param: 'prefix',
                  type: 'Widget?',
                  description: 'Slot inicial para ícone ou avatar.',
                ),
                ParamRow(
                  param: 'details',
                  type: 'Widget?',
                  description: 'Metadado exibido antes do suffix.',
                ),
                ParamRow(
                  param: 'suffix',
                  type: 'Widget?',
                  description: 'Slot final para chevron, badge ou ação.',
                ),
                ParamRow(
                  param: 'enabled',
                  type: 'bool',
                  defaultValue: 'true',
                  description: 'Habilita ou bloqueia interação.',
                ),
                ParamRow(
                  param: 'selected',
                  type: 'bool',
                  defaultValue: 'false',
                  description: 'Aplica destaque visual e semântico de seleção.',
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
