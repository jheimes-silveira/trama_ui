import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrSlider`.
final class SliderAccessibility extends ComponentAccessibilityTab<TrSlider> {
  /// Cria uma [SliderAccessibility].
  const SliderAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '2.1.1',
      title: 'Teclado',
      description:
          'Responde a ArrowRight/ArrowUp (aumentar), ArrowLeft/ArrowDown '
          '(diminuir), Home (mínimo) e End (máximo).',
    ),
    DocumentationWcagRule(
      criterion: '2.4.7',
      title: 'Foco Visível',
      description:
          'Renderiza TrFocusedOutline ao redor do polegar quando o controle '
          'recebe foco por teclado.',
    ),
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'Expõe semântica de slider com valor atual, ações de incremento/'
          'decremento e semanticsLabel.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrSlider>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrSlider>(
      type: DoAndDontType.do_,
      title:
          'Forneça semanticsLabel descritivo quando o slider não tiver label',
      description:
          'Ajuda leitores de tela a anunciar o que o valor numérico controla.',
      code: '''
TrSlider(
  value: _volume,
  min: 0,
  max: 100,
  semanticsLabel: 'Volume do reprodutor de áudio',
  onChanged: (v) => setState(() => _volume = v),
)''',
    ),
    DocumentationDoAndDont<TrSlider>(
      type: DoAndDontType.do_,
      title: 'Use step adequado para navegação confortável por teclado',
      description:
          'Passos bem calibrados evitam que o usuário precise pressionar '
          'setas dezenas de vezes para cruzar o intervalo.',
      example: DocumentationExample<TrSlider>(
        title: 'Passos acessíveis de 10%',
        description: 'Dez pressionamentos cobrem todo o intervalo.',
        componentBuilder: (context) => TrSlider(
          value: 50,
          min: 0,
          max: 100,
          step: 10,
          label: const Text('Sensibilidade: 50%'),
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationDoAndDont<TrSlider>(
      type: DoAndDontType.dont_,
      title: 'Não reduza thumbSize abaixo de 16px',
      description: 'Polegares pequenos dificultam o arraste em telas sensíveis ao toque.',
      code: '''
// Evite: TrSliderStyle.inherit(ds).copyWith(thumbSize: 10)''',
    ),
    DocumentationDoAndDont<TrSlider>(
      type: DoAndDontType.dont_,
      title: 'Não remova o contraste da borda do polegar',
      description:
          'thumbBorderColor garante visibilidade do polegar sobre fundos '
          'claros ou escuros.',
      code: '''
// Preserve thumbBorderColor contrastando com thumbColor e surface.''',
    ),
  ];
}
