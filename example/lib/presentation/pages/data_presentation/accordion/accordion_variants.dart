import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants and states showcase for [TrAccordion].
class AccordionVariantsPage extends StatefulWidget {
  /// Creates an [AccordionVariantsPage].
  const AccordionVariantsPage({super.key});

  @override
  State<AccordionVariantsPage> createState() => _AccordionVariantsPageState();
}

class _AccordionVariantsPageState extends State<AccordionVariantsPage> {
  final TrAccordionController _minOneController = TrAccordionController(
    min: 1,
    max: 2,
    initialExpanded: const <int>{0},
  );

  @override
  void dispose() {
    _minOneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrAccordion — Variantes',
      description: 'Restrições de abertura (min/max), itens desabilitados e estilo sem divisores.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Com Mínimo/Máximo (min: 1, max: 2) e Item Desabilitado',
            description: 'Garante ao menos 1 painel aberto e bloqueia interação em itens desabilitados.',
            child: TrCard(
              child: TrAccordion(
                controller: _minOneController,
                children: const <TrAccordionItem>[
                  TrAccordionItem(
                    title: Text('Seção obrigatória (min: 1)'),
                    child: Text(
                      'Não pode ser recolhida se for a única seção atualmente aberta.',
                    ),
                  ),
                  TrAccordionItem(
                    title: Text('Seção complementar'),
                    child: Text(
                      'Pode ser aberta em conjunto até o limite max: 2.',
                    ),
                  ),
                  TrAccordionItem(
                    title: Text('Seção bloqueada'),
                    enabled: false,
                    child: Text('Conteúdo inacessível quando enabled: false.'),
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Estados & Modos',
            description:
                'Comportamentos controlados por TrAccordionController.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'Padrão (min: 0, max: null)',
                  description: 'Permite expandir e recolher múltiplas seções livremente.',
                ),
                VariantItem(
                  name: 'TrAccordionController.radio',
                  description: 'Mantém no máximo 1 seção aberta, alternando automaticamente.',
                ),
                VariantItem(
                  name: 'Item desabilitado',
                  description:
                      'Exibe cores de TrColors.disabled e bloqueia ativação.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
