import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrPortal].
class PortalCodePage extends StatelessWidget {
  /// Creates a [PortalCodePage].
  const PortalCodePage({super.key});

  static const String _basicSnippet = '''
final _controller = TrPortalController();

TrPortal(
  controller: _controller,
  targetAnchor: AlignmentDirectional.bottomStart,
  followerAnchor: AlignmentDirectional.topStart,
  offset: const Offset(0, 6),
  portalBuilder: (context, controller) => Material(
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Text('Conteúdo flutuante'),
    ),
  ),
  child: TrButton(
    label: 'Alternar',
    onPressed: _controller.toggle,
  ),
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrPortal — Código',
      description: 'Exemplo copiável e referência de parâmetros.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso com TrPortalController',
            description: 'Gerencie exibição via show(), hide() e toggle().',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Parâmetros',
            description: 'Contrato público de TrPortal e TrPortalController.',
            child: Column(
              children: const <Widget>[
                ParamRow(
                  param: 'portalBuilder',
                  type: 'TrPortalBuilder',
                  isRequired: true,
                  description: 'Construtor sob demanda do conteúdo no Overlay.',
                ),
                ParamRow(
                  param: 'child',
                  type: 'Widget',
                  isRequired: true,
                  description: 'Widget alvo ao qual o portal é ancorado.',
                ),
                ParamRow(
                  param: 'controller',
                  type: 'TrPortalController?',
                  defaultValue: 'interno',
                  description: 'Controller externo de visibilidade.',
                ),
                ParamRow(
                  param: 'targetAnchor',
                  type: 'AlignmentGeometry',
                  defaultValue: 'bottomStart',
                  description: 'Ponto de ancoragem no target.',
                ),
                ParamRow(
                  param: 'followerAnchor',
                  type: 'AlignmentGeometry',
                  defaultValue: 'topStart',
                  description: 'Ponto do overlay alinhado ao target.',
                ),
                ParamRow(
                  param: 'overflow',
                  type: 'TrPortalOverflowStrategy',
                  defaultValue: 'flipThenShift',
                  description: 'Política de recálculo contra bordas da tela.',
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
