import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrMultiSelect`.
final class MultiSelectAccessibility
    extends ComponentAccessibilityTab<TrMultiSelect<String>> {
  /// Cria uma [MultiSelectAccessibility].
  const MultiSelectAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '2.1.1',
      title: 'Teclado',
      description:
          'Permite abrir o popover, focar o campo de busca e interagir com '
          'opções e chips removíveis via teclado.',
    ),
    DocumentationWcagRule(
      criterion: '3.3.2',
      title: 'Rótulos ou Instruções',
      description:
          'Integra TrLabel para anunciar rótulo, descrição auxiliar e erros '
          'de validação com liveRegion.',
    ),
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'Suporta semanticsLabel no gatilho e rótulos claros em cada opção '
          'e chip selecionado.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrMultiSelect<String>>>
  get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrMultiSelect<String>>(
      type: DoAndDontType.do_,
      title: 'Informe limites min e max na description',
      description:
          'Explicar previamente quantos itens podem ser selecionados evita '
          'frustração quando opções extras deixam de ser marcáveis.',
      example: DocumentationExample<TrMultiSelect<String>>(
        title: 'Limite comunicado na descrição',
        description: 'Usuário sabe de antemão o máximo permitido.',
        componentBuilder: (context) => const TrMultiSelect<String>(
          options: [
            TrSelectOption(value: 'a', label: 'Backend'),
            TrSelectOption(value: 'b', label: 'Frontend'),
            TrSelectOption(value: 'c', label: 'Mobile'),
          ],
          max: 2,
          label: Text('Áreas principais'),
          description: Text('Selecione até 2 áreas.'),
        ),
        contextBuilder: (context, component) =>
            SizedBox(width: 320, child: component),
      ),
    ),
    DocumentationDoAndDont<TrMultiSelect<String>>(
      type: DoAndDontType.do_,
      title: 'Forneça semanticsLabel quando usar o seletor sem label visível',
      description:
          'Em barras de filtro horizontais, semanticsLabel anuncia o critério '
          'filtrado para leitores de tela.',
      code: '''
TrMultiSelect<String>(
  options: statusOptions,
  placeholder: 'Status',
  semanticsLabel: 'Filtrar pedidos por status',
)''',
    ),
    DocumentationDoAndDont<TrMultiSelect<String>>(
      type: DoAndDontType.dont_,
      title: 'Não use rótulos de opções excessivamente longos',
      description:
          'Chips muito extensos quebram o layout e dificultam a leitura em '
          'telas estreitas e leitores de tela.',
      code: '''
// Prefira rótulos concisos e objetivos em TrSelectOption.label.''',
    ),
    DocumentationDoAndDont<TrMultiSelect<String>>(
      type: DoAndDontType.dont_,
      title: 'Não omita feedback textual ao exibir erro de validação',
      description:
          'Sempre forneça uma mensagem clara em error explicando o que falta '
          'selecionar.',
      code: '''
TrMultiSelect<String>(
  options: options,
  error: const Text('Selecione ao menos uma opção.'),
)''',
    ),
  ];
}
