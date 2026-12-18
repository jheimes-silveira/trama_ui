import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrAutocomplete`.
final class AutocompleteAccessibility
    extends ComponentAccessibilityTab<TrAutocomplete> {
  /// Cria uma [AutocompleteAccessibility].
  const AutocompleteAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '2.1.1',
      title: 'Teclado',
      description:
          'Suporta ArrowDown, ArrowUp, Enter e Escape para abrir, navegar, '
          'confirmar e fechar sugestões sem uso de mouse.',
    ),
    DocumentationWcagRule(
      criterion: '2.4.7',
      title: 'Foco Visível',
      description:
          'Indica claramente o foco no campo e o destaque visual do item '
          'selecionado no popover.',
    ),
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'Aceita semanticsLabel, label e error integrados ao TrLabel para '
          'leitura consistente em leitores de tela.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrAutocomplete>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrAutocomplete>(
      type: DoAndDontType.do_,
      title: 'Informe semanticsLabel quando o campo não tiver label visível',
      description:
          'Em barras de busca compactas sem rótulo externo, semanticsLabel '
          'garante que leitores de tela anunciem o propósito do campo.',
      code: '''
TrAutocomplete(
  options: cities,
  hint: 'Buscar cidade',
  semanticsLabel: 'Buscar cidade de destino',
)''',
    ),
    DocumentationDoAndDont<TrAutocomplete>(
      type: DoAndDontType.do_,
      title: 'Mantenha alto contraste entre item normal e item destacado',
      description:
          'O destaque por teclado precisa ser distinguível tanto por cor de '
          'fundo quanto por peso tipográfico.',
      example: DocumentationExample<TrAutocomplete>(
        title: 'Contraste padrão do TrTheme',
        description: 'Usa tokens semânticos de superfície e cor primária.',
        componentBuilder: (context) => const TrAutocomplete(
          options: ['Curitiba', 'Porto Alegre', 'São Paulo'],
          label: Text('Cidade'),
          hint: 'Use as setas após digitar',
          openOnFocus: true,
        ),
        contextBuilder: (context, component) =>
            SizedBox(width: 300, child: component),
      ),
    ),
    DocumentationDoAndDont<TrAutocomplete>(
      type: DoAndDontType.dont_,
      title: 'Não confie apenas no hint como única identificação acessível',
      description:
          'O placeholder desaparece assim que o usuário começa a digitar; '
          'sempre combine com label ou semanticsLabel.',
      code: '''
// Evite usar apenas hint sem label nem semanticsLabel:
TrAutocomplete(options: cities, hint: 'Cidade')''',
    ),
    DocumentationDoAndDont<TrAutocomplete>(
      type: DoAndDontType.dont_,
      title: 'Não bloqueie teclas de seta ou Escape no ancestral do campo',
      description:
          'Atalhos globais que interceptam ArrowDown/ArrowUp/Escape impedem a '
          'navegação por teclado nas sugestões.',
      code: '''
// Preserve o foco e os eventos de teclado do TrAutocomplete.''',
    ),
  ];
}
