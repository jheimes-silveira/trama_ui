import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrTappable`.
final class TappableAccessibility
    extends ComponentAccessibilityTab<TrTappable> {
  /// Cria uma [TappableAccessibility].
  const TappableAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '2.1.1',
      title: 'Teclado',
      description:
          'Ativa onPress via teclas Enter, Numpad Enter e Space usando '
          'Shortcuts + Actions (ActivateIntent).',
    ),
    DocumentationWcagRule(
      criterion: '2.4.7',
      title: 'Foco Visível',
      description:
          'Integra TrFocusedOutline para exibir anel de foco nítido ao '
          'navegar por teclado.',
    ),
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'Expõe Semantics com enabled, button, selected, focusable, focused, '
          'label, onTap e onLongPress.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrTappable>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrTappable>(
      type: DoAndDontType.do_,
      title: 'Forneça semanticsLabel quando o filho for apenas ícone',
      description:
          'Garante que leitores de tela anunciem o propósito da ação mesmo '
          'sem texto visível.',
      code: '''
TrTappable(
  semanticsLabel: 'Fechar painel',
  onPress: onClose,
  child: const Icon(TrIcons.close),
)''',
    ),
    DocumentationDoAndDont<TrTappable>(
      type: DoAndDontType.do_,
      title: 'Mantenha semanticsButton: false quando o papel não for botão',
      description:
          'Em itens de lista ou abas com semântica própria, desative '
          'semanticsButton para evitar anúncios duplicados.',
      code: '''
TrTappable(
  semanticsButton: false,
  selected: isSelected,
  onPress: onSelect,
  child: child,
)''',
    ),
    DocumentationDoAndDont<TrTappable>(
      type: DoAndDontType.dont_,
      title: 'Não defina excludeFocus: true em ações essenciais',
      description:
          'Excluir o foco impede usuários de teclado de alcançar e ativar o '
          'controle.',
      code: '''
// Evite excludeFocus: true em botões ou links primários.''',
    ),
    DocumentationDoAndDont<TrTappable>(
      type: DoAndDontType.dont_,
      title: 'Não crie áreas clicáveis menores que 44x44px em toque',
      description:
          'Adicione padding adequado ao filho para garantir conforto motor '
          'em dispositivos móveis.',
      code: '''
// Garanta área mínima de toque ao envolver ícones pequenos.''',
    ),
  ];
}
