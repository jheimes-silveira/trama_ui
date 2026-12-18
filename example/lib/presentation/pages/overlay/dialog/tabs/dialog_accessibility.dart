import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrDialog`.
final class DialogAccessibility extends ComponentAccessibilityTab<TrDialog> {
  /// Cria uma [DialogAccessibility].
  const DialogAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '2.1.1',
      title: 'Teclado',
      description:
          'showTrDialog registra DismissIntent para a tecla Escape (quando '
          'barrierDismissible é true) e TrDialog confina o foco em FocusScope.',
    ),
    DocumentationWcagRule(
      criterion: '2.3.3',
      title: 'Animação a partir de Interações',
      description:
          'Respeita MediaQuery.maybeDisableAnimationsOf(context), removendo '
          'transições de escala e opacidade quando reduzir movimento está ativo.',
    ),
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'Expõe semântica modal com scopesRoute, namesRoute e semanticsLabel '
          'para anúncio imediato por leitores de tela.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrDialog>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrDialog>(
      type: DoAndDontType.do_,
      title: 'Forneça semanticsLabel quando usar TrDialog.raw sem título',
      description:
          'Sem um slot title textual, o leitor de tela precisa de semanticsLabel '
          'para anunciar o propósito da rota modal.',
      code: '''
TrDialog.raw(
  semanticsLabel: 'Confirmação de chave API gerada',
  child: ApiKeySuccessContent(),
)''',
    ),
    DocumentationDoAndDont<TrDialog>(
      type: DoAndDontType.do_,
      title: 'Mantenha barrierDismissible: true sempre que a decisão não for obrigatória',
      description:
          'Permite dispensar o diálogo via Escape ou toque no scrim de forma '
          'previsível.',
      code: '''
showTrDialog<void>(
  context: context,
  barrierDismissible: true,
  builder: (ctx) => TrDialog(title: const Text('Detalhes'), body: content),
);''',
    ),
    DocumentationDoAndDont<TrDialog>(
      type: DoAndDontType.dont_,
      title: 'Não deixe o diálogo sem nenhuma forma de fechamento por teclado',
      description:
          'Se barrierDismissible for false, garanta pelo menos um botão focável '
          'que feche a rota.',
      code: '''
// Evite barrierDismissible: false sem botão de cancelar/fechar.''',
    ),
    DocumentationDoAndDont<TrDialog>(
      type: DoAndDontType.dont_,
      title: 'Não use apenas cor para distinguir ação destrutiva de segura',
      description:
          'Combine o estilo destrutivo com um verbo explícito (ex.: "Excluir") '
          'para usuários com daltonismo ou leitores de tela.',
      code: '''
// Prefira "Excluir conta" em vez de "OK" em vermelho.''',
    ),
  ];
}
