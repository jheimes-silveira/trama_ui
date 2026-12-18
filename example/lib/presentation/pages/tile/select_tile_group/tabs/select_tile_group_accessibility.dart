import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrSelectTileGroup`.
final class SelectTileGroupAccessibility
    extends ComponentAccessibilityTab<TrSelectTileGroup<String>> {
  /// Cria uma [SelectTileGroupAccessibility].
  const SelectTileGroupAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '2.1.1',
      title: 'Teclado',
      description:
          'Cada opção é renderizada como TrTile interativo, navegável por Tab '
          'e acionável via Enter ou Space.',
    ),
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'Propaga selected e checked em cada TrTile, além de semanticsLabel '
          'no grupo e nas opções individuais.',
    ),
    DocumentationWcagRule(
      criterion: '3.3.1',
      title: 'Identificação de Erro',
      description:
          'Integra-se ao FormField para exibir mensagens de erro textuais '
          'junto à borda de erro.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrSelectTileGroup<String>>>
  get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrSelectTileGroup<String>>(
      type: DoAndDontType.do_,
      title: 'Informe semanticsLabel no grupo quando não houver label visual',
      description:
          'Garante que leitores de tela anunciem o contexto das opções '
          'selecionáveis.',
      example: DocumentationExample<TrSelectTileGroup<String>>(
        title: 'Grupo acessível sem cabeçalho visual',
        description: 'semanticsLabel anuncia o propósito do conjunto.',
        componentBuilder: (context) => const TrSelectTileGroup<String>(
          semanticsLabel: 'Ordenação da lista de pedidos',
          initialValue: {'recent'},
          children: [
            TrSelectTile<String>(value: 'recent', title: Text('Mais recentes')),
            TrSelectTile<String>(value: 'amount', title: Text('Maior valor')),
          ],
        ),
      ),
    ),
    DocumentationDoAndDont<TrSelectTileGroup<String>>(
      type: DoAndDontType.do_,
      title: 'Mantenha o ícone de marcação visível ao lado da cor de seleção',
      description:
          'O ícone padrão TrIcons.check reforça o estado selecionado sem '
          'depender apenas de cor.',
      code: '''
// O indicador padrão já exibe TrIcons.check quando selecionado.''',
    ),
    DocumentationDoAndDont<TrSelectTileGroup<String>>(
      type: DoAndDontType.dont_,
      title: 'Não substitua suffix por um widget vazio sem sinal visual',
      description:
          'Sobrescrever suffix com SizedBox.shrink() remove o indicador '
          'não-cromático de seleção.',
      code: '''
// Evite esconder o indicador de marcação:
const TrSelectTile(
  value: 'a',
  title: Text('Opção A'),
  suffix: SizedBox.shrink(), // Remove o check!
)''',
    ),
    DocumentationDoAndDont<TrSelectTileGroup<String>>(
      type: DoAndDontType.dont_,
      title: 'Não deixe opções desabilitadas sem explicar o motivo',
      description:
          'Use subtitle ou description para informar por que determinada '
          'opção não pode ser selecionada.',
      code: '''
const TrSelectTile(
  value: 'sso',
  title: Text('SSO SAML'),
  subtitle: Text('Disponível apenas no plano Enterprise'),
  enabled: false,
)''',
    ),
  ];
}
