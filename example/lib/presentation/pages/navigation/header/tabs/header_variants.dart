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

/// Aba Variantes da documentação de `TrHeader`.
final class HeaderVariants extends ComponentVariantsTab<TrHeader> {
  /// Cria uma [HeaderVariants].
  const HeaderVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrHeader>> get variants => [
    DocumentationVariant<TrHeader>(
      name: 'Raiz (TrHeader)',
      description:
          'Título alinhado à esquerda com tipografia titleLarge e sufixos.',
      example: DocumentationExample<TrHeader>(
        title: 'Cabeçalho raiz',
        description: 'Padrão para telas de primeiro nível.',
        componentBuilder: (_) => TrHeader(
          title: const Text('Visão Geral'),
          suffixes: [
            TrHeaderAction(
              icon: TrIcons.search,
              onPress: () {},
              semanticsLabel: 'Buscar',
            ),
          ],
        ),
        contextBuilder: _framedHeader,
      ),
    ),
    DocumentationVariant<TrHeader>(
      name: 'Aninhado (TrHeader.nested)',
      description:
          'Título centralizado com tipografia titleMedium, prefixos e sufixos.',
      example: DocumentationExample<TrHeader>(
        title: 'Cabeçalho aninhado',
        description: 'Padrão para telas filhas com botão de retorno.',
        componentBuilder: (_) => TrHeader.nested(
          title: const Text('Detalhes'),
          prefixes: [TrHeaderAction.back(onPress: () {})],
          suffixes: [
            TrHeaderAction(
              icon: TrIcons.check,
              onPress: () {},
              semanticsLabel: 'Confirmar',
            ),
          ],
        ),
        contextBuilder: _framedHeader,
      ),
    ),
    DocumentationVariant<TrHeader>(
      name: 'Estilo Customizado (TrHeaderStyle)',
      description:
          'Ajusta cor de fundo, borda, espaçamento e minHeight via copyWith.',
      example: DocumentationExample<TrHeader>(
        title: 'Altura ampliada',
        description: 'Cabeçalho com minHeight 64 e fundo surfaceVariant.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrHeader(
            title: const Text('Analytics'),
            style: TrHeaderStyle.inherit(ds).copyWith(
              backgroundColor: ds.colors.surfaceVariant,
              minHeight: 64,
            ),
          );
        },
        contextBuilder: _framedHeader,
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Ação ativa',
      description: 'Ícone em colors.onSurface respondendo ao toque.',
    ),
    StateItem(
      name: 'Ação desabilitada',
      description: 'onPress: null aplica colors.disabled e bloqueia interação.',
    ),
  ];
}
