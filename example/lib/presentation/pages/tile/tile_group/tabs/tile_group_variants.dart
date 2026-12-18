import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Variantes da documentação de `TrTileGroup`.
final class TileGroupVariants extends ComponentVariantsTab<TrTileGroup> {
  /// Cria uma [TileGroupVariants].
  const TileGroupVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrTileGroup>> get variants => [
    DocumentationVariant<TrTileGroup>(
      name: 'Com Divisores (padrão)',
      description: 'Insere TrDivider automaticamente entre filhos adjacentes.',
      example: DocumentationExample<TrTileGroup>(
        title: 'Grupo padrão',
        description: 'Borda externa compartilhada e divisores internos.',
        componentBuilder: (context) => TrTileGroup(
          label: const Text('Geral'),
          children: [
            TrTile(
              title: const Text('Aparência'),
              suffix: const TrIcon(TrIcons.chevronRight),
              onPress: () {},
            ),
            TrTile(
              title: const Text('Idioma'),
              suffix: const TrIcon(TrIcons.chevronRight),
              onPress: () {},
            ),
          ],
        ),
      ),
    ),
    DocumentationVariant<TrTileGroup>(
      name: 'Sem Divisores (showDividers: false)',
      description: 'Remove as linhas horizontais entre tiles.',
      example: DocumentationExample<TrTileGroup>(
        title: 'Lista contínua',
        description: 'Visual mais limpo sem separadores.',
        componentBuilder: (context) => TrTileGroup(
          showDividers: false,
          children: [
            TrTile(title: const Text('Resumo diário'), onPress: () {}),
            TrTile(title: const Text('Resumo semanal'), onPress: () {}),
          ],
        ),
      ),
    ),
    DocumentationVariant<TrTileGroup>(
      name: 'Estado de Erro (error)',
      description:
          'Aplica errorBorderColor na borda externa e exibe a mensagem abaixo '
          'do grupo.',
      example: DocumentationExample<TrTileGroup>(
        title: 'Validação com erro',
        description: 'Destaque visual de pendência.',
        componentBuilder: (context) => TrTileGroup(
          label: const Text('Verificação'),
          error: const Text('Ao menos um método de recuperação é obrigatório.'),
          children: [
            TrTile(
              title: const Text('E-mail alternativo'),
              details: const Text('Não definido'),
              onPress: () {},
            ),
            TrTile(
              title: const Text('Telefone SMS'),
              details: const Text('Não definido'),
              onPress: () {},
            ),
          ],
        ),
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Normal',
      description: 'Borda externa em borderColor (outlineVariant).',
    ),
    StateItem(
      name: 'Erro',
      description:
          'Quando error != null, borda assume errorBorderColor (error) e '
          'description é substituída pela mensagem de erro.',
    ),
    StateItem(
      name: 'Rolável',
      description:
          'Quando maxHeight != null, renderiza ListView.separated com altura '
          'máxima limitada.',
    ),
  ];
}
