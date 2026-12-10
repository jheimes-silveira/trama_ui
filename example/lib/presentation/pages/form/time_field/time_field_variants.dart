import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrTimeField].
class TimeFieldVariantsPage extends StatelessWidget {
  /// Creates a [TimeFieldVariantsPage].
  const TimeFieldVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrTimeField — Variantes',
      description: 'Formatos 24h/12h, intervalos de minutos, somente leitura e desabilitado.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Configurações',
            description: 'Demonstrações interativas de TrTimeField.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  TrTimeField(
                    label: const Text('Formato 24h'),
                    initialTime: TrLocalTime(14, 30),
                    hour24: true,
                    clearable: true,
                    onChanged: (_) {},
                  ),
                  SizedBox(height: ds.spacing.lg),
                  TrTimeField(
                    label: const Text('Formato 12h (AM/PM)'),
                    initialTime: TrLocalTime(9, 0),
                    hour24: false,
                    onChanged: (_) {},
                  ),
                  SizedBox(height: ds.spacing.lg),
                  TrTimeField(
                    label: const Text('Intervalo de 15 min'),
                    initialTime: TrLocalTime(8, 15),
                    minuteInterval: 15,
                    onChanged: (_) {},
                  ),
                  SizedBox(height: ds.spacing.lg),
                  const TrTimeField(
                    label: Text('Desabilitado'),
                    initialTime: null,
                    enabled: false,
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Variantes',
            description: 'Combinações suportadas pela API de TrTimeField.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'hour24: true',
                  description: 'Exibe horário no formato de 24 horas.',
                ),
                VariantItem(
                  name: 'hour24: false',
                  description:
                      'Exibe horário no formato de 12 horas com AM/PM.',
                ),
                VariantItem(
                  name: 'minuteInterval',
                  description: 'Restringe os minutos a múltiplos de N.',
                ),
                VariantItem(
                  name: 'clearable: true',
                  description: 'Permite limpar o valor selecionado.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
