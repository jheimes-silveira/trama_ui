import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for `TrSelect`.
class SelectVariantsPage extends StatefulWidget {
  /// Creates a [SelectVariantsPage].
  const SelectVariantsPage({super.key});

  @override
  State<SelectVariantsPage> createState() => _SelectVariantsPageState();
}

class _SelectVariantsPageState extends State<SelectVariantsPage> {
  final TrSelectController<String> _flat = TrSelectController<String>(
    value: 'Dart',
  );
  final TrSelectController<String> _search = TrSelectController<String>();

  @override
  void dispose() {
    _flat.dispose();
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrSelect — Variantes',
      description:
          'Lista plana, busca com grupos, limites e estado desabilitado.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Lista Plana',
            description: 'Seleção única simples.',
            child: TrSelect<String>(
              controller: _flat,
              label: const Text('Linguagem principal'),
              clearable: true,
              options: const <TrSelectOption<String>>[
                TrSelectOption<String>(value: 'Dart', label: 'Dart'),
                TrSelectOption<String>(value: 'Kotlin', label: 'Kotlin'),
                TrSelectOption<String>(value: 'Swift', label: 'Swift'),
              ],
            ),
          ),
          ComponentSection(
            title: 'Busca e Grupos',
            description: 'Filtragem por texto com seções agrupadas.',
            child: TrSelect<String>.search(
              controller: _search,
              label: const Text('Tecnologia'),
              description: const Text(
                'Filtre por nome ou navegue pelas seções.',
              ),
              placeholder: 'Selecione uma tecnologia',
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
          ComponentSection(
            title: 'Desabilitado',
            description: 'Estado não interativo.',
            child: const TrSelect<String>(
              initialValue: 'Dart',
              label: Text('Desabilitado'),
              enabled: false,
              options: <TrSelectOption<String>>[
                TrSelectOption<String>(value: 'Dart', label: 'Dart'),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Variantes',
            description: 'Construtores disponíveis em TrSelect.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'TrSelect()',
                  description: 'Lista plana de opções.',
                ),
                VariantItem(
                  name: 'TrSelect.search()',
                  description: 'Habilita busca por texto com seções agrupadas.',
                ),
                VariantItem(
                  name: 'clearable: true',
                  description: 'Permite limpar a seleção.',
                ),
              ],
            ),
          ),
          SizedBox(height: ds.spacing.sm),
          ComponentSection(
            title: 'Onde usar e onde não usar',
            description: 'Diretrizes para seleção única.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use para listas médias com busca',
                  description: 'Países, categorias e tecnologias se beneficiam da filtragem.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use para poucas opções fixas',
                  description:
                      'Com 2 a 4 opções, prefira TrRadio ou TrSelectionGroup.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
