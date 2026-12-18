import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrTileGroup`.
final class TileGroupAccessibility
    extends ComponentAccessibilityTab<TrTileGroup> {
  /// Cria uma [TileGroupAccessibility].
  const TileGroupAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '1.3.1',
      title: 'Informações e Relações',
      description:
          'Agrupa semanticamente itens relacionados via Semantics(container: '
          'true) quando semanticsLabel é fornecido.',
    ),
    DocumentationWcagRule(
      criterion: '2.4.3',
      title: 'Ordem de Foco',
      description:
          'Envolve o contêiner em FocusTraversalGroup, mantendo ordem de '
          'navegação previsível por teclado.',
    ),
    DocumentationWcagRule(
      criterion: '3.3.1',
      title: 'Identificação de Erro',
      description:
          'Combina borda de erro com mensagem textual explícita em error.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrTileGroup>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrTileGroup>(
      type: DoAndDontType.do_,
      title: 'Forneça semanticsLabel quando omitir o label visual',
      description:
          'Permite que leitores de tela anunciem o propósito do grupo mesmo '
          'sem cabeçalho visível.',
      example: DocumentationExample<TrTileGroup>(
        title: 'Grupo com rótulo semântico',
        description: 'Identificado por leitores de tela sem poluir o layout.',
        componentBuilder: (context) => TrTileGroup(
          semanticsLabel: 'Ações rápidas da conta',
          children: [
            TrTile(title: const Text('Exportar dados'), onPress: () {}),
            TrTile(title: const Text('Encerrar sessão'), onPress: () {}),
          ],
        ),
      ),
    ),
    DocumentationDoAndDont<TrTileGroup>(
      type: DoAndDontType.do_,
      title: 'Escreva mensagens de error objetivas e acionáveis',
      description:
          'Indique exatamente o que o usuário precisa corrigir no grupo.',
      code: '''
TrTileGroup(
  label: const Text('Notificações'),
  error: const Text('Ative ao menos um canal de alerta.'),
  children: [...],
)''',
    ),
    DocumentationDoAndDont<TrTileGroup>(
      type: DoAndDontType.dont_,
      title: 'Não confie apenas na borda vermelha para sinalizar erro',
      description:
          'Sempre forneça texto descritivo em error para usuários com '
          'daltonismo ou leitor de tela.',
      code: '''
// Evite alterar apenas borderColor manualmente sem informar error.''',
    ),
    DocumentationDoAndDont<TrTileGroup>(
      type: DoAndDontType.dont_,
      title: 'Não crie grupos excessivamente longos sem rótulos de seção',
      description:
          'Divida listas com muitos itens em grupos menores e nomeados para '
          'facilitar a navegação por teclado e leitor de tela.',
      code: '''
// Prefira 2 TrTileGroup temáticos em vez de 1 grupo com 20 itens variados.''',
    ),
  ];
}
