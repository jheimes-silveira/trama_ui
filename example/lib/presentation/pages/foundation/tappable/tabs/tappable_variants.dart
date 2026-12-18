import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

Widget _surfaceLabel(BuildContext context, String label) {
  final ds = TrTheme.of(context);
  return Container(
    padding: EdgeInsets.symmetric(
      horizontal: ds.spacing.md,
      vertical: ds.spacing.sm,
    ),
    decoration: BoxDecoration(
      borderRadius: ds.borderRadius.sm,
      border: Border.all(color: ds.colors.outlineVariant),
    ),
    child: Text(
      label,
      style: ds.typography.labelMedium.copyWith(color: ds.colors.onSurface),
    ),
  );
}

/// Aba Variantes da documentação de `TrTappable`.
final class TappableVariants extends ComponentVariantsTab<TrTappable> {
  /// Cria uma [TappableVariants].
  const TappableVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrTappable>> get variants => [
    DocumentationVariant<TrTappable>(
      name: 'Padrão (TrTappable)',
      description: 'Superfície interativa com overlay de hover/pressão.',
      example: DocumentationExample<TrTappable>(
        title: 'TrTappable',
        description: 'Sem animação de escala.',
        componentBuilder: (context) => TrTappable(
          onPress: () {},
          child: _surfaceLabel(context, 'Toque padrão'),
        ),
      ),
    ),
    DocumentationVariant<TrTappable>(
      name: 'Animado (TrTappable.animated)',
      description: 'Ativa animação de escala (bounce) ao pressionar.',
      example: DocumentationExample<TrTappable>(
        title: 'TrTappable.animated',
        description: 'Escala para pressedScale (0.97) durante o toque.',
        componentBuilder: (context) => TrTappable.animated(
          onPress: () {},
          child: _surfaceLabel(context, 'Toque com bounce'),
        ),
      ),
    ),
    DocumentationVariant<TrTappable>(
      name: 'Custom Builder',
      description: 'Controle total do visual usando Set<WidgetState>.',
      example: DocumentationExample<TrTappable>(
        title: 'builder(context, states, child)',
        description: 'Reage a hovered, pressed, focused e selected.',
        componentBuilder: (context) => TrTappable(
          onPress: () {},
          builder: (context, states, child) {
            final active =
                states.contains(WidgetState.hovered) ||
                states.contains(WidgetState.pressed);
            return _surfaceLabel(
              context,
              active ? 'Estado ativo' : 'Builder customizado',
            );
          },
        ),
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Selecionado (selected: true)',
      description: 'Propaga WidgetState.selected e semântica de seleção.',
    ),
    StateItem(
      name: 'Desabilitado (enabled: false)',
      description: 'Bloqueia gestos, foco por teclado e aplica cursor basic.',
    ),
  ];
}
