import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrPopover`.
final class PopoverAccessibility extends ComponentAccessibilityTab<TrPopover> {
  /// Cria uma [PopoverAccessibility].
  const PopoverAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '2.1.1',
      title: 'Teclado',
      description:
          'Gerencia FocusScope interno com autofocus opcional e fecha via '
          'tecla Escape quando dismissOnEscape está ativo.',
    ),
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'Aceita semanticsLabel para anunciar o propósito da superfície '
          'flutuante aos leitores de tela.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrPopover>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrPopover>(
      type: DoAndDontType.do_,
      title: 'Mantenha autofocus: true quando o popover contém controles interativos',
      description:
          'Move o foco do teclado diretamente para dentro do popover ao abrir.',
      code: '''
TrPopover(
  autofocus: true,
  semanticsLabel: 'Filtros de período',
  popoverBuilder: _buildFilters,
  builder: _buildTrigger,
)''',
    ),
    DocumentationDoAndDont<TrPopover>(
      type: DoAndDontType.do_,
      title: 'Forneça semanticsLabel descritivo',
      description:
          'Ajuda usuários de leitor de tela a entender qual painel flutuante '
          'acabou de ser aberto.',
      code: '''
TrPopover(
  semanticsLabel: 'Detalhes de armazenamento',
  popoverBuilder: _buildQuota,
  builder: _buildTrigger,
)''',
    ),
    DocumentationDoAndDont<TrPopover>(
      type: DoAndDontType.dont_,
      title: 'Não desabilite dismissOnEscape',
      description: 'Usuários de teclado esperam que Escape feche o popover imediatamente.',
      code: '''
// Evite dismissOnEscape: false em popovers padrão.''',
    ),
    DocumentationDoAndDont<TrPopover>(
      type: DoAndDontType.dont_,
      title: 'Não use um gatilho não focável para abrir o popover',
      description:
          'Prefira TrButton ou controle com foco de teclado em vez de um '
          'GestureDetector puro.',
      code: '''
// Use TrButton em vez de GestureDetector sem Focus/Semantics.''',
    ),
  ];
}
