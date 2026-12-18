import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Variantes da documentação de `TrSheet`.
final class SheetVariants extends ComponentVariantsTab<TrSheet> {
  /// Cria uma [SheetVariants].
  const SheetVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrSheet>> get variants => [
    DocumentationVariant<TrSheet>(
      name: 'Inferior (TrSheetSide.bottom)',
      description: 'Padrão mobile com alça de arrasto no topo.',
      example: DocumentationExample<TrSheet>(
        title: 'Sheet inferior',
        description: 'Ancorado na borda inferior.',
        componentBuilder: (context) => const TrSheet(
          side: TrSheetSide.bottom,
          child: Text('Conteúdo do sheet inferior.'),
        ),
        contextBuilder: (context, component) => component,
      ),
    ),
    DocumentationVariant<TrSheet>(
      name: 'Lateral Direita (TrSheetSide.right)',
      description: 'Gaveta modal à direita limitada por maxHorizontalExtent.',
      example: DocumentationExample<TrSheet>(
        title: 'Sheet direito',
        description: 'Ideal para detalhes e edição lateral.',
        componentBuilder: (context) => const TrSheet(
          side: TrSheetSide.right,
          child: Text('Conteúdo do sheet lateral direito.'),
        ),
        contextBuilder: (context, component) => component,
      ),
    ),
    DocumentationVariant<TrSheet>(
      name: 'Lateral Esquerda (TrSheetSide.left)',
      description: 'Gaveta modal à esquerda para navegação contextual.',
      example: DocumentationExample<TrSheet>(
        title: 'Sheet esquerdo',
        description: 'Ancorado na borda esquerda.',
        componentBuilder: (context) => const TrSheet(
          side: TrSheetSide.left,
          child: Text('Conteúdo do sheet lateral esquerdo.'),
        ),
        contextBuilder: (context, component) => component,
      ),
    ),
    DocumentationVariant<TrSheet>(
      name: 'Superior (TrSheetSide.top)',
      description: 'Desce a partir da borda superior da viewport.',
      example: DocumentationExample<TrSheet>(
        title: 'Sheet superior',
        description: 'Útil para banners modais ou busca global.',
        componentBuilder: (context) => const TrSheet(
          side: TrSheetSide.top,
          child: Text('Conteúdo do sheet superior.'),
        ),
        contextBuilder: (context, component) => component,
      ),
    ),
  ];
}
