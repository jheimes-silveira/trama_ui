import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Variantes da documentação de `TrSlider`.
final class SliderVariants extends ComponentVariantsTab<TrSlider> {
  /// Cria uma [SliderVariants].
  const SliderVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrSlider>> get variants => [
    DocumentationVariant<TrSlider>(
      name: 'Contínuo',
      description: 'Ajuste fluido sem passo fixo entre min e max.',
      example: DocumentationExample<TrSlider>(
        title: 'Slider contínuo',
        description: 'Intervalo padrão de 0.0 a 1.0.',
        componentBuilder: (context) => TrSlider(
          value: 0.45,
          label: const Text('Opacidade: 45%'),
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationVariant<TrSlider>(
      name: 'Discreto com Marcas (step + marks)',
      description: 'Trava o polegar em múltiplos de step com pontos na trilha.',
      example: DocumentationExample<TrSlider>(
        title: 'Slider discreto',
        description: 'Passos de 20 com 6 marcas.',
        componentBuilder: (context) => TrSlider(
          value: 60,
          min: 0,
          max: 100,
          step: 20,
          marks: const [0, 20, 40, 60, 80, 100],
          label: const Text('Nível de zoom: 60%'),
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationVariant<TrSlider>(
      name: 'Desabilitado',
      description: 'Impede arraste e aplica cores desabilitadas do tema.',
      example: DocumentationExample<TrSlider>(
        title: 'Slider desabilitado',
        description: 'enabled: false.',
        componentBuilder: (context) => const TrSlider(
          value: 50,
          min: 0,
          max: 100,
          enabled: false,
          label: Text('Limite fixo do plano: 50 GB'),
        ),
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Habilitado',
      description: 'Trilha preenchida em activeTrackColor e polegar com borda thumbBorderColor.',
    ),
    StateItem(
      name: 'Focado por teclado',
      description: 'Exibe TrFocusedOutline ao redor do polegar e responde a ArrowLeft/Right/Up/Down, Home e End.',
    ),
    StateItem(
      name: 'Erro',
      description:
          'Renderiza TrLabelState.error com mensagem abaixo do slider.',
    ),
    StateItem(
      name: 'Desabilitado',
      description: 'Bloqueia gestos e teclado usando disabledActiveTrackColor e disabledThumbColor.',
    ),
  ];
}
