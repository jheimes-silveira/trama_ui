import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrTimePicker`.
final class TimePickerAccessibility
    extends ComponentAccessibilityTab<TrTimePicker> {
  /// Cria uma [TimePickerAccessibility].
  const TimePickerAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'Suporta semanticsLabel e herda a semântica acessível das roletas '
          'do TrPicker subjacente.',
    ),
    DocumentationWcagRule(
      criterion: '1.4.3',
      title: 'Contraste (Mínimo)',
      description:
          'Herda cores de item selecionado, itens adjacentes e separador do '
          'TrTheme em claro e escuro.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrTimePicker>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrTimePicker>(
      type: DoAndDontType.do_,
      title:
          'Forneça semanticsLabel descrevendo qual horário está sendo ajustado',
      description:
          'Diferencia seletores como "Horário de entrada" e "Horário de saída" '
          'para leitores de tela.',
      code: '''
TrTimePicker(
  semanticsLabel: 'Selecionar horário do alarme',
  onChanged: (t) => setState(() => _alarm = t),
)''',
    ),
    DocumentationDoAndDont<TrTimePicker>(
      type: DoAndDontType.do_,
      title: 'Ofereça TrTimeField quando o usuário precisar digitar o horário',
      description:
          'Usuários de teclado e tecnologias assistivas frequentemente '
          'preferem digitar "14:30" em vez de rolar múltiplas roletas.',
      example: DocumentationExample<TrTimePicker>(
        title: 'Seletor com intervalo acessível',
        description: 'Intervalo de 15 min reduz o esforço de rolagem.',
        componentBuilder: (context) =>
            TrTimePicker(minuteInterval: 15, onChanged: (_) {}),
        contextBuilder: (context, component) =>
            SizedBox(height: 150, child: component),
      ),
    ),
    DocumentationDoAndDont<TrTimePicker>(
      type: DoAndDontType.dont_,
      title: 'Não comprima a altura do container abaixo de 140px',
      description:
          'Alturas muito reduzidas ocultam os itens vizinhos da roleta e '
          'prejudicam a percepção de rolagem.',
      code: '''
// Mantenha altura >= 150px para boa visualização das roletas.''',
    ),
    DocumentationDoAndDont<TrTimePicker>(
      type: DoAndDontType.dont_,
      title: 'Não remova o contraste de separatorTextStyle',
      description:
          'O separador ":" ajuda a distinguir visualmente horas e minutos.',
      code: '''
// Preserve separatorTextStyle derivado de TrTimePickerStyle.inherit(theme).''',
    ),
  ];
}
