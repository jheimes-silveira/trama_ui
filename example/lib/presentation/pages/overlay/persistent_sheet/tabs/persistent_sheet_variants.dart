import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Variantes da documentação de `TrPersistentSheet`.
final class PersistentSheetVariants
    extends ComponentVariantsTab<TrPersistentSheet> {
  /// Cria uma [PersistentSheetVariants].
  const PersistentSheetVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrPersistentSheet>> get variants => [
    DocumentationVariant<TrPersistentSheet>(
      name: 'Inferior (TrSheetSide.bottom)',
      description:
          'Ancoragem padrão na base da tela com alça de arrasto superior.',
      example: DocumentationExample<TrPersistentSheet>(
        title: 'Folha inferior',
        description: 'Padrão para ações contextuais e players.',
        componentBuilder: (context) => const TrPersistentSheet(
          side: TrSheetSide.bottom,
          child: Text('Conteúdo ancorado na parte inferior.'),
        ),
        contextBuilder: (context, component) => component,
      ),
    ),
    DocumentationVariant<TrPersistentSheet>(
      name: 'Lateral Direita (TrSheetSide.right)',
      description:
          'Ideal para inspetores de propriedades e filtros ao vivo em desktop.',
      example: DocumentationExample<TrPersistentSheet>(
        title: 'Folha lateral direita',
        description: 'Limita a largura a maxHorizontalExtent (360px).',
        componentBuilder: (context) => const TrPersistentSheet(
          side: TrSheetSide.right,
          child: Text('Inspetor lateral persistente.'),
        ),
        contextBuilder: (context, component) => component,
      ),
    ),
    DocumentationVariant<TrPersistentSheet>(
      name: 'Sem Alça / Fixa (draggable: false)',
      description:
          'Remove o gesto de arrasto e a alça visual quando o fechamento é '
          'controlado apenas por botão ou controller.',
      example: DocumentationExample<TrPersistentSheet>(
        title: 'Folha fixa sem arrasto',
        description: 'Fechamento controlado explicitamente.',
        componentBuilder: (context) => const TrPersistentSheet(
          draggable: false,
          showDragHandle: false,
          child: Text('Barra persistente controlada via botão.'),
        ),
        contextBuilder: (context, component) => component,
      ),
    ),
  ];
}
