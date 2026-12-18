import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

Widget _targetBox(
  BuildContext context,
  String text, {
  BorderRadiusGeometry? radius,
}) {
  final ds = TrTheme.of(context);
  return Container(
    padding: EdgeInsets.symmetric(
      horizontal: ds.spacing.md,
      vertical: ds.spacing.xs,
    ),
    decoration: BoxDecoration(
      color: ds.colors.surface,
      borderRadius: radius ?? ds.borderRadius.sm,
      border: Border.all(color: ds.colors.outlineVariant),
    ),
    child: Text(
      text,
      style: ds.typography.labelMedium.copyWith(color: ds.colors.onSurface),
    ),
  );
}

/// Aba Variantes da documentação de `TrFocusedOutline`.
final class FocusedOutlineVariants
    extends ComponentVariantsTab<TrFocusedOutline> {
  /// Cria uma [FocusedOutlineVariants].
  const FocusedOutlineVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrFocusedOutline>> get variants => [
    DocumentationVariant<TrFocusedOutline>(
      name: 'Padrão (TrTheme)',
      description: 'Herda cor primária, espessura e raio do TrTheme.',
      example: DocumentationExample<TrFocusedOutline>(
        title: 'Anel padrão',
        description: 'width: 2.0, spacing: 2.0, cor primary.',
        componentBuilder: (context) => TrFocusedOutline(
          focused: true,
          child: _targetBox(context, 'Botão padrão'),
        ),
      ),
    ),
    DocumentationVariant<TrFocusedOutline>(
      name: 'Raio Pílula',
      description: 'borderRadius sobrescrito para controles circulares.',
      example: DocumentationExample<TrFocusedOutline>(
        title: 'BorderRadius.circular(999)',
        description: 'Expansão concêntrica acompanha a pílula.',
        componentBuilder: (context) => TrFocusedOutline(
          focused: true,
          borderRadius: BorderRadius.circular(999),
          child: _targetBox(
            context,
            'Tag focada',
            radius: BorderRadius.circular(999),
          ),
        ),
      ),
    ),
    DocumentationVariant<TrFocusedOutline>(
      name: 'Estilo Semântico Customizado',
      description:
          'Cor e espaçamento personalizados via TrFocusedOutlineStyle.',
      example: DocumentationExample<TrFocusedOutline>(
        title: 'Anel de erro (spacing: 4px)',
        description: 'Útil para ações destrutivas ou campos inválidos.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrFocusedOutline(
            focused: true,
            style: TrFocusedOutlineStyle(
              color: ds.colors.error,
              borderRadius: ds.borderRadius.sm,
              width: 2.5,
              spacing: 4.0,
            ),
            child: _targetBox(context, 'Remover item'),
          );
        },
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Focado (focused: true)',
      description: 'Anel visível ao redor do controle sem alterar o layout.',
    ),
    StateItem(
      name: 'Sem foco (focused: false)',
      description: 'Renderiza apenas o filho sem o anel externo.',
    ),
  ];
}
