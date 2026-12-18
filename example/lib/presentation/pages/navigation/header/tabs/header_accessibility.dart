import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrHeader`.
final class HeaderAccessibility extends ComponentAccessibilityTab<TrHeader> {
  /// Cria uma [HeaderAccessibility].
  const HeaderAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '1.3.1',
      title: 'Informações e Relações',
      description:
          'Expõe Semantics(header: true, container: true) para identificação '
          'de marco de cabeçalho por tecnologias assistivas.',
    ),
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'TrHeaderAction declara Semantics(button: true, enabled: onPress != null, '
          'label: semanticsLabel).',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrHeader>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrHeader>(
      type: DoAndDontType.do_,
      title: 'Sempre informe semanticsLabel em TrHeaderAction',
      description:
          'Garante que botões de ícone sejam anunciados com clareza por '
          'leitores de tela.',
      example: DocumentationExample<TrHeader>(
        title: 'Ações com rótulo acessível',
        description: 'Cada ícone possui semanticsLabel descritivo.',
        componentBuilder: (_) => TrHeader(
          title: const Text('Documentos'),
          suffixes: [
            TrHeaderAction(
              icon: TrIcons.search,
              onPress: () {},
              semanticsLabel: 'Buscar documentos',
            ),
          ],
        ),
        contextBuilder: (_, component) => component,
      ),
    ),
    DocumentationDoAndDont<TrHeader>(
      type: DoAndDontType.do_,
      title: 'Prefira TrHeaderAction.back para navegação de retorno',
      description: 'Já fornece semanticsLabel = "Voltar" e ícone padronizado.',
      code: '''
TrHeader.nested(
  title: const Text('Configurações'),
  prefixes: [TrHeaderAction.back(onPress: () => Navigator.pop(context))],
)''',
    ),
    DocumentationDoAndDont<TrHeader>(
      type: DoAndDontType.dont_,
      title: 'Não omita semanticsLabel em ações somente-ícone',
      description:
          'Sem rótulo, usuários cegos não sabem o que o botão executa.',
      code: '''
// Evite omitir semanticsLabel:
TrHeaderAction(icon: TrIcons.filter, onPress: _filter)''',
    ),
    DocumentationDoAndDont<TrHeader>(
      type: DoAndDontType.dont_,
      title: 'Não use minHeight menor que 48px',
      description:
          'Reduzir demais a altura compromete o alvo de toque das ações.',
      code: '''
// Mantenha minHeight >= 48 (padrão 56).''',
    ),
  ];
}
