import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Visão Geral da documentação de `TrSlider`.
final class SliderOverview extends ComponentOverviewTab<TrSlider> {
  /// Cria uma [SliderOverview].
  const SliderOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _SliderPlayground();

  @override
  List<DocumentationDoAndDont<TrSlider>> get usageDoAndDont => [
    DocumentationDoAndDont<TrSlider>(
      type: DoAndDontType.do_,
      title: 'Exiba o valor atual no rótulo ou descrição para dar precisão',
      description:
          'Mostrar a unidade (%, dB, R\$) junto ao label ajuda o usuário a '
          'ajustar o valor exato sem adivinhação.',
      example: DocumentationExample<TrSlider>(
        title: 'Volume com leitura percentual',
        description: 'Valor explícito no rótulo.',
        componentBuilder: (context) => TrSlider(
          value: 70,
          min: 0,
          max: 100,
          step: 5,
          label: const Text('Volume das notificações: 70%'),
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationDoAndDont<TrSlider>(
      type: DoAndDontType.do_,
      title: 'Use step e marks quando apenas valores discretos fizerem sentido',
      description:
          'Marcas visuais na trilha comunicam pontos de parada recomendados.',
      example: DocumentationExample<TrSlider>(
        title: 'Qualidade de exportação com marcas',
        description: 'Passos de 25% com marcas visíveis.',
        componentBuilder: (context) => TrSlider(
          value: 75,
          min: 0,
          max: 100,
          step: 25,
          marks: const [0, 25, 50, 75, 100],
          label: const Text('Qualidade JPEG: 75%'),
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationDoAndDont<TrSlider>(
      type: DoAndDontType.do_,
      title:
          'Use onChangeEnd para disparar chamadas de API ou cálculos pesados',
      description:
          'Atualize a UI local em onChanged e persista o valor apenas quando '
          'o usuário soltar o polegar.',
      code: '''
TrSlider(
  value: _radiusKm,
  min: 1,
  max: 50,
  onChanged: (v) => setState(() => _radiusKm = v),
  onChangeEnd: (v) => _fetchStoresWithin(v),
)''',
    ),
    DocumentationDoAndDont<TrSlider>(
      type: DoAndDontType.dont_,
      title: 'Não use TrSlider para entrada numérica exata de intervalo amplo',
      description:
          'Para digitar valores como R\$ 1.437,50 ou CEP, um TrTextField '
          'numérico é muito mais rápido e preciso.',
      code: '''
// Evite TrSlider com min: 0, max: 100000 para valores financeiros exatos.''',
    ),
    DocumentationDoAndDont<TrSlider>(
      type: DoAndDontType.dont_,
      title: 'Não passe max <= min',
      description:
          'TrSlider exige max > min (assert) quando controller é omitido.',
      code: '''
// Incorreto: dispara assert
TrSlider(min: 10, max: 10, value: 10)''',
    ),
    DocumentationDoAndDont<TrSlider>(
      type: DoAndDontType.dont_,
      title: 'Não esqueça de descartar TrSliderController externo',
      description:
          'Quando controller é instanciado fora do widget, chame dispose() no '
          'State.dispose().',
      code: '''
@override
void dispose() {
  _sliderController.dispose();
  super.dispose();
}''',
    ),
  ];

  @override
  List<DocumentationExample<TrSlider>> get realExamples => [
    DocumentationExample<TrSlider>(
      title: 'Filtros — Raio de Busca em Quilômetros',
      description: 'Ajuste contínuo com passos de 5 km para busca local.',
      componentBuilder: (context) => TrSlider(
        value: 15,
        min: 5,
        max: 50,
        step: 5,
        marks: const [5, 15, 30, 50],
        label: const Text('Raio de entrega: 15 km'),
        description: const Text('Restaurantes disponíveis na sua região'),
        onChanged: (_) {},
      ),
    ),
    DocumentationExample<TrSlider>(
      title: 'Mídia — Controle de Brilho da Tela',
      description: 'Controle contínuo entre 0.0 e 1.0.',
      componentBuilder: (context) => TrSlider(
        value: 0.65,
        min: 0.0,
        max: 1.0,
        label: const Text('Brilho do painel: 65%'),
        onChanged: (_) {},
      ),
    ),
    DocumentationExample<TrSlider>(
      title: 'Validação — Limite de Orçamento Excedido',
      description: 'Exibe mensagem de erro abaixo do controle deslizante.',
      componentBuilder: (context) => TrSlider(
        value: 90,
        min: 0,
        max: 100,
        step: 10,
        label: const Text('Alocação de CPU: 90%'),
        error: const Text('Acima de 80% pode impactar a latência do serviço'),
        onChanged: (_) {},
      ),
    ),
  ];
}

class _SliderPlayground extends StatefulWidget {
  const _SliderPlayground();

  @override
  State<_SliderPlayground> createState() => _SliderPlaygroundState();
}

class _SliderPlaygroundState extends State<_SliderPlayground> {
  double _value = 40;

  @override
  Widget build(BuildContext context) {
    return TrSlider(
      value: _value,
      min: 0,
      max: 100,
      step: 5,
      marks: const [0, 25, 50, 75, 100],
      label: Text('Desconto aplicado: ${_value.round()}%'),
      description: const Text(
        'Arraste ou use as setas do teclado para ajustar',
      ),
      onChanged: (v) => setState(() => _value = v),
    );
  }
}
