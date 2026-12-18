import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

import 'tr_table_column.dart';

/// Célula de cabeçalho para [TrTable].
///
/// Renderiza o título com alinhamento e estilo consistentes. O
/// posicionamento (largura fixa ou flexível) é responsabilidade do
/// chamador, que a envolve em um `SizedBox` ou `Expanded`.
class TrTableHeaderCell extends StatelessWidget {
  const TrTableHeaderCell({
    required this.title,
    super.key,
    this.flex = 1,
    this.align = TrTableColumnAlignment.start,
    this.textStyle,
  }) : assert(flex > 0, 'flex must be greater than zero');

  /// Texto do cabeçalho.
  final String title;

  /// Peso flexível reservado para uso pelo chamador em um `Expanded`.
  final int flex;

  /// Alinhamento do texto.
  final TrTableColumnAlignment align;

  /// Estilo de texto opcional para sobrescrever o padrão do tema.
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final effectiveTextStyle =
        textStyle ??
        ds.typography.labelMedium.copyWith(
          fontWeight: FontWeight.bold,
          color: ds.colors.onSurfaceVariant,
        );

    final alignment = switch (align) {
      TrTableColumnAlignment.center => Alignment.center,
      TrTableColumnAlignment.end => Alignment.centerRight,
      _ => Alignment.centerLeft,
    };

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: ds.spacing.md),
      child: Align(
        alignment: alignment,
        child: Text(
          title,
          style: effectiveTextStyle,
          textAlign: switch (align) {
            TrTableColumnAlignment.center => TextAlign.center,
            TrTableColumnAlignment.end => TextAlign.right,
            _ => TextAlign.start,
          },
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}
