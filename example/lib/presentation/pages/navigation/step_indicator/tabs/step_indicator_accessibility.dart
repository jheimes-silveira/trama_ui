import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrStepIndicator`.
final class StepIndicatorAccessibility
    extends ComponentAccessibilityTab<TrStepIndicator> {
  /// Cria uma [StepIndicatorAccessibility].
  const StepIndicatorAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '1.4.1',
      title: 'Uso de Cor',
      description:
          'Não depende apenas da cor: passos concluídos exibem ícone de check, '
          'o passo ativo exibe número em negrito e borda destacada.',
    ),
    DocumentationWcagRule(
      criterion: '1.4.3',
      title: 'Contraste (Mínimo)',
      description:
          'Usa pares semânticos primary/onPrimary e surfaceVariant/'
          'onSurfaceVariant do TrTheme para manter legibilidade.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrStepIndicator>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrStepIndicator>(
      type: DoAndDontType.do_,
      title: 'Combine o indicador com um cabeçalho de etapa no conteúdo',
      description:
          'Exibir "Passo 2 de 4 — Endereço" acima do formulário reforça o '
          'contexto para leitores de tela.',
      example: DocumentationExample<TrStepIndicator>(
        title: 'Indicador com rótulos claros',
        description: 'Identifica cada etapa sem depender apenas de números.',
        componentBuilder: (_) => const TrStepIndicator(
          totalSteps: 3,
          currentStep: 1,
          labels: ['Dados', 'Endereço', 'Revisão'],
        ),
        contextBuilder: (_, component) => component,
      ),
    ),
    DocumentationDoAndDont<TrStepIndicator>(
      type: DoAndDontType.do_,
      title: 'Ofereça botões explícitos de Anterior e Próximo junto ao wizard',
      description:
          'Garante navegação completa por teclado e leitores de tela além do '
          'toque nos passos concluídos.',
      code: '''
Row(
  children: [
    TrButton(label: 'Anterior', onPressed: _prev),
    TrButton(label: 'Próximo', onPressed: _next),
  ],
)''',
    ),
    DocumentationDoAndDont<TrStepIndicator>(
      type: DoAndDontType.dont_,
      title: 'Não dependa apenas do toque no círculo para voltar etapas',
      description:
          'Sempre mantenha uma ação visível de retorno no rodapé ou cabeçalho '
          'do formulário.',
      code: '''
// Combine onStepTapped com um botão explícito "Voltar".''',
    ),
    DocumentationDoAndDont<TrStepIndicator>(
      type: DoAndDontType.dont_,
      title: 'Não omita labels em fluxos complexos com 4 ou 5 etapas',
      description:
          'Sem rótulos, usuários com sobrecarga cognitiva perdem a referência '
          'do que falta preencher.',
      code: '''
// Prefira informar labels descritivos em fluxos longos.''',
    ),
  ];
}
