import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrPicker].
class PickerVariantsPage extends StatelessWidget {
  /// Creates a [PickerVariantsPage].
  const PickerVariantsPage({super.key});

  static const _months = <String>[
    'Janeiro',
    'Fevereiro',
    'Março',
    'Abril',
    'Maio',
    'Junho',
  ];

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrPicker — Variantes',
      description:
          'Roda única, múltiplas rodas (ano/mês) e roda com loop contínuo.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Configurações',
            description: 'Demonstrações interativas de TrPicker.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text('Roda única', style: ds.typography.labelLarge),
                  SizedBox(height: ds.spacing.sm),
                  TrPicker.items(
                    items: _months,
                    onChanged: (_) {},
                  ),
                  SizedBox(height: ds.spacing.lg),
                  Text('Múltiplas rodas', style: ds.typography.labelLarge),
                  SizedBox(height: ds.spacing.sm),
                  TrPicker(
                    wheels: <TrPickerWheel>[
                      TrPickerWheel.builder(
                        itemCount: 5,
                        builder: (context, index) => Text('${2024 + index}'),
                      ),
                      TrPickerWheel.builder(
                        itemCount: _months.length,
                        builder: (context, index) => Text(_months[index]),
                      ),
                    ],
                    onChanged: (_) {},
                  ),
                  SizedBox(height: ds.spacing.lg),
                  Text('Loop contínuo', style: ds.typography.labelLarge),
                  SizedBox(height: ds.spacing.sm),
                  TrPicker(
                    wheels: <TrPickerWheel>[
                      TrPickerWheel(
                        loop: true,
                        semanticsLabel: 'Dia',
                        children: <Widget>[
                          for (var i = 1; i <= 31; i++) Text('$i'),
                        ],
                      ),
                    ],
                    onChanged: (_) {},
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Variantes',
            description: 'Construtores disponíveis em TrPicker.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'TrPicker()',
                  description: 'Recebe uma lista de TrPickerWheel.',
                ),
                VariantItem(
                  name: 'TrPicker.items()',
                  description: 'Atalho para uma roda única de textos simples.',
                ),
                VariantItem(
                  name: 'TrPickerWheel.builder()',
                  description: 'Constrói itens sob demanda a partir de um índice.',
                ),
                VariantItem(
                  name: 'loop: true',
                  description: 'Repete os itens continuamente ao rolar.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
