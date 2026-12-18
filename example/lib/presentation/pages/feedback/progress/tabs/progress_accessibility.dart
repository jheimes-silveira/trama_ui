import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrProgress`.
final class ProgressAccessibility
    extends ComponentAccessibilityTab<TrProgress> {
  /// Cria uma [ProgressAccessibility].
  const ProgressAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'TrProgress envolve o indicador em Semantics(container: true, '
          'label: semanticsLabel, value: "XX%") no modo determinado.',
    ),
    DocumentationWcagRule(
      criterion: '2.3.3',
      title: 'Animação a partir de Interações',
      description:
          'Respeita MediaQuery.maybeDisableAnimationsOf(context): quando '
          'animações estão desativadas, pausa o ciclo indeterminado e exibe '
          'uma posição estática.',
    ),
    DocumentationWcagRule(
      criterion: '1.4.11',
      title: 'Contraste Não-Textual',
      description:
          'TrProgressStyle.inherit contrasta fillColor (colors.primary) sobre '
          'trackColor (colors.surfaceContainerHighest).',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrProgress>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrProgress>(
      type: DoAndDontType.do_,
      title: 'Sempre forneça semanticsLabel descrevendo a operação',
      description:
          'Permite que leitores de tela anunciem "Enviando nota fiscal, 60%" '
          'em vez de apenas "60%".',
      example: DocumentationExample<TrProgress>(
        title: 'Progresso com semanticsLabel',
        description: 'Anuncia claramente a tarefa em execução.',
        componentBuilder: (_) => const TrProgress.linear(
          value: 0.6,
          semanticsLabel: 'Enviando nota fiscal',
        ),
      ),
    ),
    DocumentationDoAndDont<TrProgress>(
      type: DoAndDontType.do_,
      title: 'Mantenha contraste visível entre fillColor e trackColor',
      description:
          'Ao customizar TrProgressStyle, preserve contraste mínimo de 3:1 '
          'entre a barra preenchida e a trilha de fundo.',
      code: '''
final ds = TrTheme.of(context);
TrProgressStyle.inherit(ds).copyWith(
  fillColor: ds.colors.secondary,
  trackColor: ds.colors.surfaceContainerHighest,
)''',
    ),
    DocumentationDoAndDont<TrProgress>(
      type: DoAndDontType.dont_,
      title: 'Não omita semanticsLabel em indicadores indeterminados',
      description:
          'No modo indeterminado, value é null; sem semanticsLabel, o leitor '
          'de tela não tem texto para anunciar o estado de carregamento.',
      code: '''
// Evite spinner sem descrição acessível:
const TrProgress.circular()''',
    ),
    DocumentationDoAndDont<TrProgress>(
      type: DoAndDontType.dont_,
      title: 'Não use durações extremamente rápidas em indeterminateDuration',
      description:
          'Ciclos abaixo de 600ms podem causar desconforto visual para '
          'usuários sensíveis a movimento.',
      code: '''
// Evite animações frenéticas:
TrProgressStyle.inherit(ds).copyWith(
  indeterminateDuration: const Duration(milliseconds: 200),
)''',
    ),
  ];
}
