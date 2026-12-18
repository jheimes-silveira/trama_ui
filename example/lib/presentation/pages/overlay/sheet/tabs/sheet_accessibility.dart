import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrSheet`.
final class SheetAccessibility extends ComponentAccessibilityTab<TrSheet> {
  /// Cria uma [SheetAccessibility].
  const SheetAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '2.1.1',
      title: 'Teclado',
      description:
          'showTrSheet registra DismissIntent para Escape e confina o foco no '
          'FocusScope interno da superfície modal.',
    ),
    DocumentationWcagRule(
      criterion: '2.3.3',
      title: 'Animação a partir de Interações',
      description:
          'Respeita MediaQuery.maybeDisableAnimationsOf(context), eliminando '
          'o SlideTransition quando reduzir movimento está ativo.',
    ),
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'Expõe semântica modal com scopesRoute, namesRoute e semanticsLabel.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrSheet>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrSheet>(
      type: DoAndDontType.do_,
      title: 'Inclua sempre um botão de fechar acessível dentro do sheet',
      description:
          'Complementa o gesto de arrasto e a tecla Escape para usuários de '
          'leitor de tela ou controle por switch.',
      code: '''
TrSheet(
  semanticsLabel: 'Filtros de pedidos',
  child: Column(
    children: [
      TrButton(variant: TrButtonVariant.ghost, 
        onPressed: () => Navigator.of(context).pop(),
        child: const Text('Fechar'),
      ),
    ],
  ),
)''',
    ),
    DocumentationDoAndDont<TrSheet>(
      type: DoAndDontType.do_,
      title: 'Forneça semanticsLabel descritivo',
      description:
          'Anuncia claramente o título do painel modal ao abrir a rota.',
      code: '''
TrSheet(semanticsLabel: 'Detalhes da fatura', child: content)''',
    ),
    DocumentationDoAndDont<TrSheet>(
      type: DoAndDontType.dont_,
      title:
          'Não desative barrierDismissible sem oferecer ação de saída visível',
      description: 'Sem Escape, scrim ou botão Fechar, o usuário pode ficar preso na rota.',
      code: '''
// Evite barrierDismissible: false sem botão explícito de cancelar/fechar.''',
    ),
    DocumentationDoAndDont<TrSheet>(
      type: DoAndDontType.dont_,
      title: 'Não confie apenas no gesto de arrasto para fechar',
      description:
          'Arrasto é um gesto multiponto/contínuo que exige alternativa de '
          'clique simples (WCAG 2.5.1).',
      code: '''
// Sempre combine draggable: true com botão Fechar.''',
    ),
  ];
}
