import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrCollapsible`.
final class CollapsibleAccessibility
    extends ComponentAccessibilityTab<TrCollapsible> {
  /// Cria uma [CollapsibleAccessibility].
  const CollapsibleAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '2.4.3',
      title: 'Ordem de Foco',
      description:
          'Quando value == 0.0, o filho é envolvido por ExcludeFocus para '
          'evitar que o teclado navegue para controles ocultos.',
    ),
    DocumentationWcagRule(
      criterion: '1.3.1',
      title: 'Informações e Relações',
      description:
          'Quando value == 0.0, ExcludeSemantics remove o conteúdo recolhido '
          'da árvore de leitores de tela.',
    ),
    DocumentationWcagRule(
      criterion: '2.3.3',
      title: 'Animação a partir de Interações',
      description:
          'Respeita MediaQuery.maybeDisableAnimationsOf(context), aplicando '
          'a transição instantaneamente quando animações estão desativadas.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrCollapsible>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrCollapsible>(
      type: DoAndDontType.do_,
      title: 'Exponha o estado expandido no controle gatilho',
      description:
          'Use Semantics(expanded: isExpanded) ou rótulo descritivo no botão '
          'que controla o TrCollapsible.',
      code: '''
Semantics(
  button: true,
  expanded: _expanded,
  child: TrButton(
    onPressed: () => setState(() => _expanded = !_expanded),
    child: const Text('Detalhes da cobrança'),
  ),
)''',
    ),
    DocumentationDoAndDont<TrCollapsible>(
      type: DoAndDontType.do_,
      title: 'Mantenha o foco no gatilho ao recolher a seção',
      description:
          'Evite mover o foco para elementos que acabaram de ser ocultados '
          'por ExcludeFocus.',
      code: '''
// O gatilho permanece visível e focável mesmo com value: 0.0.''',
    ),
    DocumentationDoAndDont<TrCollapsible>(
      type: DoAndDontType.dont_,
      title: 'Não force animações ignorando acessibilidade do sistema',
      description:
          'TrCollapsible já respeita disableAnimations; não duplique '
          'AnimationControllers externos sem checar MediaQuery.',
      code: '''
// Incorreto: animar manualmente sem verificar disableAnimations.''',
    ),
    DocumentationDoAndDont<TrCollapsible>(
      type: DoAndDontType.dont_,
      title: 'Não coloque mensagens críticas apenas dentro de áreas recolhidas',
      description:
          'Alertas de erro de formulário devem estar visíveis ou anunciados '
          'sem exigir expansão manual pelo usuário.',
      code: '''
// Erros de validação devem aparecer fora do TrCollapsible recolhido.''',
    ),
  ];
}
