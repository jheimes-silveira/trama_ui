import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrDateField`.
final class DateFieldAccessibility
    extends ComponentAccessibilityTab<TrDateField> {
  /// Cria uma [DateFieldAccessibility].
  const DateFieldAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '2.1.1',
      title: 'Teclado',
      description:
          'Permite entrada completa por digitação no teclado sem depender '
          'exclusivamente do seletor visual de calendário.',
    ),
    DocumentationWcagRule(
      criterion: '3.3.1',
      title: 'Identificação de Erros',
      description:
          'Exibe mensagens localizadas claras quando o formato é inválido ou '
          'a data está fora do intervalo [start, end].',
    ),
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'Suporta semanticsLabel, label e description integrados para '
          'anúncio claro em leitores de tela.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrDateField>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrDateField>(
      type: DoAndDontType.do_,
      title: 'Explique restrições de intervalo em description',
      description:
          'Quando start, end ou selectableDayPredicate restringem datas, '
          'informe a regra previamente para evitar erros evitáveis.',
      example: DocumentationExample<TrDateField>(
        title: 'Campo com instrução clara',
        description: 'Informa o formato e a regra de dias úteis.',
        componentBuilder: (context) => const TrDateField(
          label: Text('Data do agendamento'),
          description: Text('Informe uma data útil no formato dd/MM/yyyy.'),
        ),
        contextBuilder: (context, component) =>
            SizedBox(width: 320, child: component),
      ),
    ),
    DocumentationDoAndDont<TrDateField>(
      type: DoAndDontType.do_,
      title: 'Forneça semanticsLabel quando o campo não possuir label visível',
      description:
          'Em barras de filtro compactas, semanticsLabel identifica se o campo '
          'representa data inicial ou data final.',
      code: '''
TrDateField(
  semanticsLabel: 'Data inicial do filtro de faturas',
  clearable: true,
)''',
    ),
    DocumentationDoAndDont<TrDateField>(
      type: DoAndDontType.dont_,
      title: 'Não bloqueie a digitação sem necessidade real',
      description:
          'Usuários de teclado e leitores de tela frequentemente preferem '
          'digitar a data diretamente; use readOnly apenas para exibição fixa.',
      code: '''
// Evite readOnly: true em campos editáveis comuns.''',
    ),
    DocumentationDoAndDont<TrDateField>(
      type: DoAndDontType.dont_,
      title: 'Não omita feedback de validação quando validator rejeitar a data',
      description:
          'Retorne sempre uma string explicativa no validator indicando o que '
          'precisa ser corrigido.',
      code: '''
// Retorne mensagem clara em vez de string vazia:
validator: (v) => v == null ? 'Informe a data de vencimento.' : null''',
    ),
  ];
}
