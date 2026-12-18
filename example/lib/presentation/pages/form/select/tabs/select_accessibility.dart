import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrSelect`.
final class SelectAccessibility
    extends ComponentAccessibilityTab<TrSelect<String>> {
  /// Cria uma [SelectAccessibility].
  const SelectAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'Expõe semanticsLabel e estado de seleção no gatilho e nas opções '
          'do popover.',
    ),
    DocumentationWcagRule(
      criterion: '3.3.2',
      title: 'Rótulos ou Instruções',
      description:
          'Suporta label, description, placeholder e emptyText localizados '
          'via TrLocalizations.',
    ),
    DocumentationWcagRule(
      criterion: '1.4.3',
      title: 'Contraste (Mínimo)',
      description:
          'Herda cores de texto, placeholder e opção selecionada do TrTheme '
          'nos modos claro e escuro.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrSelect<String>>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrSelect<String>>(
      type: DoAndDontType.do_,
      title: 'Sempre forneça label ou semanticsLabel ao TrSelect',
      description:
          'O placeholder desaparece após a seleção; o rótulo mantém o '
          'contexto do campo visível e legível para leitores de tela.',
      example: DocumentationExample<TrSelect<String>>(
        title: 'Seletor com rótulo persistente',
        description: 'O contexto permanece claro mesmo com valor selecionado.',
        componentBuilder: (context) => TrSelect<String>(
          label: const Text('Idioma da interface'),
          initialValue: 'pt',
          options: const [
            TrSelectOption(value: 'pt', label: 'Português (Brasil)'),
            TrSelectOption(value: 'en', label: 'English'),
          ],
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationDoAndDont<TrSelect<String>>(
      type: DoAndDontType.do_,
      title: 'Personalize emptyText quando a busca puder retornar vazio',
      description: 'Mensagens claras explicam por que nenhuma opção apareceu.',
      code: '''
TrSelect<String>.search(
  label: const Text('Cliente'),
  emptyText: 'Nenhum cliente encontrado para este termo',
  options: clients,
)''',
    ),
    DocumentationDoAndDont<TrSelect<String>>(
      type: DoAndDontType.dont_,
      title: 'Não dependa apenas de ícones em leading para diferenciar opções',
      description:
          'Mantenha labels textuais únicos e descritivos para cada opção.',
      code: '''
// Garanta que cada TrSelectOption tenha label claro e distinto.''',
    ),
    DocumentationDoAndDont<TrSelect<String>>(
      type: DoAndDontType.dont_,
      title: 'Não reduza popoverMaxHeight a ponto de cortar opções legíveis',
      description: 'Mantenha altura suficiente para exibir várias opções confortavelmente.',
      code: '''
// Evite popoverMaxHeight muito pequeno (padrão recomendado: 280).''',
    ),
  ];
}
