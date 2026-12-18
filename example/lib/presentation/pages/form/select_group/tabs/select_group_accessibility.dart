import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrSelectGroup`.
final class SelectGroupAccessibility
    extends ComponentAccessibilityTab<TrSelectGroup<String>> {
  /// Cria uma [SelectGroupAccessibility].
  const SelectGroupAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '1.3.1',
      title: 'Informações e Relações',
      description:
          'Agrupa semanticamente os controles filhos sob um único TrLabel '
          'e semanticsLabel compartilhado.',
    ),
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'Delega cada opção para TrRadio (mutuamente exclusivo) ou TrCheckbox '
          '(checked), preservando o papel correto.',
    ),
    DocumentationWcagRule(
      criterion: '3.3.1',
      title: 'Identificação de Erro',
      description:
          'Integra-se ao FormField para exibir mensagens de validação claras '
          'associadas ao grupo.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrSelectGroup<String>>>
  get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrSelectGroup<String>>(
      type: DoAndDontType.do_,
      title: 'Informe label ou semanticsLabel descrevendo a pergunta do grupo',
      description:
          'Permite que leitores de tela contextualizem todas as opções.',
      example: DocumentationExample<TrSelectGroup<String>>(
        title: 'Grupo com rótulo claro',
        description: 'Pergunta associada às opções.',
        componentBuilder: (context) => TrSelectGroup<String>.radio(
          label: const Text('Preferência de contato'),
          initialValue: 'email',
          items: const [
            TrSelectGroupItem(value: 'email', label: Text('E-mail')),
            TrSelectGroupItem(value: 'phone', label: Text('Telefone')),
          ],
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationDoAndDont<TrSelectGroup<String>>(
      type: DoAndDontType.do_,
      title: 'Comunique limites min/max na description do grupo',
      description:
          'Avisar previamente "Escolha de 1 a 3 opções" evita confusão quando '
          'o controlador impede novas seleções.',
      code: '''
TrSelectGroup<String>.checkbox(
  label: const Text('Áreas de interesse'),
  description: const Text('Selecione entre 1 e 3 áreas'),
  controller: _controller,
  items: areaItems,
)''',
    ),
    DocumentationDoAndDont<TrSelectGroup<String>>(
      type: DoAndDontType.dont_,
      title: 'Não reduza itemSpacing a ponto de aproximar demais os alvos de toque',
      description: 'Mantenha espaçamento vertical confortável entre as opções.',
      code: '''
// Preserve itemSpacing >= spacing.sm (padrão do tema).''',
    ),
    DocumentationDoAndDont<TrSelectGroup<String>>(
      type: DoAndDontType.dont_,
      title: 'Não use modo radio quando o usuário puder escolher zero ou vários itens',
      description:
          'Trocar a semântica esperada confunde usuários de leitor de tela e '
          'teclado.',
      code: '''
// Use TrSelectGroup.checkbox para múltipla seleção.''',
    ),
  ];
}
