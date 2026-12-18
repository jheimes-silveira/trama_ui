import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrPopoverMenu`.
final class PopoverMenuAccessibility
    extends ComponentAccessibilityTab<TrPopoverMenu> {
  /// Cria uma [PopoverMenuAccessibility].
  const PopoverMenuAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '2.1.1',
      title: 'Teclado',
      description:
          'Herda FocusScope e fechamento via Escape do TrPopover, permitindo '
          'abrir, navegar nos itens e fechar totalmente pelo teclado.',
    ),
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'Expõe semanticsLabel na superfície do menu para identificação clara '
          'por leitores de tela.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrPopoverMenu>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrPopoverMenu>(
      type: DoAndDontType.do_,
      title: 'Informe semanticsLabel no TrPopoverMenu',
      description: 'Permite que o leitor de tela anuncie qual conjunto de ações foi aberto.',
      code: '''
TrPopoverMenu(
  semanticsLabel: 'Ações da fatura #4821',
  menu: invoiceActions,
  builder: _buildTrigger,
)''',
    ),
    DocumentationDoAndDont<TrPopoverMenu>(
      type: DoAndDontType.do_,
      title: 'Use gatilhos focáveis com rótulo claro',
      description: 'Prefira TrButton com texto ou tooltip acessível em botões apenas de ícone.',
      code: '''
TrPopoverMenu(
  menu: actions,
  builder: (ctx, ctrl, _) => TrButton(variant: TrButtonVariant.outline, 
    onPressed: ctrl.toggle,
    child: const Text('Mais ações'),
  ),
)''',
    ),
    DocumentationDoAndDont<TrPopoverMenu>(
      type: DoAndDontType.dont_,
      title: 'Não desative dismissOnEscape',
      description:
          'Escape é o atalho padrão esperado para cancelar e fechar menus.',
      code: '''
// Mantenha dismissOnEscape: true (padrão).''',
    ),
    DocumentationDoAndDont<TrPopoverMenu>(
      type: DoAndDontType.dont_,
      title: 'Não deixe itens sem texto legível',
      description:
          'Todo TrItem deve fornecer um rótulo textual claro em title.',
      code: '''
// Evite TrItem apenas com ícone sem texto.''',
    ),
  ];
}
