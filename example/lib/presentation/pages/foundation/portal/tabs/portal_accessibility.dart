import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrPortal`.
final class PortalAccessibility extends ComponentAccessibilityTab<TrPortal> {
  /// Cria uma [PortalAccessibility].
  const PortalAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '1.4.13',
      title: 'Conteúdo em Hover ou Foco',
      description:
          'Mantém o overlay visível dentro dos limites da viewport (respeitando '
          'viewInsets e viewportPadding) sem ser cortado por ancestrais.',
    ),
    DocumentationWcagRule(
      criterion: '2.1.2',
      title: 'Sem Armadilha de Teclado',
      description:
          'Ao combinar TrPortal com menus ou popovers, garanta dispensa por '
          'tecla Escape e retorno de foco ao gatilho.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrPortal>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrPortal>(
      type: DoAndDontType.do_,
      title: 'Garanta fechamento por teclado (Escape) em overlays interativos',
      description:
          'Envolva o conteúdo do portalBuilder com CallbackShortcuts ou '
          'FocusScope para fechar ao pressionar Escape.',
      code: '''
CallbackShortcuts(
  bindings: {
    const SingleActivator(LogicalKeyboardKey.escape): controller.hide,
  },
  child: portalContent,
)''',
    ),
    DocumentationDoAndDont<TrPortal>(
      type: DoAndDontType.do_,
      title: 'Respeite viewInsets do teclado virtual em dispositivos móveis',
      description:
          'Por padrão TrPortal lê MediaQuery.viewInsetsOf(context) para evitar '
          'que o teclado cubra o overlay.',
      code: '''
// Deixe viewInsets: null para usar automaticamente MediaQuery.viewInsetsOf(context).''',
    ),
    DocumentationDoAndDont<TrPortal>(
      type: DoAndDontType.dont_,
      title: 'Não prenda o foco dentro de um portal sem botão de fechar',
      description:
          'Usuários de teclado precisam conseguir sair do overlay e retornar '
          'ao controle gatilho.',
      code: '''
// Sempre disponibilize ação de fechamento acessível no portal.''',
    ),
    DocumentationDoAndDont<TrPortal>(
      type: DoAndDontType.dont_,
      title: 'Não use TrPortal para alertas críticos sem anúncio semântico',
      description:
          'Mensagens urgentes devem usar Semantics(liveRegion: true) ou '
          'TrToast para serem anunciadas por leitores de tela.',
      code: '''
// Prefira TrToast para notificações efêmeras com liveRegion.''',
    ),
  ];
}
