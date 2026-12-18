// ignore_for_file: deprecated_member_use

import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

const _a11yOptions = <TrChosenOption<String>>[
  TrChosenOption<String>(value: 'BR', label: 'Brasil'),
  TrChosenOption<String>(value: 'PT', label: 'Portugal'),
];

/// Aba Acessibilidade da documentação de `TrChosen`.
final class ChosenAccessibility
    extends ComponentAccessibilityTab<TrChosen<String>> {
  /// Cria uma [ChosenAccessibility].
  const ChosenAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '2.1.1',
      title: 'Teclado',
      description:
          'Suporta abertura, fechamento e navegação via Setas (Cima/Baixo), '
          'Enter, Espaço, Escape, Home, End e busca por caractere inicial (type-ahead).',
    ),
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'Expõe Semantics com button: true, enabled, expanded, label '
          '(placeholder) e value (texto da seleção atual) para leitores de tela.',
    ),
    DocumentationWcagRule(
      criterion: '1.4.11',
      title: 'Contraste Não Textual',
      description:
          'Usa tokens colors.outline, colors.primary (quando aberto) e '
          'colors.onSurface do TrTheme, mantendo contraste nos temas claro e escuro.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrChosen<String>>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrChosen<String>>(
      type: DoAndDontType.do_,
      title: 'Forneça um placeholder claro que identifique o campo',
      description:
          'O componente usa o placeholder como label semântico do gatilho. '
          'Textos específicos ajudam usuários de leitor de tela a entender o propósito.',
      example: DocumentationExample<TrChosen<String>>(
        title: 'Placeholder descritivo',
        description: 'Identifica claramente o dado esperado.',
        componentBuilder: (_) => TrChosen<String>(
          options: _a11yOptions,
          value: null,
          placeholder: 'Selecione o país de faturamento',
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationDoAndDont<TrChosen<String>>(
      type: DoAndDontType.do_,
      title: 'Prefira tamanho medium ou large em telas sensíveis ao toque',
      description:
          'TrChosenSize.medium (48px) e large (56px) garantem área de toque '
          'confortável; reserve small (32px) para interfaces desktop densas.',
      example: DocumentationExample<TrChosen<String>>(
        title: 'Área de toque acessível',
        description: 'Altura mínima de 48px no tamanho medium.',
        componentBuilder: (_) => TrChosen<String>(
          options: _a11yOptions,
          value: 'BR',
          size: TrChosenSize.medium,
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationDoAndDont<TrChosen<String>>(
      type: DoAndDontType.dont_,
      title: 'Não deixe placeholder genérico repetido em vários campos',
      description:
          'Usar "Selecione..." em múltiplos TrChosen na mesma tela dificulta '
          'a distinção ao navegar por teclado ou leitor de tela.',
      code: '''
// Evite placeholders genéricos idênticos:
TrChosen<String>(
  options: countries,
  value: null,
  placeholder: 'Selecione...',
  onChanged: (_) {},
)''',
    ),
    DocumentationDoAndDont<TrChosen<String>>(
      type: DoAndDontType.dont_,
      title: 'Não desabilite opções críticas sem explicar o motivo na tela',
      description:
          'Opções com disabled: true são puladas na navegação por teclado; '
          'forneça contexto visual ou texto auxiliar quando uma escolha estiver indisponível.',
      code: '''
// Informe ao usuário por que a opção está indisponível
// em texto auxiliar próximo ao campo.
const TrChosenOption<String>(
  value: 'express',
  label: 'Entrega Expressa (indisponível para o CEP)',
  disabled: true,
)''',
    ),
  ];
}
