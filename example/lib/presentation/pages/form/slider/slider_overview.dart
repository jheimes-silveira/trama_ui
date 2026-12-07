import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrSlider].
class SliderOverviewPage extends StatefulWidget {
  /// Creates a [SliderOverviewPage].
  const SliderOverviewPage({super.key});

  @override
  State<SliderOverviewPage> createState() => _SliderOverviewPageState();
}

class _SliderOverviewPageState extends State<SliderOverviewPage> {
  late final TrSliderController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TrSliderController(value: 35, min: 0, max: 100, step: 5);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrSlider',
      description:
          'Controle deslizante contínuo ou com passos/marks, clamp estrito em [min..max] e suporte a teclado.',
      componentPath: 'lib/src/components/slider/tr_slider.dart',
      child: ComponentSection(
        title: 'Playground Interativo',
        description: 'Arraste o controle ou use as setas do teclado.',
        child: TrCard(
          child: ListenableBuilder(
            listenable: _controller,
            builder: (context, _) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Valor atual: ${_controller.value.toStringAsFixed(0)}%',
                    style: ds.typography.labelLarge,
                  ),
                  SizedBox(height: ds.spacing.sm),
                  TrSlider(
                    controller: _controller,
                    marks: const <double>[0, 25, 50, 75, 100],
                    semanticsLabel: 'Volume',
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
