import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrSearchField].
class SearchFieldVariantsPage extends StatelessWidget {
  /// Creates a [SearchFieldVariantsPage].
  const SearchFieldVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrSearchField — Variantes',
      description: 'Configurações de placeholder, autofocus e somente leitura.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Configurações',
            description: 'Demonstrações interativas de TrSearchField.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const TrSearchField(hintText: 'Buscar produtos...'),
                  SizedBox(height: ds.spacing.md),
                  const TrSearchField(
                    hintText: 'Com autofocus',
                    autofocus: false,
                  ),
                  SizedBox(height: ds.spacing.md),
                  TrSearchField(
                    hintText: 'Somente leitura (abre modal)',
                    readOnly: true,
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Variantes',
            description: 'Combinações suportadas pela API de TrSearchField.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'TrSearchField()',
                  description: 'Campo de busca com ícone à esquerda.',
                ),
                VariantItem(
                  name: 'autofocus: true',
                  description: 'Recebe foco automaticamente ao montar.',
                ),
                VariantItem(
                  name: 'readOnly: true',
                  description:
                      'Bloqueia digitação; use onTap para abrir um modal.',
                ),
                VariantItem(
                  name: 'onSubmitted',
                  description: 'Dispara a busca quando o usuário confirma.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
