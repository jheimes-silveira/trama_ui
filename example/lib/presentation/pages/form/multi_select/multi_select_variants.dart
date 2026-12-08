import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for `TrMultiSelect`.
class MultiSelectVariantsPage extends StatefulWidget {
  /// Creates a [MultiSelectVariantsPage].
  const MultiSelectVariantsPage({super.key});

  @override
  State<MultiSelectVariantsPage> createState() =>
      _MultiSelectVariantsPageState();
}

class _MultiSelectVariantsPageState extends State<MultiSelectVariantsPage> {
  final TrMultiSelectController<String> _flat =
      TrMultiSelectController<String>(value: const <String>{'Dart'});
  final TrMultiSelectController<String> _max =
      TrMultiSelectController<String>(max: 2);
  final TrMultiSelectController<String> _search =
      TrMultiSelectController<String>();

  @override
  void dispose() {
    _flat.dispose();
    _max.dispose();
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrMultiSelect — Variantes',
      description:
          'Seleção múltipla com lista plana, limite máximo e busca por grupos.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Lista Plana',
            description: 'Opções simples com chips removíveis.',
            child: TrMultiSelect<String>(
              controller: _flat,
              label: const Text('Habilidades'),
              clearable: true,
              options: const <TrSelectOption<String>>[
                TrSelectOption<String>(value: 'Dart', label: 'Dart'),
                TrSelectOption<String>(value: 'Flutter', label: 'Flutter'),
                TrSelectOption<String>(value: 'Kotlin', label: 'Kotlin'),
              ],
            ),
          ),
          ComponentSection(
            title: 'Limite Máximo',
            description: 'Restringe a quantidade de seleções simultâneas.',
            child: TrMultiSelect<String>(
              controller: _max,
              label: const Text('Stack (máx. 2)'),
              placeholder: 'Selecione até 2 tecnologias',
              options: const <TrSelectOption<String>>[
                TrSelectOption<String>(value: 'Dart', label: 'Dart'),
                TrSelectOption<String>(value: 'Flutter', label: 'Flutter'),
                TrSelectOption<String>(value: 'Kotlin', label: 'Kotlin'),
              ],
            ),
          ),
          ComponentSection(
            title: 'Busca e Grupos',
            description: 'Filtragem por texto e seções agrupadas.',
            child: TrMultiSelect<String>.search(
              controller: _search,
              label: const Text('Tecnologias'),
              placeholder: 'Busque ou navegue pelas seções',
              sections: const <TrSelectSection<String>>[
                TrSelectSection<String>(
                  label: 'Linguagens',
                  options: <TrSelectOption<String>>[
                    TrSelectOption<String>(value: 'Dart', label: 'Dart'),
                    TrSelectOption<String>(value: 'Kotlin', label: 'Kotlin'),
                  ],
                ),
                TrSelectSection<String>(
                  label: 'Frameworks',
                  options: <TrSelectOption<String>>[
                    TrSelectOption<String>(value: 'Flutter', label: 'Flutter'),
                    TrSelectOption<String>(value: 'Compose', label: 'Compose'),
                  ],
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Variantes',
            description: 'Construtores disponíveis em TrMultiSelect.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'TrMultiSelect()',
                  description: 'Lista plana de opções.',
                ),
                VariantItem(
                  name: 'TrMultiSelect.search()',
                  description: 'Habilita busca por texto com seções agrupadas.',
                ),
                VariantItem(
                  name: 'max',
                  description: 'Limita a quantidade de itens selecionados.',
                ),
                VariantItem(
                  name: 'clearable: true',
                  description: 'Permite limpar todas as seleções.',
                ),
              ],
            ),
          ),
          SizedBox(height: ds.spacing.sm),
          ComponentSection(
            title: 'Onde usar e onde não usar',
            description: 'Diretrizes para seleção múltipla.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use quando várias escolhas são válidas',
                  description:
                      'Tags, categorias e habilidades combinam bem com múltipla seleção.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use para escolhas exclusivas',
                  description:
                      'Para escolha única, prefira TrSelect ou TrRadio.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
