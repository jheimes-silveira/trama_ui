import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrTimeField`.
final class TimeFieldAccessibility
    extends ComponentAccessibilityTab<TrTimeField> {
  /// Cria uma [TimeFieldAccessibility].
  const TimeFieldAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '2.1.1',
      title: 'Teclado',
      description:
          'Permite digitar o horário diretamente pelo teclado sem depender '
          'exclusivamente do seletor de roletas no popover.',
    ),
    DocumentationWcagRule(
      criterion: '3.3.1',
      title: 'Identificação de Erro',
      description:
          'Valida o formato digitado e exibe mensagens de erro localizadas via '
          'TrLocalizations.',
    ),
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'Suporta label, description e semanticsLabel para identificação '
          'clara em leitores de tela.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrTimeField>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrTimeField>(
      type: DoAndDontType.do_,
      title: 'Informe o formato esperado na description ou hint',
      description:
          'Ajuda usuários que digitam o horário pelo teclado a acertar o '
          'padrão (HH:mm ou hh:mm AM/PM) na primeira tentativa.',
      example: DocumentationExample<TrTimeField>(
        title: 'Campo com instrução de formato',
        description: 'Rótulo e dica explícita.',
        componentBuilder: (context) => TrTimeField(
          label: const Text('Horário de saída'),
          description: const Text('Formato 24h (ex.: 17:30)'),
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationDoAndDont<TrTimeField>(
      type: DoAndDontType.do_,
      title: 'Forneça semanticsLabel quando o campo não tiver label visível',
      description:
          'Em grades de horários, semanticsLabel diferencia "Início" de "Fim".',
      code: '''
TrTimeField(
  semanticsLabel: 'Horário de término do turno',
  onChanged: (t) => setState(() => _end = t),
)''',
    ),
    DocumentationDoAndDont<TrTimeField>(
      type: DoAndDontType.dont_,
      title: 'Não bloqueie a digitação com readOnly sem necessidade',
      description:
          'A entrada textual é o caminho mais rápido para usuários de teclado '
          'e leitores de tela.',
      code: '''
// Mantenha readOnly: false (padrão) sempre que possível.''',
    ),
    DocumentationDoAndDont<TrTimeField>(
      type: DoAndDontType.dont_,
      title:
          'Não reduza popoverWidth abaixo do necessário para 3 roletas em 12h',
      description:
          'No modo 12h (hour24: false), há 3 colunas (hora, minuto, AM/PM).',
      code: '''
// Preserve popoverWidth >= 240 para boa legibilidade.''',
    ),
  ];
}
