import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

Widget _framedHeader(BuildContext context, TrHeader header) {
  final ds = TrTheme.of(context);
  return Container(
    decoration: BoxDecoration(
      border: Border.all(color: ds.colors.outlineVariant),
      borderRadius: ds.borderRadius.md,
    ),
    clipBehavior: Clip.antiAlias,
    child: header,
  );
}

/// Aba Variantes da documentação de `TrHeader` (App Bar).
final class AppBarVariants extends ComponentVariantsTab<TrHeader> {
  /// Cria uma [AppBarVariants].
  const AppBarVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrHeader>> get variants => [
    DocumentationVariant<TrHeader>(
      name: 'Cabeçalho Raiz (TrHeader)',
      description:
          'Título alinhado à esquerda com tipografia titleLarge e ações de '
          'sufixo à direita.',
      example: DocumentationExample<TrHeader>(
        title: 'Raiz com ações',
        description: 'Ideal para abas principais da aplicação.',
        componentBuilder: (_) => TrHeader(
          title: const Text('Clientes'),
          suffixes: [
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
        contextBuilder: _framedHeader,
      ),
    ),
    DocumentationVariant<TrHeader>(
      name: 'Cabeçalho Aninhado (TrHeader.nested)',
      description:
          'Título centralizado com tipografia titleMedium, suporte a prefixos '
          '(ex.: voltar) e sufixos.',
      example: DocumentationExample<TrHeader>(
        title: 'Aninhado com voltar e salvar',
        description: 'Padrão para telas filhas na pilha de navegação.',
        componentBuilder: (_) => TrHeader.nested(
          title: const Text('Editar cliente'),
          prefixes: [TrHeaderAction.back(onPress: () {})],
          suffixes: [
            TrHeaderAction(
              icon: TrIcons.check,
              onPress: () {},
              semanticsLabel: 'Salvar',
            ),
          ],
        ),
        contextBuilder: _framedHeader,
      ),
    ),
    DocumentationVariant<TrHeader>(
      name: 'Estilo Customizado (TrHeaderStyle)',
      description:
          'Sobrescreve cor de fundo, borda, espaçamento e altura mínima via '
          'TrHeaderStyle.inherit(theme).copyWith(...).',
      example: DocumentationExample<TrHeader>(
        title: 'Fundo secundário elevado',
        description: 'Usa surfaceContainerHighest com altura mínima de 64px.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrHeader(
            title: const Text('Relatórios'),
            style: TrHeaderStyle.inherit(ds).copyWith(
              backgroundColor: ds.colors.surfaceContainerHighest,
              minHeight: 64,
            ),
            suffixes: [
              TrHeaderAction(
                icon: TrIcons.download,
                onPress: () {},
                semanticsLabel: 'Exportar',
              ),
            ],
          );
        },
        contextBuilder: _framedHeader,
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Ação habilitada',
      description:
          'TrHeaderAction com onPress definido renderiza ícone em onSurface '
          'com feedback tátil de TrTappable.',
    ),
    StateItem(
      name: 'Ação desabilitada',
      description:
          'TrHeaderAction com onPress: null renderiza ícone em colors.disabled '
          'e desativa o toque.',
    ),
  ];
}
