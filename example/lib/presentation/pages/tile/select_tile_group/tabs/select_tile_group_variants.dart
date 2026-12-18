import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Variantes da documentação de `TrSelectTileGroup`.
final class SelectTileGroupVariants
    extends ComponentVariantsTab<TrSelectTileGroup<String>> {
  /// Cria uma [SelectTileGroupVariants].
  const SelectTileGroupVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrSelectTileGroup<String>>> get variants => [
    DocumentationVariant<TrSelectTileGroup<String>>(
      name: 'Seleção Única (multiSelect: false)',
      description:
          'Selecionar um item substitui automaticamente a seleção anterior.',
      example: DocumentationExample<TrSelectTileGroup<String>>(
        title: 'Modo rádio',
        description: 'Apenas um ambiente selecionado por vez.',
        componentBuilder: (context) => const TrSelectTileGroup<String>(
          label: Text('Ambiente'),
          initialValue: {'prod'},
          children: [
            TrSelectTile<String>(value: 'dev', title: Text('Desenvolvimento')),
            TrSelectTile<String>(value: 'prod', title: Text('Produção')),
          ],
        ),
      ),
    ),
    DocumentationVariant<TrSelectTileGroup<String>>(
      name: 'Seleção Múltipla (multiSelect: true)',
      description: 'Permite marcar e desmarcar várias opções simultaneamente.',
      example: DocumentationExample<TrSelectTileGroup<String>>(
        title: 'Modo multi-seleção',
        description: 'Vários itens marcados no mesmo grupo.',
        componentBuilder: (context) => const TrSelectTileGroup<String>(
          label: Text('Alertas'),
          multiSelect: true,
          initialValue: {'email', 'slack'},
          children: [
            TrSelectTile<String>(value: 'email', title: Text('E-mail')),
            TrSelectTile<String>(value: 'slack', title: Text('Slack')),
            TrSelectTile<String>(value: 'webhook', title: Text('Webhook')),
          ],
        ),
      ),
    ),
    DocumentationVariant<TrSelectTileGroup<String>>(
      name: 'Grupo Desabilitado (enabled: false)',
      description: 'Bloqueia interação em todos os itens preservando seleção.',
      example: DocumentationExample<TrSelectTileGroup<String>>(
        title: 'Somente visualização',
        description: 'Grupo bloqueado por permissão.',
        componentBuilder: (context) => const TrSelectTileGroup<String>(
          label: Text('Região de dados'),
          enabled: false,
          initialValue: {'br'},
          children: [
            TrSelectTile<String>(
              value: 'br',
              title: Text('São Paulo (sa-east-1)'),
            ),
            TrSelectTile<String>(
              value: 'us',
              title: Text('Virgínia (us-east-1)'),
            ),
          ],
        ),
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Não selecionado',
      description: 'Tile em repouso exibindo uncheckedIcon quando definido.',
    ),
    StateItem(
      name: 'Selecionado',
      description:
          'Aplica estado selected e checked: true no TrTile e exibe o ícone '
          'de marcação (TrIcons.check por padrão).',
    ),
    StateItem(
      name: 'Desabilitado',
      description:
          'Item ou grupo inteiro ignora toques e usa disabledCheckIconColor.',
    ),
    StateItem(
      name: 'Erro de validação',
      description:
          'Exibe error explícito ou mensagem retornada pelo validator do Form.',
    ),
  ];
}
