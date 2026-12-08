import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/documentation_widgets.dart';

/// Documentation page for [TrHeader] (app bar) — substitui o legado `TrAppBar`.
class AppBarPage extends StatelessWidget {
  /// Creates an [AppBarPage].
  const AppBarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrHeader (App Bar)',
      description:
          'Cabeçalho superior com variantes raiz (título à esquerda + ações) e '
          'aninhada (voltar, título central e ações). Substitui o antigo TrAppBar.',
      componentPath: 'lib/src/components/header/tr_header.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Cabeçalho Raiz',
            description:
                'Título alinhado à esquerda com ações de sufixo (buscar, mais).',
            child: _HeaderPreview(
              child: TrHeader(
                title: const Text('Clientes'),
                suffixes: <Widget>[
                  TrHeaderAction(
                    icon: TrIcons.search,
                    onPress: () {},
                    semanticsLabel: 'Buscar',
                  ),
                  TrHeaderAction(
                    icon: TrIcons.moreVertical,
                    onPress: () {},
                    semanticsLabel: 'Mais opções',
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Cabeçalho Aninhado',
            description:
                'Ação de voltar como prefixo, título centralizado e ações.',
            child: _HeaderPreview(
              child: TrHeader.nested(
                title: const Text('Editar cliente'),
                prefixes: <Widget>[TrHeaderAction.back(onPress: () {})],
                suffixes: <Widget>[
                  TrHeaderAction(
                    icon: TrIcons.check,
                    onPress: () {},
                    semanticsLabel: 'Salvar',
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Somente Título',
            description: 'Cabeçalho mínimo sem ações.',
            child: _HeaderPreview(
              child: TrHeader(title: const Text('Configurações')),
            ),
          ),
          const ComponentSection(
            title: 'Parâmetros',
            description: 'Propriedades configuráveis do TrHeader.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                ParamRow(
                  param: 'title',
                  type: 'Widget',
                  isRequired: true,
                  description: 'Widget de título do cabeçalho.',
                ),
                ParamRow(
                  param: 'prefixes',
                  type: 'List<Widget>',
                  description: 'Ações iniciais (construtor aninhado).',
                ),
                ParamRow(
                  param: 'suffixes',
                  type: 'List<Widget>',
                  description: 'Ações finais.',
                ),
                ParamRow(
                  param: 'style',
                  type: 'TrHeaderStyle?',
                  defaultValue: 'inherit(TrTheme)',
                  description: 'Cores, espaçamento e tipografia do cabeçalho.',
                ),
                ParamRow(
                  param: 'safeAreaTop',
                  type: 'bool',
                  defaultValue: 'false',
                  description: 'Aplica o espaçamento de safe area superior.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderPreview extends StatelessWidget {
  const _HeaderPreview({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return Container(
      decoration: BoxDecoration(
        borderRadius: ds.borderRadius.sm,
        border: Border.all(color: ds.colors.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          child,
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(ds.spacing.md),
            color: ds.colors.surfaceVariant,
            child: Text(
              'Conteúdo da tela',
              style: ds.typography.bodySmall.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
