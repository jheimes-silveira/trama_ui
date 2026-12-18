import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../presentation/widgets/do_and_dont_widgets.dart';
import '../../../presentation/widgets/documentation_widgets.dart';
import '../models/component_documentation_info.dart';
import '../models/documentation_example.dart';

/// Base fechada da aba **Variantes** (`variants`).
///
/// Responde à pergunta: **"Quais formas ele pode assumir?"**.
///
/// Renderiza demonstrações visuais em [TrCard] para cada variante e o
/// `Catálogo de Variantes` com [VariantList], além da seção opcional `Estados`
/// quando [states] não estiver vazia. Não inclui tabela de parâmetros.
abstract base class ComponentVariantsTab<T extends Widget>
    extends StatelessWidget {
  /// Cria uma [ComponentVariantsTab].
  const ComponentVariantsTab({super.key, required this.info});

  /// Metadados canônicos do componente documentado.
  final ComponentDocumentationInfo info;

  /// Lista não vazia de variantes visuais tipadas pelo componente [T].
  List<DocumentationVariant<T>> get variants;

  /// Estados interativos opcionais do componente (ex.: hover, focus, disabled).
  List<StateItem> get states => const <StateItem>[];

  @nonVirtual
  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final variantItems = variants;
    final stateItems = states;

    assert(
      variantItems.isNotEmpty,
      '${info.title} (Variantes): variants deve conter ao menos 1 variante.',
    );

    return DocumentationPage(
      title: info.variantsTitle,
      description:
          'Explore as variações visuais, construtores e customizações de '
          '${info.title}.',
      componentPath: info.componentPath,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final variant in variantItems)
            ComponentSection(
              title: variant.name,
              description: variant.example.description,
              child: TrCard(
                child: Padding(
                  padding: EdgeInsets.all(ds.spacing.md),
                  child: variant.example.buildPreview(context),
                ),
              ),
            ),
          ComponentSection(
            title: 'Catálogo de Variantes',
            description:
                'Resumo das formas disponíveis de ${info.title} e quando '
                'escolher cada uma.',
            child: VariantList(
              variants: [
                for (final variant in variantItems)
                  VariantItem(
                    name: variant.name,
                    description: variant.description,
                  ),
              ],
            ),
          ),
          if (stateItems.isNotEmpty)
            ComponentSection(
              title: 'Estados',
              description:
                  'Comportamento visual de ${info.title} nos principais '
                  'estados de interação.',
              child: StateList(states: stateItems),
            ),
        ],
      ),
    );
  }
}
