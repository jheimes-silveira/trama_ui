import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrHeader` (App Bar).
final class AppBarAccessibility extends ComponentAccessibilityTab<TrHeader> {
  /// Cria uma [AppBarAccessibility].
  const AppBarAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '1.3.1',
      title: 'Informações e Relações',
      description:
          'Envolve o cabeçalho em Semantics(header: true, container: true), '
          'permitindo que leitores de tela naveguem diretamente por cabeçalhos.',
    ),
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'TrHeaderAction expõe Semantics(button: true, enabled: onPress != null, '
          'label: semanticsLabel) para ações somente-ícone.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrHeader>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrHeader>(
      type: DoAndDontType.do_,
      title: 'Informe semanticsLabel em todo TrHeaderAction',
      description:
          'Botões com apenas ícone precisam de rótulo descritivo para leitores '
          'de tela anunciarem a ação corretamente.',
      example: DocumentationExample<TrHeader>(
        title: 'Ações com rótulo semântico',
        description: 'Cada ícone anuncia sua finalidade.',
        componentBuilder: (_) => TrHeader(
          title: const Text('Notificações'),
          suffixes: [
            TrHeaderAction(
              icon: TrIcons.check,
              onPress: () {},
              semanticsLabel: 'Marcar todas como lidas',
            ),
          ],
        ),
        contextBuilder: (_, component) => component,
      ),
    ),
    DocumentationDoAndDont<TrHeader>(
      type: DoAndDontType.do_,
      title: 'Use TrHeaderAction.back para manter o rótulo padrão "Voltar"',
      description:
          'O construtor nomeado já define semanticsLabel = "Voltar" e o ícone '
          'padronizado de retorno.',
      code: '''
TrHeader.nested(
  title: const Text('Perfil'),
  prefixes: [TrHeaderAction.back(onPress: () => Navigator.pop(context))],
)''',
    ),
    DocumentationDoAndDont<TrHeader>(
      type: DoAndDontType.dont_,
      title: 'Não omita semanticsLabel em ações somente-ícone',
      description:
          'Sem semanticsLabel, o leitor de tela anuncia apenas "botão", '
          'deixando a ação ambígua.',
      code: '''
// Incorreto: sem semanticsLabel
TrHeaderAction(icon: TrIcons.search, onPress: _search)''',
    ),
    DocumentationDoAndDont<TrHeader>(
      type: DoAndDontType.dont_,
      title: 'Não use cores de baixo contraste em rootTitleStyle ou backgroundColor',
      description:
          'Mantenha razão de contraste mínima de 4.5:1 entre o título e o '
          'fundo do cabeçalho.',
      code: '''
// Evite combinar cores de baixo contraste no estilo customizado.''',
    ),
  ];
}
