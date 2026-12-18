import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Variantes da documentação de `TrPortal`.
final class PortalVariants extends ComponentVariantsTab<TrPortal> {
  /// Cria uma [PortalVariants].
  const PortalVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrPortal>> get variants => [
    DocumentationVariant<TrPortal>(
      name: 'flipThenShift (padrão)',
      description:
          'Tenta inverter a âncora quando excede a viewport e depois aplica '
          'shift para manter o conteúdo visível.',
      example: DocumentationExample<TrPortal>(
        title: 'TrPortalOverflowStrategy.flipThenShift',
        description: 'Estratégia recomendada para menus e popovers.',
        componentBuilder: (context) => TrPortal(
          overflow: TrPortalOverflowStrategy.flipThenShift,
          portalBuilder: (context, controller) =>
              const TrBadge(child: Text('Overlay flipThenShift')),
          child: const TrBadge(child: Text('Alvo flipThenShift')),
        ),
      ),
    ),
    DocumentationVariant<TrPortal>(
      name: 'flip',
      description: 'Inverte os eixos de ancoragem para o lado oposto.',
      example: DocumentationExample<TrPortal>(
        title: 'TrPortalOverflowStrategy.flip',
        description: 'Ideal para tooltips posicionados acima/abaixo.',
        componentBuilder: (context) => TrPortal(
          overflow: TrPortalOverflowStrategy.flip,
          portalBuilder: (context, controller) =>
              const TrBadge(child: Text('Overlay flip')),
          child: const TrBadge(child: Text('Alvo flip')),
        ),
      ),
    ),
    DocumentationVariant<TrPortal>(
      name: 'shift',
      description:
          'Mantém a âncora escolhida e desliza o overlay para dentro da '
          'viewport segura.',
      example: DocumentationExample<TrPortal>(
        title: 'TrPortalOverflowStrategy.shift',
        description: 'Evita inversão brusca em painéis largos.',
        componentBuilder: (context) => TrPortal(
          overflow: TrPortalOverflowStrategy.shift,
          portalBuilder: (context, controller) =>
              const TrBadge(child: Text('Overlay shift')),
          child: const TrBadge(child: Text('Alvo shift')),
        ),
      ),
    ),
    DocumentationVariant<TrPortal>(
      name: 'none',
      description: 'Mantém a posição ancorada original sem ajustes.',
      example: DocumentationExample<TrPortal>(
        title: 'TrPortalOverflowStrategy.none',
        description: 'Útil quando o chamador controla manualmente a posição.',
        componentBuilder: (context) => TrPortal(
          overflow: TrPortalOverflowStrategy.none,
          portalBuilder: (context, controller) =>
              const TrBadge(child: Text('Overlay none')),
          child: const TrBadge(child: Text('Alvo none')),
        ),
      ),
    ),
  ];
}
