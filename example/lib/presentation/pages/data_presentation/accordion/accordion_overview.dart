import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrAccordion].
class AccordionOverviewPage extends StatefulWidget {
  /// Creates an [AccordionOverviewPage].
  const AccordionOverviewPage({super.key});

  @override
  State<AccordionOverviewPage> createState() => _AccordionOverviewPageState();
}

class _AccordionOverviewPageState extends State<AccordionOverviewPage> {
  late TrAccordionController _controller;
  bool _radioMode = false;

  @override
  void initState() {
    super.initState();
    _controller = TrAccordionController(initialExpanded: const <int>{0});
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleMode(bool radio) {
    if (_radioMode == radio) return;
    _controller.dispose();
    setState(() {
      _radioMode = radio;
      _controller = radio
          ? TrAccordionController.radio(initialExpanded: 0)
          : TrAccordionController(initialExpanded: const <int>{0});
    });
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrAccordion',
      description:
          'Acordeão de seções expansíveis composto por TrCollapsible, TrTappable e TrDivider, com suporte a limites min/max e modo radio.',
      componentPath: 'lib/src/components/accordion/tr_accordion.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Alterne entre expansão múltipla livre e modo radio (máximo 1 item aberto simultaneamente).',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: <Widget>[
                      TrButton(
                        label: 'Múltiplo (livre)',
                        variant: !_radioMode
                            ? TrButtonVariant.primary
                            : TrButtonVariant.outline,
                        onPressed: () => _toggleMode(false),
                      ),
                      TrButton(
                        label: 'Único (max: 1)',
                        variant: _radioMode
                            ? TrButtonVariant.primary
                            : TrButtonVariant.outline,
                        onPressed: () => _toggleMode(true),
                      ),
                      TrButton(
                        label: 'Recolher todos',
                        variant: TrButtonVariant.secondary,
                        onPressed: _controller.collapseAll,
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.md),
                  TrAccordion(
                    controller: _controller,
                    children: const <TrAccordionItem>[
                      TrAccordionItem(
                        title: Text('Como funciona a tematização no Trama UI?'),
                        child: Text(
                          'Cada componente resolve seus tokens via Tr<Comp>Style.inherit(TrTheme.of(context)), reagindo automaticamente a temas claro, escuro e customizados.',
                        ),
                      ),
                      TrAccordionItem(
                        title: Text('Como limitar itens abertos simultaneamente?'),
                        child: Text(
                          'Use TrAccordionController(min: ..., max: ...) ou TrAccordionController.radio() para manter no máximo 1 seção expandida.',
                        ),
                      ),
                      TrAccordionItem(
                        title: Text('Respeita movimento reduzido?'),
                        child: Text(
                          'Sim. Tanto TrCollapsible quanto a rotação do indicador verificam MediaQuery.disableAnimationsOf(context).',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
