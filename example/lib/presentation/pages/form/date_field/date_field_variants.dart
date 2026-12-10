import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrDateField].
class DateFieldVariantsPage extends StatelessWidget {
  /// Creates a [DateFieldVariantsPage].
  const DateFieldVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrDateField — Variantes',
      description:
          'Estados e configurações reais: limpeza rápida, somente leitura, '
          'restrição de intervalo e desabilitado.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Estados e Configurações',
            description: 'Demonstrações interativas de TrDateField.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  TrDateField(
                    label: const Text('Data com limpeza'),
                    description: const Text(
                      'Digite dd/MM/yyyy ou use o calendário.',
                    ),
                    initialDate: TrLocalDate(2026, 1, 15),
                    clearable: true,
                    onChanged: (_) {},
                  ),
                  SizedBox(height: ds.spacing.lg),
                  TrDateField(
                    label: const Text('Somente leitura'),
                    initialDate: TrLocalDate(2026, 1, 15),
                    readOnly: true,
                    onChanged: (_) {},
                  ),
                  SizedBox(height: ds.spacing.lg),
                  TrDateField(
                    label: const Text('Intervalo restrito'),
                    description: const Text(
                      'Apenas de 01/01/2026 a 31/03/2026.',
                    ),
                    start: TrLocalDate(2026, 1, 1),
                    end: TrLocalDate(2026, 3, 31),
                    onChanged: (_) {},
                  ),
                  SizedBox(height: ds.spacing.lg),
                  const TrDateField(
                    label: Text('Desabilitado'),
                    initialDate: null,
                    enabled: false,
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Variantes',
            description: 'Combinações suportadas pela API de TrDateField.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'TrDateField()',
                  description:
                      'Campo padrão com digitação mascarada e calendário.',
                ),
                VariantItem(
                  name: 'clearable: true',
                  description:
                      'Exibe botão de limpar quando há valor selecionado.',
                ),
                VariantItem(
                  name: 'readOnly: true',
                  description:
                      'Permite seleção apenas pelo calendário, sem digitação.',
                ),
                VariantItem(
                  name: 'start / end',
                  description:
                      'Restringe as datas selecionáveis a um intervalo.',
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
