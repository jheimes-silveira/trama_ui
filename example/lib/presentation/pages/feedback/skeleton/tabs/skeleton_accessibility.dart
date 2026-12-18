import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrSkeleton`.
final class SkeletonAccessibility
    extends ComponentAccessibilityTab<TrSkeleton> {
  /// Cria uma [SkeletonAccessibility].
  const SkeletonAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'Quando enabled é true, TrSkeleton envolve child em ExcludeSemantics '
          'e IgnorePointer, impedindo que leitores de tela anunciem textos '
          'fictícios ou botões inativos durante o carregamento.',
    ),
    DocumentationWcagRule(
      criterion: '2.1.1',
      title: 'Teclado',
      description:
          'IgnorePointer impede ativações acidentais sobre placeholders '
          'enquanto os dados reais não foram carregados.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrSkeleton>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrSkeleton>(
      type: DoAndDontType.do_,
      title: 'Anuncie o estado de carregamento na região pai',
      description:
          'Como TrSkeleton exclui a semântica dos placeholders internos, '
          'adicione um Semantics(label: "Carregando pedidos") no contêiner pai.',
      code: '''
Semantics(
  label: isLoading ? 'Carregando lista de pedidos' : null,
  child: TrSkeleton(
    enabled: isLoading,
    child: OrderList(orders: orders),
  ),
)''',
    ),
    DocumentationDoAndDont<TrSkeleton>(
      type: DoAndDontType.do_,
      title: 'Mantenha duração suave (>= 1000ms) para conforto visual',
      description:
          'O padrão de 1400ms evita piscadas rápidas que incomodam usuários '
          'sensíveis a movimento.',
      example: DocumentationExample<TrSkeleton>(
        title: 'Animação suave padrão (1400ms)',
        description:
            'Transição gradual entre surfaceContainerHighest e surface.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrSkeleton(
            enabled: true,
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.md,
              ),
            ),
          );
        },
      ),
    ),
    DocumentationDoAndDont<TrSkeleton>(
      type: DoAndDontType.dont_,
      title: 'Não deixe enabled: true indefinidamente sem fallback de erro',
      description:
          'Se a requisição falhar, troque o skeleton por uma mensagem clara '
          '(ex.: TrAlert.destructive) para não prender o usuário em espera infinita.',
      code: '''
// Trate erro explicitamente em vez de manter skeleton ativo:
if (hasError) return const TrAlert.destructive(title: Text('Erro ao carregar'));''',
    ),
    DocumentationDoAndDont<TrSkeleton>(
      type: DoAndDontType.dont_,
      title: 'Não use duration muito curta (< 500ms)',
      description:
          'Animações excessivamente rápidas podem causar fadiga visual ou '
          'desconforto vestibular.',
      code: '''
// Evite: TrSkeleton(duration: Duration(milliseconds: 200), child: ...)''',
    ),
  ];
}
