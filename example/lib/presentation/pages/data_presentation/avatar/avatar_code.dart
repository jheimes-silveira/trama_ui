import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrAvatar].
class AvatarCodePage extends StatelessWidget {
  /// Creates an [AvatarCodePage].
  const AvatarCodePage({super.key});

  static const String _basicSnippet = '''
const TrAvatar(
  fallback: Text('JD'),
  semanticsLabel: 'João Duarte',
)''';

  static const String _networkSnippet = '''
TrAvatar(
  image: const NetworkImage('https://exemplo.com/avatar.png'),
  fallback: const Text('MS'),
  size: 48,
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrAvatar — Código',
      description: 'Exemplos copiáveis e referência completa de propriedades.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Fallback de Iniciais',
            description: 'Avatar com iniciais estilizadas pelo tema ativo.',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Com ImageProvider e Fallback',
            description:
                'Fallback exibido durante carregamento ou falha de rede.',
            child: _CopyableSnippet(code: _networkSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Parâmetros',
            description: 'Contrato público de TrAvatar e TrAvatarStyle.',
            child: Column(
              children: const <Widget>[
                ParamRow(
                  param: 'image',
                  type: 'ImageProvider<Object>?',
                  description: 'Provedor de imagem opcional.',
                ),
                ParamRow(
                  param: 'fallback',
                  type: 'Widget?',
                  defaultValue: 'TrIcon(TrIcons.user)',
                  description: 'Widget exibido na ausência ou erro da imagem.',
                ),
                ParamRow(
                  param: 'size',
                  type: 'double?',
                  defaultValue: '40.0',
                  description: 'Diâmetro em pixels lógicos.',
                ),
                ParamRow(
                  param: 'style',
                  type: 'TrAvatarStyle?',
                  defaultValue: 'inherit(TrTheme)',
                  description: 'Override de cores, borda, tipografia e raio.',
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
