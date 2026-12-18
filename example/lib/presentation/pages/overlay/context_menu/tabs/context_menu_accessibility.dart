import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrContextMenu`.
final class ContextMenuAccessibility
    extends ComponentAccessibilityTab<TrContextMenu> {
  /// Cria uma [ContextMenuAccessibility].
  const ContextMenuAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '2.1.1',
      title: 'Teclado',
      description:
          'Escuta a tecla Escape via HardwareKeyboard quando dismissOnEscape '
          'está ativo e cria um FocusScope próprio para navegação nos itens.',
    ),
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'Aceita semanticsLabel para identificar o propósito da superfície '
          'do menu de contexto aos leitores de tela.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrContextMenu>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrContextMenu>(
      type: DoAndDontType.do_,
      title: 'Forneça semanticsLabel descritivo para o menu',
      description:
          'Permite que leitores de tela anunciem o contexto das ações assim '
          'que o menu é aberto.',
      code: '''
TrContextMenu(
  semanticsLabel: 'Ações do arquivo Relatorio_Q4.pdf',
  menu: fileActions,
  child: fileTile,
)''',
    ),
    DocumentationDoAndDont<TrContextMenu>(
      type: DoAndDontType.do_,
      title: 'Disponibilize alternativa acessível por teclado para abrir as mesmas ações',
      description:
          'Usuários que navegam apenas por teclado não disparam clique direito; '
          'ofereça também um botão de menu focável (ex.: TrPopoverMenu).',
      code: '''
// Combine TrContextMenu com um TrPopoverMenu acionável por Tab + Enter.''',
    ),
    DocumentationDoAndDont<TrContextMenu>(
      type: DoAndDontType.dont_,
      title: 'Não desabilite dismissOnEscape',
      description:
          'A tecla Escape é a convenção esperada por usuários de teclado '
          'para dispensar menus flutuantes.',
      code: '''
// Evite:
TrContextMenu(dismissOnEscape: false, menu: items, child: target)''',
    ),
    DocumentationDoAndDont<TrContextMenu>(
      type: DoAndDontType.dont_,
      title: 'Não use apenas ícones sem texto nos itens do menu',
      description:
          'Cada TrItem deve possuir título claro para leitura por leitores '
          'de tela e compreensão imediata.',
      code: '''
// Incorreto: item sem rótulo textual
TrItem(prefix: const TrIcon(TrIcons.error), onPress: _delete)''',
    ),
  ];
}
