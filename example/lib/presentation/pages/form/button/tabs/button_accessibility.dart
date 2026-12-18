import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrButton`.
final class ButtonAccessibility extends ComponentAccessibilityTab<TrButton> {
  /// Cria uma [ButtonAccessibility].
  const ButtonAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '2.1.1',
      title: 'Teclado',
      description:
          'Ativável por Enter e Espaço via TrTappable com gerenciamento de '
          'FocusNode e autofocus.',
    ),
    DocumentationWcagRule(
      criterion: '2.4.7',
      title: 'Foco Visível',
      description:
          'Renderiza contorno de foco acessível herdado de TrTappableStyle.',
    ),
    DocumentationWcagRule(
      criterion: '2.5.8',
      title: 'Tamanho do Alvo',
      description:
          'Altura mínima padrão de 44px (minHeight: 44.0) garante área de '
          'toque confortável em dispositivos móveis e desktop.',
    ),
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'Expõe papel semântico de botão (semanticsButton: true) e anuncia '
          'semanticsLabel ou label.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrButton>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrButton>(
      type: DoAndDontType.do_,
      title: 'Sempre informe semanticsLabel em TrButton.icon',
      description:
          'Botões apenas com ícone não possuem texto visível; semanticsLabel '
          'permite que leitores de tela anunciem a ação.',
      example: DocumentationExample<TrButton>(
        title: 'Botão de ícone com rótulo semântico',
        description: 'Anunciado como "Excluir item" por leitores de tela.',
        componentBuilder: (context) => TrButton.icon(
          semanticsLabel: 'Excluir item',
          variant: TrButtonVariant.outline,
          onPressed: () {},
          child: const Icon(Icons.delete_outline),
        ),
      ),
    ),
    DocumentationDoAndDont<TrButton>(
      type: DoAndDontType.do_,
      title: 'Preserve a altura mínima de 44px em áreas de toque',
      description:
          'Evite sobrescrever height para valores muito pequenos em telas '
          'mobile para manter ergonomia e conformidade WCAG.',
      code: '''
TrButton(
  label: 'Continuar',
  height: 44,
  onPressed: _nextStep,
)''',
    ),
    DocumentationDoAndDont<TrButton>(
      type: DoAndDontType.dont_,
      title: 'Não omita semanticsLabel quando usar child sem texto',
      description:
          'Se child contiver apenas ícones ou ilustrações, o leitor de tela '
          'anunciará apenas "botão" sem contexto.',
      code: '''
// Evite TrButton.icon sem semanticsLabel:
TrButton.icon(onPressed: _share, child: const Icon(TrIcons.share))''',
    ),
    DocumentationDoAndDont<TrButton>(
      type: DoAndDontType.dont_,
      title: 'Não diferencie ações críticas apenas por cor sem texto claro',
      description:
          'Usuários com daltonismo dependem do verbo no rótulo e do ícone '
          'para identificar uma ação destrutiva.',
      code: '''
// Combine variante destructive com rótulo explícito:
TrButton(label: 'Excluir conta', variant: TrButtonVariant.destructive, onPressed: _delete)''',
    ),
  ];
}
