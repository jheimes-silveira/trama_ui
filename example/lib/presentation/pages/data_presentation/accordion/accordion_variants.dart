import 'package:flutter/material.dart';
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
      title: 'TrAccordion â€” Variantes',
      description:
          'RestriÃ§Ãµes de abertura (min/max), itens desabilitados e estilo sem divisores.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Com MÃ­nimo/MÃ¡ximo (min: 1, max: 2) e Item Desabilitado',
            description:
                'Garante ao menos 1 painel aberto e bloqueia interaÃ§Ã£o em itens desabilitados.',
            child: TrCard(
              child: TrAccordion(
                controller: _minOneController,
                children: const <TrAccordionItem>[
                  TrAccordionItem(
                    title: Text('SeÃ§Ã£o obrigatÃ³ria (min: 1)'),
                    child: Text(
                      'NÃ£o pode ser recolhida se for a Ãºnica seÃ§Ã£o atualmente aberta.',
                    ),
                  ),
                  TrAccordionItem(
                    title: Text('SeÃ§Ã£o complementar'),
                    child: Text(
                      'Pode ser aberta em conjunto atÃ© o limite max: 2.',
                    ),
                  ),
                  TrAccordionItem(
                    title: Text('SeÃ§Ã£o bloqueada'),
                    enabled: false,
                    child: Text('ConteÃºdo inacessÃ­vel quando enabled: false.'),
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Estados & Modos',
            description: 'Comportamentos controlados por TrAccordionController.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'PadrÃ£o (min: 0, max: null)',
                  description: 'Permite expandir e recolher mÃºltiplas seÃ§Ãµes livremente.',
                ),
                VariantItem(
                  name: 'TrAccordionController.radio',
                  description: 'MantÃ©m no mÃ¡ximo 1 seÃ§Ã£o aberta, alternando automaticamente.',
                ),
                VariantItem(
                  name: 'Item desabilitado',
                  description: 'Exibe cores de TrColors.disabled e bloqueia ativaÃ§Ã£o.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
