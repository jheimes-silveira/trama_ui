import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrTimePicker].
class TimePickerVariantsPage extends StatelessWidget {
  /// Creates a [TimePickerVariantsPage].
  const TimePickerVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrTimePicker — Variantes',
      description:
          'Formatos 24h/12h, intervalos de hora e minuto e estado desabilitado.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Configurações',
            description: 'Demonstrações interativas de TrTimePicker.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text('Modo 24h', style: ds.typography.labelLarge),
                  SizedBox(height: ds.spacing.sm),
                  TrTimePicker(
                    hour24: true,
                    onChanged: (_) {},
                  ),
                  SizedBox(height: ds.spacing.lg),
                  Text('Modo 12h (AM/PM)', style: ds.typography.labelLarge),
                  SizedBox(height: ds.spacing.sm),
                  TrTimePicker(
                    hour24: false,
                    onChanged: (_) {},
                  ),
                  SizedBox(height: ds.spacing.lg),
                  Text('Intervalo de 30 min', style: ds.typography.labelLarge),
                  SizedBox(height: ds.spacing.sm),
                  TrTimePicker(
                    minuteInterval: 30,
                    onChanged: (_) {},
                  ),
                  SizedBox(height: ds.spacing.lg),
                  Text('Desabilitado', style: ds.typography.labelLarge),
                  SizedBox(height: ds.spacing.sm),
                  const TrTimePicker(enabled: false),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Variantes',
            description: 'Combinações suportadas pela API de TrTimePicker.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'hour24: true',
                  description: 'Colunas de hora e minuto em 24h.',
                ),
                VariantItem(
                  name: 'hour24: false',
                  description: 'Adiciona uma terceira coluna AM/PM.',
                ),
                VariantItem(
                  name: 'minuteInterval',
                  description: 'Define o passo entre os minutos.',
                ),
                VariantItem(
                  name: 'enabled: false',
                  description: 'Estado desabilitado, não interativo.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
