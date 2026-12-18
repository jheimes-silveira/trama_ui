import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrPersistentSheet`.
final class PersistentSheetAccessibility
    extends ComponentAccessibilityTab<TrPersistentSheet> {
  /// Cria uma [PersistentSheetAccessibility].
  const PersistentSheetAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '2.5.1',
      title: 'Gestos de Ponteiro',
      description:
          'Embora suporte arrasto para dispensar, aceita botões explícitos via '
          'builder/controller para fechamento com clique único ou teclado.',
    ),
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'Aceita semanticsLabel para identificar a região persistente aos '
          'leitores de tela.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrPersistentSheet>>
  get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrPersistentSheet>(
      type: DoAndDontType.do_,
      title: 'Ofereça um botão Fechar além do gesto de arrasto',
      description:
          'Usuários de teclado ou tecnologia assistiva precisam de um '
          'controle acionável por Enter/Espaço para fechar a folha.',
      code: '''
TrPersistentSheet(
  builder: (ctx, ctrl) => Row(
    children: [
      const Expanded(child: Text('Filtros ativos')),
      TrButton(variant: TrButtonVariant.ghost, onPressed: ctrl.close, child: const Text('Fechar')),
    ],
  ),
)''',
    ),
    DocumentationDoAndDont<TrPersistentSheet>(
      type: DoAndDontType.do_,
      title: 'Defina semanticsLabel descritivo',
      description:
          'Facilita localizar a folha persistente na árvore de acessibilidade.',
      code: '''
TrPersistentSheet(
  semanticsLabel: 'Painel de ações em lote',
  child: batchActionsContent,
)''',
    ),
    DocumentationDoAndDont<TrPersistentSheet>(
      type: DoAndDontType.dont_,
      title: 'Não dependa apenas do gesto de arrastar para dispensar',
      description:
          'Sem alternativa de botão, usuários com limitação motora ficam '
          'impedidos de fechar a superfície.',
      code: '''
// Sempre inclua um botão de fechamento junto ao draggable: true.''',
    ),
    DocumentationDoAndDont<TrPersistentSheet>(
      type: DoAndDontType.dont_,
      title: 'Não desative useSafeArea em dispositivos com entalhes ou barra gestual',
      description:
          'Desativar useSafeArea pode posicionar controles sobre a barra '
          'do sistema operacional.',
      code: '''
// Mantenha useSafeArea: true (padrão).''',
    ),
  ];
}
