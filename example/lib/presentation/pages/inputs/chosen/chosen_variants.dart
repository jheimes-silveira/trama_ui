import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for `TrChosen` (single, multiple, sizes and groups).
class ChosenVariantsPage extends StatefulWidget {
  /// Creates a [ChosenVariantsPage].
  const ChosenVariantsPage({super.key});

  @override
  State<ChosenVariantsPage> createState() => _ChosenVariantsPageState();
}

class _ChosenVariantsPageState extends State<ChosenVariantsPage> {
  String? _single = 'Brasil';
  List<String> _multiple = <String>['Dart'];
  String? _grouped = 'Dart';

  static const _countries = <TrChosenOption<String>>[
    TrChosenOption<String>(value: 'Brasil', label: 'Brasil'),
    TrChosenOption<String>(value: 'Argentina', label: 'Argentina'),
    TrChosenOption<String>(value: 'Chile', label: 'Chile'),
  ];

  static const _stack = <TrChosenOption<String>>[
    TrChosenOption<String>(value: 'Dart', label: 'Dart'),
    TrChosenOption<String>(value: 'Flutter', label: 'Flutter'),
    TrChosenOption<String>(value: 'Kotlin', label: 'Kotlin'),
  ];

  static const _groupedOptions = <TrChosenOption<String>>[
    TrChosenOption<String>(
      value: 'languages',
      label: 'Linguagens',
      children: <TrChosenOption<String>>[
        TrChosenOption<String>(value: 'Dart', label: 'Dart'),
        TrChosenOption<String>(value: 'Kotlin', label: 'Kotlin'),
      ],
    ),
    TrChosenOption<String>(
      value: 'frameworks',
      label: 'Frameworks',
      children: <TrChosenOption<String>>[
        TrChosenOption<String>(value: 'Flutter', label: 'Flutter'),
        TrChosenOption<String>(value: 'Compose', label: 'Compose'),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrChosen — Variantes',
      description:
          'Seleção única, múltipla, tamanhos (small/medium/large) e opções agrupadas.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Seleção Única',
            description: 'TrChosenSingle com limpeza.',
            child: TrChosenSingle<String>(
              options: _countries,
              value: _single,
              allowClear: true,
              onChanged: (value) => setState(() => _single = value),
            ),
          ),
          ComponentSection(
            title: 'Seleção Múltipla',
            description: 'TrChosenMultiple com limite de seleções.',
            child: TrChosenMultiple<String>(
              options: _stack,
              values: _multiple,
              maxSelectedOptions: 2,
              onChanged: (values) => setState(() => _multiple = values),
            ),
          ),
          ComponentSection(
            title: 'Tamanhos',
            description: 'small, medium (padrão) e large.',
            child: Wrap(
              spacing: ds.spacing.md,
              runSpacing: ds.spacing.md,
              children: <Widget>[
                TrChosenSingle<String>(
                  options: _countries,
                  value: _single,
                  size: TrChosenSize.small,
                  onChanged: (_) {},
                ),
                TrChosenSingle<String>(
                  options: _countries,
                  value: _single,
                  size: TrChosenSize.medium,
                  onChanged: (_) {},
                ),
                TrChosenSingle<String>(
                  options: _countries,
                  value: _single,
                  size: TrChosenSize.large,
                  onChanged: (_) {},
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Opções Agrupadas',
            description: 'Cabeçalhos de grupo via children em TrChosenOption.',
            child: TrChosenSingle<String>(
              options: _groupedOptions,
              value: _grouped,
              onChanged: (value) => setState(() => _grouped = value),
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Variantes',
            description: 'Construtores e opções disponíveis.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'TrChosenSingle()',
                  description: 'Seleção única com limpeza opcional.',
                ),
                VariantItem(
                  name: 'TrChosenMultiple()',
                  description: 'Seleção múltipla com maxSelectedOptions.',
                ),
                VariantItem(
                  name: 'TrChosenSize',
                  description: 'small, medium e large.',
                ),
                VariantItem(
                  name: 'TrChosenOption.children',
                  description: 'Opções agrupadas com cabeçalho.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Onde usar e onde não usar',
            description: 'Diretrizes para seleção avançada.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use para listas com busca e grupos',
                  description:
                      'Países, times e categorias se beneficiam de filtragem e agrupamento.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use para poucas opções fixas',
                  description:
                      'Para 2 a 4 opções, prefira TrRadio ou TrSelectGroup.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
