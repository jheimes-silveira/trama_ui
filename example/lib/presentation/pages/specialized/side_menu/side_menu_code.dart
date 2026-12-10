// ignore_for_file: deprecated_member_use

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for the domain-exclusive [TrSideMenu].
class SideMenuCodePage extends StatelessWidget {
  /// Creates a [SideMenuCodePage].
  const SideMenuCodePage({super.key});

  static const String _basicSnippet = '''
final controller = SideMenuController();

TrSideMenu(
  controller: controller,
  showToggle: true,
  title: const Text('Trama Admin'),
  items: [
    TrSideMenuSectionItem(label: 'PRINCIPAL', colors: colors),
    TrSideMenuMenuItem(
      icon: TrIcons.home,
      label: 'Dashboard',
      targetIndex: 0,
      controller: controller,
      colors: colors,
    ),
    TrSideMenuMenuItem(
      icon: TrIcons.fileText,
      label: 'Documentos',
      badge: '3',
      targetIndex: 1,
      controller: controller,
      colors: colors,
    ),
  ],
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrSideMenu — Código',
      description:
          'Exemplo copiável. TrSideMenu está depreciado — prefira TrSidebar.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico',
            description:
                'Itens são construídos com o controller e as cores do tema.',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          const ComponentSection(
            title: 'Parâmetros de TrSideMenu',
            description: 'Contrato público do menu lateral legado.',
            child: Column(
              children: <Widget>[
                ParamRow(
                  param: 'controller',
                  type: 'SideMenuController',
                  isRequired: true,
                  description: 'Controla o item ativo e o modo de exibição.',
                ),
                ParamRow(
                  param: 'items',
                  type: 'List<SideMenuItem>',
                  isRequired: true,
                  description: 'Itens, seções e espaçadores do menu.',
                ),
                ParamRow(
                  param: 'title',
                  type: 'Widget?',
                  description: 'Cabeçalho do menu.',
                ),
                ParamRow(
                  param: 'footer',
                  type: 'Widget?',
                  description: 'Rodapé do menu.',
                ),
                ParamRow(
                  param: 'showToggle',
                  type: 'bool',
                  defaultValue: 'true',
                  description: 'Exibe o botão de alternância de modo.',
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
