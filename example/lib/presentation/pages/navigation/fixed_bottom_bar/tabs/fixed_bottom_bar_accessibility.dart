import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrFixedBottomBar`.
final class FixedBottomBarAccessibility
    extends ComponentAccessibilityTab<TrFixedBottomBar> {
  /// Cria uma [FixedBottomBarAccessibility].
  const FixedBottomBarAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '2.1.1',
      title: 'Teclado',
      description:
          'Os botões internos usam TrButton, preservando navegação por Tab, '
          'ativação por Enter/Espaço e foco visível.',
    ),
    DocumentationWcagRule(
      criterion: '1.4.3',
      title: 'Contraste (Mínimo)',
      description:
          'Utiliza tokens semânticos de TrTheme (surface, onSurfaceVariant e '
          'variantes primary/secondary de TrButton) com contraste adequado.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrFixedBottomBar>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrFixedBottomBar>(
      type: DoAndDontType.do_,
      title: 'Use rótulos de ação explícitos e orientados ao verbo',
      description:
          'Textos como "Salvar alterações" e "Cancelar" deixam claro o efeito '
          'de cada botão para leitores de tela.',
      example: DocumentationExample<TrFixedBottomBar>(
        title: 'Ações descritivas',
        description: 'Verbos claros para ação primária e secundária.',
        componentBuilder: (_) => TrFixedBottomBar(
          style: TrFixedBottomBarStyle.row,
          textNegative: 'Cancelar',
          onPressedNegative: () {},
          textPositive: 'Salvar alterações',
          onPressedPositive: () {},
        ),
        contextBuilder: (_, component) => component,
      ),
    ),
    DocumentationDoAndDont<TrFixedBottomBar>(
      type: DoAndDontType.do_,
      title: 'Respeite SafeArea inferior em dispositivos com barra de gestos',
      description:
          'TrFixedBottomBar já envolve o conteúdo em SafeArea(top: false), '
          'garantindo área de toque livre no rodapé.',
      code: '''
// SafeArea inferior já é aplicado internamente pelo TrFixedBottomBar.''',
    ),
    DocumentationDoAndDont<TrFixedBottomBar>(
      type: DoAndDontType.dont_,
      title: 'Não use rótulos genéricos como "OK" ou "Sim" sem contexto',
      description:
          'Rótulos vagos obrigam o usuário de leitor de tela a reler toda a '
          'tela para entender o que será confirmado.',
      code: '''
// Evite:
TrFixedBottomBar(textPositive: 'OK', textNegative: 'Não')''',
    ),
    DocumentationDoAndDont<TrFixedBottomBar>(
      type: DoAndDontType.dont_,
      title: 'Não desabilite ambos os botões sem explicar o motivo em text',
      description:
          'Quando o envio estiver bloqueado, informe a pendência no texto '
          'auxiliar ou no formulário.',
      code: '''
TrFixedBottomBar(
  text: 'Preencha o CPF para habilitar o envio.',
  textPositive: 'Enviar',
  onPressedPositive: null,
)''',
    ),
  ];
}
